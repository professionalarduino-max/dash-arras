-- Dash Arras - Supabase Database Schema
-- Run this in your Supabase SQL Editor

create table if not exists public.dash_arras_players (
    id uuid primary key default gen_random_uuid(),
    name text not null,
    high_score bigint not null default 0,
    kills integer not null default 0,
    deaths integer not null default 0,
    favorite_tank text,
    is_dev boolean not null default false,
    created_at timestamptz not null default now(),
    updated_at timestamptz not null default now()
);

create table if not exists public.dash_arras_leaderboards (
    id uuid primary key default gen_random_uuid(),
    player_name text not null,
    score bigint not null,
    tank text not null,
    gamemode text not null default 'ffa',
    server_id text not null default 'la',
    achieved_at timestamptz not null default now()
);

create table if not exists public.dash_arras_server_stats (
    id uuid primary key default gen_random_uuid(),
    server_id text not null,
    region text not null default 'Dash',
    players_online integer not null default 0,
    uptime_ms bigint not null default 0,
    recorded_at timestamptz not null default now()
);

create table if not exists public.dash_arras_dev_logs (
    id uuid primary key default gen_random_uuid(),
    actor text not null default 'ABDev2013',
    action text not null,
    payload jsonb default '{}'::jsonb,
    created_at timestamptz not null default now()
);

-- Enable Row Level Security
alter table public.dash_arras_players enable row level security;
alter table public.dash_arras_leaderboards enable row level security;
alter table public.dash_arras_server_stats enable row level security;
alter table public.dash_arras_dev_logs enable row level security;

-- Public read access for leaderboards and server stats
create policy "Public read leaderboards"
    on public.dash_arras_leaderboards for select
    using (true);

create policy "Public read server stats"
    on public.dash_arras_server_stats for select
    using (true);
