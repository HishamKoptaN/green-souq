-- مخطط Supabase لطلبات المنتجات (الهوية لا يزال Firebase UID).
-- نفّذ هذا الملف في SQL Editor بمشروع Supabase قبل تشغيل التطبيق بـ dart-defines.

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

alter table public.product_orders enable row level security;

-- TODO(security): الكتابة مفتوحة مؤقتاً لأن الهوية لا يزال Firebase ولا يوجد exchange لـ Supabase JWT.
-- قبل الإنتاج: أضف Edge Function تتحقق من Firebase ID token وتصدر JWT لـ Supabase،
-- ثم استبدل السياسات أدناه بـ auth.uid() = buyer_id / seller_id.
drop policy if exists orders_public_read on public.product_orders;
create policy orders_public_read on public.product_orders for select using (true);
drop policy if exists orders_anon_insert on public.product_orders;
create policy orders_anon_insert on public.product_orders for insert
  with check (buyer_id is not null);
drop policy if exists orders_anon_update on public.product_orders;
create policy orders_anon_update on public.product_orders for update
  using (true) with check (true);
