-- مخطط Supabase باقي الميزات (Supabase Auth هو مصدر الهوية).
-- يُطبَّق عبر Supabase MCP في مشروع dev.

create table if not exists public.profiles (
  user_id text primary key,
  user_type text,
  avatar text,
  name text,
  username text,
  bio text,
  address text,
  latitude text,
  longitude text,
  phone text,
  verified boolean not null default false,
  facebook text,
  whatsapp text,
  instagram text,
  tiktok text,
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now()
);
create index if not exists profiles_user_type_idx on public.profiles (user_type);

create table if not exists public.product_orders (
  id bigint generated always as identity primary key,
  product_id bigint not null,
  buyer_id text not null,
  seller_id text,
  quantity integer not null check (quantity > 0),
  status text not null default 'requested'
    check (status in ('requested', 'accepted', 'fulfilled', 'rejected')),
  reason text,
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now()
);
create index if not exists product_orders_product_idx
  on public.product_orders (product_id, created_at desc);
create index if not exists product_orders_buyer_idx
  on public.product_orders (buyer_id);

create table if not exists public.notifications (
  id bigint generated always as identity primary key,
  user_id text,
  title text not null,
  body text not null,
  type text not null default 'general',
  target_type text,
  target_value text,
  read_at timestamptz,
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now()
);
create index if not exists notifications_user_idx
  on public.notifications (user_id, created_at desc);

create table if not exists public.jobs (
  id bigint generated always as identity primary key,
  title text not null,
  description text not null,
  location text,
  company_name text,
  company_logo text,
  contact_phone text,
  contact_email text,
  status text not null default 'open' check (status in ('open', 'closed')),
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now()
);
create index if not exists jobs_status_created_idx
  on public.jobs (status, created_at desc);

create table if not exists public.support_tickets (
  id bigint generated always as identity primary key,
  user_id text not null,
  subject text not null,
  type text not null default 'general',
  description text not null,
  status text not null default 'open' check (status in ('open', 'closed')),
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now()
);
create index if not exists support_tickets_user_idx
  on public.support_tickets (user_id, created_at desc);

create table if not exists public.reviews (
  id bigint generated always as identity primary key,
  reviewer_id text not null,
  reviewee_id text not null,
  rating integer not null check (rating between 1 and 5),
  comment text,
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now(),
  unique (reviewer_id, reviewee_id)
);

create table if not exists public.job_alerts (
  id bigint generated always as identity primary key,
  user_id text not null,
  specialization text not null,
  is_active boolean not null default true,
  created_at timestamptz not null default now()
);
create index if not exists job_alerts_specialization_idx
  on public.job_alerts (specialization) where is_active;

create table if not exists public.products (
  id bigint generated always as identity primary key,
  seller_id text not null,
  name text not null,
  description text,
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now()
);
create index if not exists products_seller_idx on public.products (seller_id, created_at desc);

alter table public.profiles enable row level security;
alter table public.products enable row level security;

drop policy if exists products_public_read on public.products;
create policy products_public_read on public.products for select using (true);
drop policy if exists products_owner_write on public.products;
create policy products_owner_write on public.products for all
  using (seller_id = auth.uid()::text) with check (seller_id = auth.uid()::text);
alter table public.product_orders enable row level security;
alter table public.notifications enable row level security;
alter table public.jobs enable row level security;
alter table public.support_tickets enable row level security;
alter table public.reviews enable row level security;
alter table public.job_alerts enable row level security;

-- القراءة عامة للقوائم، والكتابة لمالك الصف فقط عبر auth.uid().
drop policy if exists profiles_public_read on public.profiles;
create policy profiles_public_read on public.profiles for select using (true);
drop policy if exists profiles_owner_write on public.profiles;
create policy profiles_owner_write on public.profiles for all
  using (user_id = auth.uid()::text) with check (user_id = auth.uid()::text);

drop policy if exists orders_public_read on public.product_orders;
create policy orders_public_read on public.product_orders for select using (true);
drop policy if exists orders_owner_insert on public.product_orders;
create policy orders_owner_insert on public.product_orders for insert
  with check (buyer_id = auth.uid()::text);
drop policy if exists orders_owner_update on public.product_orders;
create policy orders_owner_update on public.product_orders for update
  using (buyer_id = auth.uid()::text or seller_id = auth.uid()::text)
  with check (buyer_id = auth.uid()::text or seller_id = auth.uid()::text);

drop policy if exists notifications_owner_read on public.notifications;
create policy notifications_owner_read on public.notifications for select
  using (user_id = auth.uid()::text);
drop policy if exists notifications_owner_update on public.notifications;
create policy notifications_owner_update on public.notifications for update
  using (user_id = auth.uid()::text) with check (user_id = auth.uid()::text);

drop policy if exists jobs_public_read on public.jobs;
create policy jobs_public_read on public.jobs for select using (true);

drop policy if exists tickets_owner_all on public.support_tickets;
create policy tickets_owner_all on public.support_tickets for all
  using (user_id = auth.uid()::text) with check (user_id = auth.uid()::text);

drop policy if exists reviews_public_read on public.reviews;
create policy reviews_public_read on public.reviews for select using (true);
drop policy if exists reviews_owner_write on public.reviews;
create policy reviews_owner_write on public.reviews for all
  using (reviewer_id = auth.uid()::text) with check (reviewer_id = auth.uid()::text);

drop policy if exists job_alerts_owner_all on public.job_alerts;
create policy job_alerts_owner_all on public.job_alerts for all
  using (user_id = auth.uid()::text) with check (user_id = auth.uid()::text);

-- الشكاوى والاقتراحات
create table if not exists public.complaints (
  id bigint generated always as identity primary key,
  user_id text not null,
  title text not null,
  description text not null,
  created_at timestamptz not null default now()
);
create index if not exists complaints_user_idx on public.complaints (user_id, created_at desc);

create table if not exists public.suggestions (
  id bigint generated always as identity primary key,
  user_id text not null,
  title text not null,
  description text not null,
  created_at timestamptz not null default now()
);
create index if not exists suggestions_user_idx on public.suggestions (user_id, created_at desc);

alter table public.complaints enable row level security;
alter table public.suggestions enable row level security;

drop policy if exists complaints_owner_all on public.complaints;
create policy complaints_owner_all on public.complaints for all
  using (user_id = auth.uid()::text) with check (user_id = auth.uid()::text);
drop policy if exists suggestions_owner_all on public.suggestions;
create policy suggestions_owner_all on public.suggestions for all
  using (user_id = auth.uid()::text) with check (user_id = auth.uid()::text);

-- Realtime للإشعارات (يستخدمه التطبيق للاستماع الفوري).
alter publication supabase_realtime add table public.notifications;
alter publication supabase_realtime add table public.posts;

-- امتيازات DML أساسية للأدوار العامة (RLS ما زال يفرض الملكية عبر auth.uid()).
grant select, insert, update, delete on all tables in schema public to anon, authenticated;
grant usage, select on all sequences in schema public to anon, authenticated;
