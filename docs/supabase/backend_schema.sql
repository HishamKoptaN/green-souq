-- مخطط Supabase لبقية الميزات الخلفية (الهوية لا يزال Firebase UID).
-- نفّذ هذا الملف في SQL Editor بمشروع Supabase قبل تشغيل التطبيق بـ dart-defines.
-- ملاحظة: هذه الجداول تقابل مسارات Firebase الحالية حتى اكتمال الهجرة.

-- تذاكر الدعم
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

-- المراجعات بين المستخدمين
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

-- تنبيهات الوظائف
create table if not exists public.job_alerts (
  id bigint generated always as identity primary key,
  user_id text not null,
  specialization text not null,
  is_active boolean not null default true,
  created_at timestamptz not null default now()
);
create index if not exists job_alerts_specialization_idx
  on public.job_alerts (specialization) where is_active;

alter table public.support_tickets enable row level security;
alter table public.reviews enable row level security;
alter table public.job_alerts enable row level security;

-- TODO(security): الكتابة مفتوحة مؤقتاً لأن الهوية لا يزال Firebase ولا يوجد exchange لـ Supabase JWT.
-- قبل الإنتاج: أضف Edge Function تتحقق من Firebase ID token وتصدر JWT لـ Supabase،
-- ثم استبدل السياسات أدناه بـ auth.uid() = user_id / reviewer_id.
drop policy if exists support_tickets_public_read on public.support_tickets;
create policy support_tickets_public_read on public.support_tickets for select using (true);
drop policy if exists support_tickets_anon_write on public.support_tickets;
create policy support_tickets_anon_write on public.support_tickets for all
  using (true) with check (user_id is not null);
drop policy if exists reviews_public_read on public.reviews;
create policy reviews_public_read on public.reviews for select using (true);
drop policy if exists reviews_anon_write on public.reviews;
create policy reviews_anon_write on public.reviews for all
  using (true) with check (reviewer_id is not null);
drop policy if exists job_alerts_anon_all on public.job_alerts;
create policy job_alerts_anon_all on public.job_alerts for all
  using (true) with check (user_id is not null);

-- الإشعارات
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

alter table public.notifications enable row level security;

-- TODO(security): مثل بقية الجداول، الكتابة مفتوحة مؤقتاً حتى exchange Firebase -> Supabase JWT.
-- قبل الإنتاج: select/update مقيدة بـ auth.uid() = user_id، والإدخال عبر service role فقط.
drop policy if exists notifications_anon_read on public.notifications;
create policy notifications_anon_read on public.notifications for select using (true);
drop policy if exists notifications_anon_update on public.notifications;
create policy notifications_anon_update on public.notifications for update
  using (true) with check (true);

-- الملفات الشخصية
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

alter table public.profiles enable row level security;

-- TODO(security): مثل بقية الجداول، مفتوح مؤقتاً حتى exchange Firebase -> Supabase JWT.
-- قبل الإنتاج: select/update مقيدة بـ auth.uid() = user_id.
drop policy if exists profiles_anon_read on public.profiles;
create policy profiles_anon_read on public.profiles for select using (true);
drop policy if exists profiles_anon_write on public.profiles;
create policy profiles_anon_write on public.profiles for all
  using (true) with check (user_id is not null);

-- الوظائف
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

alter table public.jobs enable row level security;

-- TODO(security): مثل بقية الجداول، مفتوح مؤقتاً حتى exchange Firebase -> Supabase JWT.
drop policy if exists jobs_public_read on public.jobs;
create policy jobs_public_read on public.jobs for select using (true);
drop policy if exists jobs_anon_write on public.jobs;
create policy jobs_anon_write on public.jobs for all
  using (true) with check (title is not null);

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

-- فهرس بحث المتاجر (المتاجر والمزارعون صفوف profiles).
create index if not exists profiles_user_type_idx on public.profiles (user_type);
