-- Auctions tables for Green Souq (Supabase)
create table if not exists public.auctions (
  id bigint generated always as identity primary key,
  owner_id text not null,
  title text not null,
  description text default '',
  start_price numeric not null,
  current_price numeric not null,
  status text not null default 'open',
  ends_at timestamptz,
  created_at timestamptz not null default now()
);

create table if not exists public.auction_bids (
  id bigint generated always as identity primary key,
  auction_id bigint not null references public.auctions(id) on delete cascade,
  bidder_id text not null,
  amount numeric not null,
  created_at timestamptz not null default now()
);

-- RLS: enable and add policies appropriate to your auth model.
-- alter table public.auctions enable row level security;
-- alter table public.auction_bids enable row level security;
