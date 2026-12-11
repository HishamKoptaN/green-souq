-- مخطط Supabase للمنشورات (Supabase Auth هو مصدر الهوية).
-- يُطبَّق عبر Supabase MCP في مشروع dev، ويُ stor  في هذا الملف للرجوع إليه.

-- توافق مع مخطط dev القديم: user_id bigint -> text، وإضافة أعمدة Supabase Auth.
do $$
begin
  if exists (
    select 1 from information_schema.columns
    where table_schema='public' and table_name='posts' and column_name='user_id' and data_type='bigint'
  ) then
    alter table public.posts alter column user_id type text using user_id::text;
    alter table public.post_likes alter column user_id type text using user_id::text;
  end if;
end $$;

alter table public.posts add column if not exists type text;
alter table public.posts add column if not exists author jsonb not null default '{}'::jsonb;

create table if not exists public.posts (
  id bigint generated always as identity primary key,
  user_id text not null,
  type text,
  content text,
  author jsonb not null default '{}'::jsonb,
  media jsonb not null default '[]'::jsonb,
  likes_count integer not null default 0,
  comments_count integer not null default 0,
  shares_count integer not null default 0,
  created_at timestamptz not null default now()
);

create index if not exists posts_created_at_idx on public.posts (created_at desc);
create index if not exists posts_user_id_idx on public.posts (user_id);
create index if not exists posts_author_id_idx on public.posts ((author->>'id'));

create table if not exists public.post_likes (
  post_id bigint not null references public.posts(id) on delete cascade,
  user_id text not null,
  created_at timestamptz not null default now(),
  primary key (post_id, user_id)
);

create table if not exists public.post_comments (
  id bigint generated always as identity primary key,
  post_id bigint not null references public.posts(id) on delete cascade,
  user_id text not null,
  comment text not null,
  commentable_type text not null default 'social',
  image_url text,
  video_url text,
  author jsonb not null default '{}'::jsonb,
  created_at timestamptz not null default now()
);

create index if not exists post_comments_post_idx on public.post_comments (post_id, created_at desc);

create or replace function public.posts_likes_counter()
returns trigger language plpgsql set search_path = public, pg_temp as $$
begin
  if tg_op = 'INSERT' then
    update public.posts set likes_count = likes_count + 1 where id = new.post_id;
    return new;
  end if;
  update public.posts set likes_count = greatest(likes_count - 1, 0) where id = old.post_id;
  return old;
end $$;

create or replace function public.posts_comments_counter()
returns trigger language plpgsql set search_path = public, pg_temp as $$
begin
  if tg_op = 'INSERT' then
    update public.posts set comments_count = comments_count + 1 where id = new.post_id;
    return new;
  end if;
  update public.posts set comments_count = greatest(comments_count - 1, 0) where id = new.post_id;
  return old;
end $$;

drop trigger if exists post_likes_counter on public.post_likes;
create trigger post_likes_counter after insert or delete on public.post_likes
  for each row execute function public.posts_likes_counter();

drop trigger if exists post_comments_counter on public.post_comments;
create trigger post_comments_counter after insert or delete on public.post_comments
  for each row execute function public.posts_comments_counter();

alter table public.posts enable row level security;
alter table public.post_likes enable row level security;
alter table public.post_comments enable row level security;

-- القراءة عامة للخبر/المنشورات، والكتابة لمالك الصف فقط عبر auth.uid().
drop policy if exists posts_public_read on public.posts;
create policy posts_public_read on public.posts for select using (true);
drop policy if exists posts_owner_insert on public.posts;
create policy posts_owner_insert on public.posts for insert
  with check (user_id = auth.uid()::text);
drop policy if exists posts_owner_delete on public.posts;
create policy posts_owner_delete on public.posts for delete
  using (user_id = auth.uid()::text);
drop policy if exists likes_public_read on public.post_likes;
create policy likes_public_read on public.post_likes for select using (true);
drop policy if exists likes_owner_write on public.post_likes;
create policy likes_owner_write on public.post_likes for all
  using (user_id = auth.uid()::text) with check (user_id = auth.uid()::text);
drop policy if exists comments_public_read on public.post_comments;
create policy comments_public_read on public.post_comments for select using (true);
drop policy if exists comments_owner_write on public.post_comments;
create policy comments_owner_write on public.post_comments for all
  using (user_id = auth.uid()::text) with check (user_id = auth.uid()::text);

-- Realtime للتحديث الفوري.
alter publication supabase_realtime add table public.posts;
alter publication supabase_realtime add table public.post_likes;
