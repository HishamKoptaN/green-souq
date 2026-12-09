-- مخطط Supabase لفيتشر المنشورات (الهويةلا يزال Firebase).
-- نفّذ هذا الملف في SQL Editor بمشروع Supabase قبل تشغيل التطبيق بـ dart-defines.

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
  created_at timestamptz not null default now()
);

alter table public.post_comments
  add column if not exists commentable_type text not null default 'social';
alter table public.post_comments add column if not exists image_url text;
alter table public.post_comments add column if not exists video_url text;
alter table public.post_comments
  add column if not exists author jsonb not null default '{}'::jsonb;

create index if not exists post_comments_post_idx on public.post_comments (post_id, created_at desc);

create or replace function public.posts_likes_counter()
returns trigger language plpgsql as $$
begin
  if tg_op = 'INSERT' then
    update public.posts set likes_count = likes_count + 1 where id = new.post_id;
    return new;
  end if;
  update public.posts set likes_count = greatest(likes_count - 1, 0) where id = old.post_id;
  return old;
end $$;

create or replace function public.posts_comments_counter()
returns trigger language plpgsql as $$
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

-- القراءة عامة (الخبر/المنشورات متاحة للزائر).
drop policy if exists posts_public_read on public.posts;
create policy posts_public_read on public.posts for select using (true);
drop policy if exists likes_public_read on public.post_likes;
create policy likes_public_read on public.post_likes for select using (true);
drop policy if exists comments_public_read on public.post_comments;
create policy comments_public_read on public.post_comments for select using (true);

-- TODO(security): الكتابة مفتوحة مؤقتاً لأن الهويةلا يزال Firebase ولا يوجد exchange لـ Supabase JWT.
-- قبل الإنتاج: أضف Edge Function تتحقق من Firebase ID token وتصدر JWT لـ Supabase،
-- ثم استبدل السياسات أدناه بـ auth.uid() = user_id.
drop policy if exists posts_anon_insert on public.posts;
create policy posts_anon_insert on public.posts for insert with check (user_id is not null);
drop policy if exists posts_anon_delete on public.posts;
create policy posts_anon_delete on public.posts for delete using (true);
drop policy if exists likes_anon_write on public.post_likes;
create policy likes_anon_write on public.post_likes for all using (true) with check (user_id is not null);
drop policy if exists comments_anon_write on public.post_comments;
create policy comments_anon_write on public.post_comments for all using (true) with check (user_id is not null);

-- Realtime لتحديث العدّادات/المنشورات فوراً.
alter publication supabase_realtime add table public.posts;
alter publication supabase_realtime add table public.post_likes;
