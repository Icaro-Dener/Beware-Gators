-- Gator Shooter: ranking (1 score por jogador)
-- Cole tudo no Supabase > SQL Editor > New query > Run.
-- A tabela fica trancada (RLS sem políticas): o jogo só fala com ela pelas 3 funções abaixo.

create extension if not exists pgcrypto with schema extensions;

create table if not exists public.players (
  id          uuid primary key default gen_random_uuid(),
  token_hash  text not null unique,                 -- sha256 do token secreto guardado no navegador do jogador
  nick        text not null,
  wave        int  not null default 0,
  kills       int  not null default 0,
  time_s      int  not null default 0,
  gun         text,
  melee       text,
  killer      text,
  cards       int  not null default 0,
  runs        int  not null default 0,              -- partidas enviadas
  created_at  timestamptz not null default now(),
  updated_at  timestamptz not null default now()
);
create unique index if not exists players_nick_lower on public.players (lower(nick));
create index if not exists players_rank on public.players (wave desc, kills desc, time_s asc);

alter table public.players enable row level security;
revoke all on public.players from anon, authenticated;

-- envia a partida: registra o apelido na primeira vez; depois só guarda se for o melhor resultado
create or replace function public.submit_score(
  p_token text, p_nick text, p_wave int, p_kills int, p_time int,
  p_gun text default null, p_melee text default null, p_killer text default null, p_cards int default 0)
returns table (pos bigint, nick text, wave int, kills int, time_s int, improved boolean)
language plpgsql security definer set search_path = public, extensions as $$
declare
  h text; me public.players; better boolean := false;
begin
  if p_token is null or length(p_token) < 32 or length(p_token) > 128 then raise exception 'token_invalido'; end if;
  if p_wave < 1 or p_wave > 500 or p_kills < 0 or p_kills > p_wave * 400
     or p_time < p_wave * 5 or p_time > 86400 or p_cards < 0 or p_cards > 400 then
    raise exception 'score_invalido';
  end if;
  h := encode(digest(p_token, 'sha256'), 'hex');
  select * into me from public.players where token_hash = h;
  if not found then
    if p_nick is null or p_nick !~ '^[A-Za-z0-9_ .-]{3,16}$' then raise exception 'apelido_invalido'; end if;
    if exists (select 1 from public.players where lower(players.nick) = lower(trim(p_nick))) then raise exception 'apelido_em_uso'; end if;
    insert into public.players (token_hash, nick, wave, kills, time_s, gun, melee, killer, cards, runs)
    values (h, trim(p_nick), p_wave, p_kills, p_time, left(p_gun, 20), left(p_melee, 20), left(p_killer, 40), p_cards, 1)
    returning * into me;
    better := true;
  else
    if me.updated_at > now() - interval '15 seconds' then raise exception 'devagar'; end if;
    better := p_wave > me.wave or (p_wave = me.wave and (p_kills > me.kills or (p_kills = me.kills and p_time < me.time_s)));
    update public.players set runs = runs + 1, updated_at = now(),
      wave   = case when better then p_wave  else players.wave end,
      kills  = case when better then p_kills else players.kills end,
      time_s = case when better then p_time  else players.time_s end,
      gun    = case when better then left(p_gun, 20)    else players.gun end,
      melee  = case when better then left(p_melee, 20)  else players.melee end,
      killer = case when better then left(p_killer, 40) else players.killer end,
      cards  = case when better then p_cards else players.cards end
    where id = me.id returning * into me;
  end if;
  return query select (select count(*) + 1 from public.players o
                        where o.wave > me.wave or (o.wave = me.wave and (o.kills > me.kills or (o.kills = me.kills and o.time_s < me.time_s)))),
                      me.nick, me.wave, me.kills, me.time_s, better;
end $$;

-- top N do ranking
create or replace function public.get_leaderboard(p_limit int default 50)
returns table (pos bigint, nick text, wave int, kills int, time_s int, gun text, melee text)
language sql security definer set search_path = public as $$
  select rank() over (order by wave desc, kills desc, time_s asc), nick, wave, kills, time_s, gun, melee
  from public.players order by wave desc, kills desc, time_s asc limit least(greatest(p_limit, 1), 100);
$$;

-- o próprio jogador (para mostrar a posição dele mesmo fora do top)
create or replace function public.get_me(p_token text)
returns table (pos bigint, nick text, wave int, kills int, time_s int)
language sql security definer set search_path = public, extensions as $$
  select (select count(*) + 1 from public.players o
           where o.wave > p.wave or (o.wave = p.wave and (o.kills > p.kills or (o.kills = p.kills and o.time_s < p.time_s)))),
         p.nick, p.wave, p.kills, p.time_s
  from public.players p where p.token_hash = encode(digest(p_token, 'sha256'), 'hex');
$$;

revoke all on function public.submit_score(text, text, int, int, int, text, text, text, int) from public;
revoke all on function public.get_leaderboard(int) from public;
revoke all on function public.get_me(text) from public;
grant execute on function public.submit_score(text, text, int, int, int, text, text, text, int) to anon, authenticated;
grant execute on function public.get_leaderboard(int) to anon, authenticated;
grant execute on function public.get_me(text) to anon, authenticated;
