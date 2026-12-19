-- مفاتيح أقسام التطبيق القابلة للتفعيل/الإيقاف من لوحة التحكم
create table if not exists public.feature_flags (
  key text primary key,
  enabled boolean not null default true,
  label_ar text,
  updated_at timestamptz not null default now()
);

insert into public.feature_flags (key, enabled, label_ar) values
  ('products', true, 'المنتجات'),
  ('jobs', true, 'الوظائف والعمالة'),
  ('auctions', true, 'المزادات'),
  ('ask_green_souq', true, 'اسأل السوق الأخضر'),
  ('green_info', true, 'معلومات السوق الأخضر')
on conflict (key) do nothing;

alter table public.feature_flags enable row level security;

-- القراءة متاحة للمستخدمين المسجلين ( التطبيق يقرأ الحالة )
create policy "feature_flags_read_authenticated"
  on public.feature_flags for select
  to authenticated
  using (true);

-- القراءة متاحة أيضاً للمجهول إذا لزم قبل تسجيل الدخول
create policy "feature_flags_read_anon"
  on public.feature_flags for select
  to anon
  using (true);
