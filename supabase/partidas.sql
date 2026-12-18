-- Beware Gators: histórico de partidas (1 linha por partida) e marcos do começo (data em que cada jogador passou por eles)
-- Rode ANTES o progresso.sql (os marcos saem da tabela progress). Depois cole tudo isto no Supabase > SQL Editor > New query > Run.
-- Pode rodar de novo sem problema: não apaga nada.
-- Usa o mesmo token secreto do ranking (o servidor guarda só o hash); funciona mesmo sem apelido. Nenhum dado pessoal.
-- As tabelas ficam trancadas (RLS sem políticas): o jogo só grava pela função save_run e não consegue ler nada daqui.
-- Para ler os dados, use as consultas prontas do consultas.sql.

create extension if not exists pgcrypto with schema extensions;

-- ================= 1) PARTIDAS =================
create table if not exists public.runs (
  id            uuid primary key,                     -- criado pelo jogo: reenviar a mesma partida não duplica
  token_hash    text not null,                        -- sha256 do token guardado no navegador do jogador
  played_at     timestamptz not null default now(),   -- quando chegou ao banco
  version       text,                                 -- versão do jogo (0.47...)
  hero          text,                                 -- personagem
  gun           text,                                 -- arma no fim da partida
  melee         text,                                 -- golpe no fim da partida
  wave          int  not null default 0,              -- wave que aparece na tela (chefão não conta)
  boss          text,                                 -- preenchido se acabou durante um chefão (acu, nilo...)
  time_s        int  not null default 0,
  kills         int  not null default 0,
  ended         text not null,                        -- casa (caiu) · jogador (morreu) · venceu · saiu (menu/recomeçar) · fechou (aba)
  killer        text,                                 -- quem derrubou
  start_bonus   text,                                 -- bônus inicial
  cond          text,                                 -- feitiço da Cuca
  relics        text[] not null default '{}',         -- relíquias que teve (inclui as vendidas)
  cards         jsonb  not null default '{}',         -- carta: nível
  teeth_earned  int  not null default 0,
  teeth_spent   int  not null default 0,
  buys          jsonb  not null default '{}',         -- compra no Bill ou no contrabandista: quantas vezes
  mission       text,                                 -- missão ativa
  mission_done  boolean not null default false,
  beat_game     boolean not null default false        -- passou da wave 100 nesta partida
);
create index if not exists runs_player on public.runs (token_hash, played_at);
create index if not exists runs_date on public.runs (played_at);

alter table public.runs enable row level security;
revoke all on public.runs from anon, authenticated;

create or replace function public.save_run(p_token text, p_run jsonb)
returns void
language plpgsql security definer set search_path = public, extensions as $$
declare
  h text; rid uuid; fim text; rel text[];
begin
  if p_token is null or length(p_token) < 32 or length(p_token) > 128 then raise exception 'token_invalido'; end if;
  if p_run is null or jsonb_typeof(p_run) <> 'object' or length(p_run::text) > 12000 then raise exception 'partida_invalida'; end if;
  h := encode(digest(p_token, 'sha256'), 'hex');
  fim := p_run ->> 'ended';
  if fim is null or fim not in ('casa', 'jogador', 'venceu', 'saiu', 'fechou')
     or coalesce(p_run ->> 'id', '') !~ '^[0-9a-f]{8}-[0-9a-f]{4}-[0-9a-f]{4}-[0-9a-f]{4}-[0-9a-f]{12}$'
     or exists (select 1 from unnest(array['wave', 'time_s', 'kills', 'teeth_earned', 'teeth_spent']) k
                where coalesce(p_run ->> k, '') !~ '^[0-9]{1,8}$')
     or jsonb_typeof(p_run -> 'relics') is distinct from 'array'
     or jsonb_typeof(p_run -> 'cards') is distinct from 'object'
     or jsonb_typeof(p_run -> 'buys') is distinct from 'object' then
    raise exception 'partida_invalida';
  end if;
  rid := (p_run ->> 'id')::uuid;
  if not exists (select 1 from public.runs where id = rid)
     and (select count(*) from public.runs where token_hash = h and played_at > now() - interval '1 day') >= 300 then return; end if;   -- teto por dia
  rel := array(select left(x, 32) from jsonb_array_elements_text(p_run -> 'relics') x limit 200);
  insert into public.runs as r (id, token_hash, version, hero, gun, melee, wave, boss, time_s, kills, ended, killer, start_bonus, cond,
    relics, cards, teeth_earned, teeth_spent, buys, mission, mission_done, beat_game)
  values (rid, h, left(p_run ->> 'version', 12), left(p_run ->> 'char', 24), left(p_run ->> 'gun', 24), left(p_run ->> 'melee', 24),
    (p_run ->> 'wave')::int, left(p_run ->> 'boss', 24), (p_run ->> 'time_s')::int, (p_run ->> 'kills')::int, fim,
    left(p_run ->> 'killer', 40), left(p_run ->> 'start_bonus', 32), left(p_run ->> 'cond', 24), rel, p_run -> 'cards',
    (p_run ->> 'teeth_earned')::int, (p_run ->> 'teeth_spent')::int, p_run -> 'buys', left(p_run ->> 'mission', 32),
    coalesce(p_run ->> 'mission_done', '') = 'true', coalesce(p_run ->> 'beat_game', '') = 'true')
  -- a aba fechou e a partida continuou (ou reenvio): fica a versão mais avançada, e só do mesmo jogador
  on conflict (id) do update set played_at = now(), gun = excluded.gun, melee = excluded.melee, wave = excluded.wave, boss = excluded.boss,
    time_s = excluded.time_s, kills = excluded.kills, ended = excluded.ended, killer = excluded.killer, relics = excluded.relics,
    cards = excluded.cards, teeth_earned = excluded.teeth_earned, teeth_spent = excluded.teeth_spent, buys = excluded.buys,
    mission = excluded.mission, mission_done = excluded.mission_done, beat_game = excluded.beat_game
  where r.token_hash = excluded.token_hash
    and (excluded.time_s > r.time_s or (excluded.time_s = r.time_s and r.ended = 'fechou' and excluded.ended <> 'fechou'));
end $$;

revoke all on function public.save_run(text, jsonb) from public;
grant execute on function public.save_run(text, jsonb) to anon, authenticated;

-- ================= 2) MARCOS DO COMEÇO =================
-- O banco anota a data sozinho quando o marco aparece pela primeira vez no progresso (o jogo não manda nada a mais).
-- Quem já tinha passado por um marco antes desta tabela existir fica sem a data dele (não dá para saber quando foi).
create table if not exists public.milestones (
  token_hash  text not null,
  name        text not null,                          -- tutorial, primeira_partida, wave_15, conheceu_dante...
  reached_at  timestamptz not null default now(),
  primary key (token_hash, name)
);

alter table public.milestones enable row level security;
revoke all on public.milestones from anon, authenticated;

create or replace function public.progress_milestones()
returns trigger
language plpgsql security definer set search_path = public as $$
declare
  antes text[] := '{}'; wave_antes numeric := 0;
begin
  if tg_op = 'UPDATE' then antes := old.flags; wave_antes := coalesce((old.stats ->> 'wave')::numeric, 0); end if;
  insert into public.milestones (token_hash, name)
  select new.token_hash, m.nome
  from (values ('tut', 'tutorial'), ('run1', 'primeira_partida'), ('dt_met', 'conheceu_dante'), ('dt_hub', 'conversou_dante'),
               ('md_apres15', 'cumpriu_apresentacao'), ('dt_bonus', 'liberou_bonus'), ('u_relic', 'liberou_reliquia'), ('u_cond', 'liberou_feitico')) as m(flag, nome)
  where m.flag = any(new.flags) and not (m.flag = any(antes))
  on conflict do nothing;
  if wave_antes < 15 and coalesce((new.stats ->> 'wave')::numeric, 0) >= 15 then
    insert into public.milestones (token_hash, name) values (new.token_hash, 'wave_15') on conflict do nothing;
  end if;
  return null;
end $$;

revoke all on function public.progress_milestones() from public, anon, authenticated;

drop trigger if exists progress_milestones on public.progress;
create trigger progress_milestones after insert or update on public.progress
  for each row execute function public.progress_milestones();
