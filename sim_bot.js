// BOT DE SIMULAÇÃO (só para testar balanceamento; não é carregado pelo jogo)
// uso no console: const s = document.createElement('script'); s.src = 'sim_bot.js'; document.body.appendChild(s);
// depois: SIM.start({ gun: 'shotgun', melee: 'faca' }); SIM.run(60000) -> roda até 60000 frames ou a casa cair
(() => {
  const SIM = window.SIM = {
    log: [], waveLog: [], dmgBy: {}, cfg: null, frames: 0,
    start(cfg = {}) {
      SIM.cfg = Object.assign({ gun: 'shotgun', melee: 'faca', skill: 1, err: 0.18, react: 0.45, noBoss: true, view: true, fireR: 430 }, cfg);
      SIM.tgt = null; SIM.tgtT = 0; SIM.errA = 0;
      if (SIM.cfg.noBoss) BOSS.wave = 999;   // chefão tem mecânica própria: fora da simulação
      SIM.log = []; SIM.dmgW = {}; SIM.waveLog = []; SIM.dmgBy = {}; SIM.frames = 0; SIM.lastWave = 0; SIM.waveHp0 = 0; SIM.tankKill = [];
      sfx.muted = true; try { setMusicLevel(0); } catch (e) {}
      window.requestAnimationFrame = () => 0;
      if (cfg.wave) dev.startWave = cfg.wave;
      startMode('rogue'); if (!map.ready) buildMap(); resize();
      for (let i = 0; i < 10 && (intro.on || cut.on); i++) cutAdvance();
      if (cfg.build) for (const [k, v] of Object.entries(cfg.build)) lv[k] = v;   // build pronta para testar
      if (cfg.build) house.hp = houseMax();
      settings.autoReload = true;
      // mede quem bate na casa
      if (!window.__simHooked) { window.__simHooked = true;
        SIM.hooked = true;
        const dh = window.damageHouse;
        window.damageHouse = damageHouse = function (e) { const h0 = house.hp; dh(e); const d = h0 - house.hp; window.__bite = (window.__bite || 0) + d; const S = window.SIM, k = 'b' + biomeOfWave(run.wave) + ':' + e.T.id; S.dmgW[k] = (S.dmgW[k] || 0) + d; };
      }
    },
    near(list, x, y) { let b = null, bd = 1e9; for (const o of list) { const d = Math.hypot(o.x - x, o.y - y); if (d < bd) { bd = d; b = o; } } return [b, bd]; },
    shopping() {
      const want = SIM.cfg.want || [SIM.cfg.gun, 'antony', 'cabin', 'fenceRing', 'meleeUp', 'lateAmmo', 'lateWall', 'turret', 'mines', 'trap', 'bonfire', 'lateEdge', 'lateMend', 'lateAP', ...(SIM.cfg.relics === false ? [] : SHOP_ITEMS.filter(x => x.tab === 'reliquias').map(x => x.id))];
      for (let k = 0; k < 30; k++) {
        let did = false;
        for (const id of want) {
          const it = SHOP_ITEMS.find(x => x.id === id); if (!it) continue;
          if (shopCan(it) === true && run.teeth >= it.price()) { shopBuy({ it }); SIM.log.push(`w${run.wave} compra ${id}`); did = true; break; }
        }
        if (!did) break;
      }
    },
    pickCardBot() {
      // prioridade simples de um jogador comum: dano, vida da casa, golpe, recarga
      const pref = ['shotDmg', 'houseHp', 'meleeDmg', 'reload', 'pellets', 'meleeCd', 'crit', 'vamp', 'thorns', 'moveSpd', 'teeth'];
      let best = 0, bs = 1e9;
      cards.list.forEach((u, i) => { const s = pref.indexOf(u.id); const sc = s < 0 ? 50 + i : s; if (sc < bs) { bs = sc; best = i; } });
      pickCard(best);
    },
    step() {
      keys.clear(); mouse.down = false; mouse.rightDown = false; mouse.rightPressed = false; mouse.pressed = false;
      if (cut.on && SIM.frames % 20 === 0) cutAdvance();
      if (load.on) { load.sel.gun = SIM.cfg.gun; load.sel.melee = SIM.cfg.melee; load.t = 1; startLoadout(); }
      if (shop.open) closeShop();
      if (typeof pact !== 'undefined' && pact.open && !pact.pick && pact.t > 1.2) { const o = pact.offer; pactChoose(SIM.cfg.pact === 'calm' && o.includes('calm') ? 'calm' : o[Math.random() < 0.5 ? 0 : 1]); SIM.log.push(`w${run.wave} pacto ${run.pact}`); }
      if (run.phase === 'cards' && cards.list.length && cards.picked < 0 && cards.t > 0.4) SIM.pickCardBot();
      if (run.phase === 'shop' && bill.active && bill.state === 'idle' && !trip.on) { SIM.shopping(); shop.visited = true; startTrip(); }
      if (SIM.cfg.skipBoss && run.phase === 'fight' && (isBossWave(run.wave) || (typeof nbBossFor === 'function' && nbBossFor(run.wave)))) {   // chefão: pula (mata tudo; mede só as waves normais)
        SIM.bossT = (SIM.bossT || 0) + 1;
        if (SIM.bossT > 120) { if (!SIM.bossHp) { SIM.bossHp = house.hp; } for (const e of enemies) if (e.alive && e.st !== 'dying') { e.hp = 0; e.lockHp = 0; e.vuln = 1; try { killEnemy(e); } catch (er) {} } run.toSpawn = 0; house.hp = Math.max(house.hp, SIM.bossHp); }
      } else { SIM.bossT = 0; SIM.bossHp = 0; }
      if (run.phase === 'fight' || run.phase === 'break') SIM.fight();
      if (SIM.cfg.god) player.hp = 50;
      const hb = house.hp, ph = player.hp; window.__bite = 0; update(1 / 60); SIM.frames++;
      if (player.hp < ph) { const k = 'b' + biomeOfWave(run.wave) + ':jogador'; SIM.dmgW[k] = (SIM.dmgW[k] || 0) + (ph - player.hp); if (SIM.cfg.god) player.hp = ph; }
      { const lost = Math.max(0, hb - house.hp) - (window.__bite || 0); if (lost > 0.01 && run.phase === 'fight') { const k = 'b' + biomeOfWave(run.wave) + ':outro'; SIM.dmgW[k] = (SIM.dmgW[k] || 0) + lost; } }
      if (run.phase === 'fight') SIM.minHp = Math.min(SIM.minHp ?? 1e9, house.hp);
      if (run.wave !== SIM.lastWave) {
        if (SIM.lastWave) SIM.waveLog.push({ w: SIM.lastWave, d: dispWave(SIM.lastWave), b: biomeOfWave(SIM.lastWave), hp0: Math.round(SIM.hp0 ?? house.hp), hpMin: Math.round(Math.min(SIM.minHp ?? 1e9, house.hp)), hpEnd: Math.round(house.hp), max: Math.round(houseMax()), teeth: run.teeth, boss: isBossWave(SIM.lastWave) || !!(typeof nbBossFor === 'function' && nbBossFor(SIM.lastWave)) });
        SIM.lastWave = run.wave; SIM.hp0 = house.hp; SIM.minHp = null;
      }
    },
    fight() {
      const vw = canvas.width / ZOOM, vh = canvas.height / ZOOM;   // humano: só enxerga o que está na tela (fora dela, só as setas)
      const al = enemies.filter(e => e.alive && !e.scare && e.st !== 'dying' && (!SIM.cfg.view || (e.x > cam.x - 40 && e.x < cam.x + vw + 40 && e.y > cam.y - 40 && e.y < cam.y + vh + 40)));
      const P = player, H = { x: house.x, y: house.y };
      SIM.crowd = al.filter(e => Math.hypot(e.x - H.x, e.y - H.y) < 260).length > 3;   // casa cercada: limpa a porta antes de caçar o grandão
      let tgt = SIM.tgt && SIM.tgt.alive ? SIM.tgt : null, td = 1e9;
      if ((SIM.tgtT -= 1 / 60) <= 0 || !tgt) { tgt = null; SIM.tgtT = SIM.cfg.react;      // humano: troca de alvo com atraso
      for (const e of al) {                       // mais perto da casa primeiro; tank perto do jogador vira alvo de golpe
        let d = Math.hypot(e.x - H.x, e.y - H.y) * 0.7 + Math.hypot(e.x - P.x, e.y - P.y) * 0.3;
        if (!SIM.crowd && (e.T.id === 'tank' || e.T.id === 'elite') && Math.hypot(e.x - P.x, e.y - P.y) < 450) d *= 0.5;
        if (d < td) { td = d; tgt = e; }
      }
      SIM.tgt = tgt; }
      let goal = null;
      if (tgt) {
        const dp = Math.hypot(tgt.x - P.x, tgt.y - P.y);
        SIM.errA += (Math.random() - 0.5) * 0.08; SIM.errA = Math.max(-SIM.cfg.err, Math.min(SIM.cfg.err, SIM.errA));   // mira tremida
        const a0 = Math.atan2(tgt.y - 25 - P.y, tgt.x - P.x) + SIM.errA;
        mouse.x = (P.x + Math.cos(a0) * dp - cam.x) * ZOOM; mouse.y = (P.y + Math.sin(a0) * dp - cam.y) * ZOOM;
        if (dp < SIM.cfg.fireR) mouse.down = true;                 // escopeta: atira de perto (como um jogador)
        if (dp < meleeRange() + 45) mouse.rightDown = true;
        if ((!SIM.crowd && (tgt.T.id === 'tank' || tgt.T.id === 'elite')) || SIM.cfg.meleeBot) goal = { x: tgt.x, y: tgt.y };   // build de golpe: vai em todos                   // tank: vai na faca
        else { const a = Math.atan2(H.y - tgt.y, H.x - tgt.x); goal = { x: tgt.x + Math.cos(a) * 200, y: tgt.y + Math.sin(a) * 200 }; }
      }
      if (!tgt) {                                 // nada na tela: segue a seta até o jacaré mais perto da casa
        const [n] = SIM.near(enemies.filter(e => e.alive && !e.scare), H.x, H.y); if (n) goal = { x: n.x, y: n.y };
      }
      // pega munição / cura / presente se estiver tranquilo
      const [pk, pd] = SIM.near(pickups.filter(p => typeof canCollect !== 'function' || canCollect(p)), P.x, P.y);
      if (pk && pd < 380 && (!tgt || Math.hypot(tgt.x - P.x, tgt.y - P.y) > 260)) goal = { x: pk.x, y: pk.y };
      if (!goal) goal = { x: H.x, y: H.y + 120 };
      // preso na parede da casa: contorna um tempinho pelo lado livre
      const moved = Math.hypot(P.x - (SIM.px ?? P.x), P.y - (SIM.py ?? P.y)); SIM.px = P.x; SIM.py = P.y;
      SIM.stuck = !(SIM.detour > 0) && moved < 0.5 && Math.hypot(goal.x - P.x, goal.y - P.y) > 40 ? (SIM.stuck || 0) + 1 : 0;
      if (SIM.stuck > 12 && !(SIM.detour > 0)) {        // preso: contorna pelo lado livre (de lado se ia na vertical, por cima/baixo se ia na horizontal)
        const R = houseRect(), gx = goal.x - P.x, gy = goal.y - P.y;
        SIM.detourGoal = Math.abs(gy) > Math.abs(gx) ? { x: P.x < (R.l + R.r) / 2 ? R.l - 110 : R.r + 110, y: P.y } : { x: P.x, y: P.y < (R.t + R.b) / 2 ? R.t - 110 : R.b + 110 };
        SIM.detour = 50;
      }
      if (SIM.detour > 0) { SIM.detour--; if (Math.hypot(SIM.detourGoal.x - P.x, SIM.detourGoal.y - P.y) < 40) SIM.detour = 0; else goal = SIM.detourGoal; }   // chegou: volta ao normal
      const dx = goal.x - P.x, dy = goal.y - P.y;
      if (Math.abs(dx) > 30) keys.add(dx > 0 ? 'd' : 'a');
      if (Math.abs(dy) > 30) keys.add(dy > 0 ? 's' : 'w');
    },
    run(maxFrames = 30000) {
      const t0 = performance.now();
      for (let i = 0; i < maxFrames && !gameOver; i++) SIM.step();
      return SIM.report(performance.now() - t0);
    },
    report(ms) {
      return { wave: run.wave, over: gameOver, hp: Math.round(house.hp), teeth: run.teeth, frames: SIM.frames, ms: Math.round(ms || 0),
        dmgBy: Object.fromEntries(Object.entries(SIM.dmgBy).map(([k, v]) => [k, Math.round(v)])), waves: SIM.waveLog.map(w => `${w.w}:${w.hpEnd}/${w.max}`).join(' '),
        buys: SIM.log.join(', '), cards: Object.entries(lv).filter(([k, v]) => v > 0).map(([k, v]) => k + v).join(' ') };
    },
  };
})();
