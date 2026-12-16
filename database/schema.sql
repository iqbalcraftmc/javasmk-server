create extension if not exists pgcrypto;

create table if not exists public.profiles (
 id uuid primary key references auth.users(id) on delete cascade,
 display_name text not null,
 minecraft_edition text not null default 'java' check (minecraft_edition in ('java','bedrock','both')),
 java_username text,
 java_uuid uuid unique,
 bedrock_gamertag text,
 avatar_url text,
 role text not null default 'member' check (role in ('member','moderator','admin')),
 created_at timestamptz not null default now()
);

create table if not exists public.forum_posts (
 id uuid primary key default gen_random_uuid(),
 author_id uuid not null references public.profiles(id),
 title text not null,
 body text not null,
 created_at timestamptz not null default now()
);

create table if not exists public.forum_comments (
 id uuid primary key default gen_random_uuid(),
 post_id uuid not null references public.forum_posts(id) on delete cascade,
 author_id uuid not null references public.profiles(id),
 body text not null,
 created_at timestamptz not null default now()
);

create table if not exists public.chat_messages (
 id uuid primary key default gen_random_uuid(),
 author_id uuid not null references public.profiles(id),
 body text,
 created_at timestamptz not null default now(),
 expires_at timestamptz not null default (now() + interval '24 hours')
);

create table if not exists public.chat_attachments (
 id uuid primary key default gen_random_uuid(),
 message_id uuid not null references public.chat_messages(id) on delete cascade,
 storage_path text not null,
 media_type text,
 created_at timestamptz not null default now()
);
create index if not exists chat_messages_expires_at_idx on public.chat_messages(expires_at);

create table if not exists public.events (
 id uuid primary key default gen_random_uuid(), title text not null,
 description text, starts_at timestamptz,
 created_at timestamptz not null default now()
);

create table if not exists public.announcements (
 id uuid primary key default gen_random_uuid(), title text not null,
 body text not null, created_at timestamptz not null default now()
);

-- TODO: aktifkan RLS dan buat policy untuk setiap tabel.
-- Hapus file Storage terkait pesan yang kedaluwarsa melalui job server-side.
-- Jangan pernah menaruh service_role key di frontend.
-- Verifikasi kepemilikan UUID Minecraft sebelum mengikatnya ke profil.