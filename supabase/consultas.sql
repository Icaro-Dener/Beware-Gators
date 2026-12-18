-- Beware Gators: consultas prontas para ler o teste com jogadores.
-- Só leem, não mudam nada. Rode UMA por vez: selecione o trecho e aperte Run no SQL Editor do Supabase.
-- "players" aqui só serve para mostrar o apelido; quem não registrou aparece como (sem apelido).

-- 1) Últimas 50 partidas
select to_char(r.played_at at time zone 'America/Sao_Paulo', 'DD/MM HH24:MI') as quando, coalesce(p.nick, '(sem apelido)') as jogador,
       r.version, case r.hero when 'billy' then 'Frank Jaré' when 'ricky' then 'Ricky Gavi' when 'tony' then 'Tony Croc' else r.hero end as personagem, r.gun, r.wave, r.boss, r.ended, r.killer, r.time_s / 60 as minutos, r.kills, r.teeth_earned, r.teeth_spent
from public.runs r left join public.players p on p.token_hash = r.token_hash
order by r.played_at desc limit 50;

-- 2) Onde as partidas acabam e quem derruba
select wave, boss, ended, killer, count(*) as partidas
from public.runs group by 1, 2, 3, 4 order by partidas desc, wave limit 40;

-- 3) Personagens: quem vai mais longe
select case hero when 'billy' then 'Frank Jaré' when 'ricky' then 'Ricky Gavi' when 'tony' then 'Tony Croc' else hero end as personagem, count(*) as partidas, round(avg(wave), 1) as wave_media, max(wave) as melhor, round(avg(time_s) / 60.0, 1) as minutos
from public.runs group by hero order by wave_media desc;

-- 4) Compras: em quantas partidas cada item apareceu e a wave média delas
select b.key as item, count(*) as partidas, sum(b.value::int) as compras, round(avg(r.wave), 1) as wave_media
from public.runs r, jsonb_each_text(r.buys) b group by 1 order by partidas desc;

-- 5) Relíquias: as mais e as menos vistas
select x as reliquia, count(*) as partidas, round(avg(r.wave), 1) as wave_media
from public.runs r, unnest(r.relics) x group by 1 order by partidas desc;

-- 6) Cartas: as mais e as menos pegas
select c.key as carta, count(*) as partidas, round(avg(c.value::numeric), 1) as nivel_medio, round(avg(r.wave), 1) as wave_media
from public.runs r, jsonb_each_text(r.cards) c group by 1 order by partidas desc;

-- 7) Bônus inicial e feitiço da Cuca
select start_bonus, cond, count(*) as partidas, round(avg(wave), 1) as wave_media
from public.runs group by 1, 2 order by partidas desc;

-- 8) Funil do começo: quantos jogadores passaram por cada marco
select name as marco, count(*) as jogadores from public.milestones group by name order by jogadores desc;

-- 9) Tempo até cada marco, contando do primeiro marco registrado do jogador
select m.name as marco, count(*) as jogadores,
       round((percentile_cont(0.5) within group (order by extract(epoch from m.reached_at - i.inicio)) / 60)::numeric, 1) as minutos_mediana
from public.milestones m
join (select token_hash, min(reached_at) as inicio from public.milestones group by token_hash) i using (token_hash)
group by m.name order by minutos_mediana;

-- 10) Quantas partidas cada jogador fez e quando foi a última (quem desistiu cedo?)
select coalesce(p.nick, left(r.token_hash, 8)) as jogador, count(*) as partidas, max(r.wave) as melhor_wave,
       to_char(max(r.played_at) at time zone 'America/Sao_Paulo', 'DD/MM HH24:MI') as ultima
from public.runs r left join public.players p on p.token_hash = r.token_hash
group by p.nick, r.token_hash order by max(r.played_at) desc;

-- 11) Suporte: bugs e opiniões dos jogadores, do mais novo para o mais antigo
select to_char(f.created_at at time zone 'America/Sao_Paulo', 'DD/MM HH24:MI') as quando, f.kind as tipo, f.message as texto,
       coalesce(p.nick, '(sem apelido)') as jogador, f.info
from public.feedback f left join public.players p on p.token_hash = f.token_hash
order by f.created_at desc limit 100;
