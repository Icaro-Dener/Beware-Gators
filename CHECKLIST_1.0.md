# Beware Gators! — checklist da versão 1.0

Levantado em 17/12/2026 a partir do código (`index.html`, 23.930 linhas), do README e do que foi feito nas últimas rodadas.

**Legenda:** ✅ pronto · 🟡 pela metade (terminar ou esconder) · ⬜ falta · ✂️ cortar ou esconder na 1.0

> Regra da 1.0: **nada de sistema novo** até os itens da seção 1 estarem marcados.

---

## 1. Bloqueadores: sem isso não dá para lançar

- [ ] ⬜ **Final do jogo.** Depois do Purussaurus (wave 110, último chefão do Assombrado) a partida simplesmente continua: o modo normal não tem vitória, créditos nem "zerou". Falta decidir e fazer:
  - tela de vitória e créditos ao vencer o Purussaurus;
  - o que vem depois: modo infinito, dificuldade maior (NG+), ou só voltar à cidade.
- [ ] ⬜ **Teste com jogadores de fora.** 5 ou mais pessoas que nunca jogaram, sem você explicar nada. Anotar:
  - onde travam e quando desistem;
  - o que nunca descobrem (golpe, Bill, porta da casa, Jacarélandia, quadro, carroça).
- [ ] 🟡 **Os primeiros 10 minutos.**
  - Já existe: a dica obrigatória (SHIFT / golpe / TAB), retratos e fraquezas dos inimigos novos, a cutscene do Bill e os pontos que aparecem aos poucos na Jacarélandia.
  - Falta apresentar: cartas, tags e relíquias, cercas, entrar em casa para virar dia ou noite, o quadro de missões e a carroça.
  - Ideia: liberar um sistema por partida nas primeiras 5 partidas.
- [ ] 🟡 **Economia de caudas.**
  - Hoje só as missões pagam caudas.
  - Arrancar a cauda do Açu na partida já existe (`run.tailN`), mas não vai para a carteira. É a fonte natural: ligar.
  - Desenhar a tabela "o que ganho / em que gasto" da 1ª à 50ª partida.
- [ ] ⬜ **Desempenho.** Medir o FPS em notebook fraco, no fim do jogo (wave 80 ou mais, com modificadores, chuva e chefão) e em Chrome, Edge e Firefox.
- [ ] ⬜ **Save seguro.**
  - Pôr número de versão no save, para migrar quando algo mudar (como as missões que saíram do catálogo).
  - Testar: fechar o navegador no meio da partida, ficar sem internet e jogar em dois aparelhos.
- [ ] ⬜ **Organizar o projeto.**
  - São 409 arquivos alterados sem commit e cerca de 300 backups `.bak` na pasta principal.
  - Commitar tudo, mover os backups para fora (o git já faz esse papel) e passar a commitar a cada rodada.

## 2. Pela metade: terminar ou esconder

- [ ] 🟡 **Contratos do Bill.** O código está pronto e completo, mas desligado (`CT_ON = false`). Decidir: ligar e equilibrar, ou ✂️ tirar da 1.0.
- [ ] 🟡 **Carroça do Bill.** Só 4 itens provisórios (Dente da Sorte, Bota, Tábuas, Pinga). Definir o catálogo final (10 a 15 itens), os preços e talvez níveis.
- [ ] 🟡 **Missões do quadro.** 30 missões, fila de marcos e Caçador funcionando, mas nenhuma foi jogada de verdade. Equilibrar metas e caudas depois do teste.
- [ ] 🟡 **Caçador de Recompensas.** O visual é improvisado (jacaré tingido, chapéu e rifle). Fazer o sprite próprio.
- [ ] 🟡 **Ícone da Bota de Couro.** Desenhado no código. Fazer o sprite.
- [ ] 🟡 **Armas do primo Antony** (uzi, revólveres, rifle, lança-chamas). Funcionam, mas o equilíbrio não foi testado em partida.
- [ ] 🟡 **Sprites marcados como "provisórios" no README** (armadilhas, fogueiras e outros). Levantar a lista e trocar ou aceitar.
- [ ] 🟡 **Nome do jogo.** O README diz "Gator Shooter" e o jogo diz "Beware Gators!". Unificar.
- [ ] ✂️ **Pântano Azul.** Tema só do painel dev. Fica escondido.
- [ ] 🟡 **Bebidas do Tio Tinga.** São só efeitos de tela momentâneos. Decidir se ficam assim (enfeite) ou se dão algum bônus na partida.

## 3. Já existe: manter, só polir

- [x] ✅ Partida roguelike: defender a casa, waves, dentes, curva de dificuldade, dificuldade adaptativa, AMEAÇA e modificadores no fim do jogo
- [x] ✅ 5 cenários (Pântano, Cheia, Queimada, Místico e Assombrado) com chuva, dia e noite e eventos por cenário
- [x] ✅ 8 chefões (Açu, Cuca, Nilo, Anaconda, Jaré, Gavial, Bebezinho e os Manos, Purussaurus) e o Boss Run
- [x] ✅ Personagens (Frank Jaré, Ricky Gavi, Tony Croc, Billy) com poder e cartas próprias
- [x] ✅ Armas (escopeta, uzi, revólveres e as novas: rifle, besta, tommy, magnum, granada, alien, minigun, lança-chamas) e golpes
- [x] ✅ Cartas, tags, relíquias, maldições e presentes
- [x] ✅ Loja do Bill em etapas, O Bill Indica, Contrabandista
- [x] ✅ Aliados: primo Antony, filhote, castores, Joey, capivara, sapos, Mordedora e Tio Tinga
- [x] ✅ Defesas: cercado, paliçada, trincheira, placas, minas, armadilhas, para-raio, fogueiras e besta
- [x] ✅ Jacarélandia: cidade andável, conquistas, Jacarepédia, Boss Run, boteco, quadro de missões e carroça
- [x] ✅ Inventário (TAB) com as abas Inventário, Jacarepédia e Missões
- [x] ✅ Progresso salvo no navegador e no servidor, e ranking online com filtro de apelidos
- [x] ✅ História (storyboard), treinamento, patch notes e painel dev
- [x] ✅ Configurações: volumes, mudo, tremor da tela, tela cheia, recarga automática, FPS e mira

## 4. Acabamento de produto

- [ ] ⬜ **Esconder o que é de desenvolvedor** na versão pública: o painel dev, o cheat "cutscene" e os parâmetros `?wave=`, `?ordem=`.
- [ ] ⬜ **Licenças.** Conferir a origem e a licença de cada música, som e fonte. Sem isso não dá para vender.
- [ ] ⬜ **Créditos** (no menu e no final).
- [ ] ⬜ **Teclas remapeáveis.**
- [ ] ⬜ **Controle (gamepad).** Hoje não há suporte. Decidir se entra na 1.0.
- [ ] ⬜ **Idioma.** Todo o texto é pt-BR, escrito direto no código. Decidir se a 1.0 é só pt-BR; o inglês exige tirar os textos para um arquivo.
- [ ] ⬜ **Acessibilidade.** Opção de reduzir os flashes (bordas vermelhas da casa, telas brancas), tamanho do texto e cores para daltonismo nas poças e tags.
- [ ] ⬜ **Servidor (Supabase).** Revisar as regras de segurança: o que um jogador consegue gravar no ranking e no progresso de outro, e se dá para trapacear o ranking.
- [ ] ⬜ **Tela de título** com logo final, e tela de pausa revisada.

## 5. Lançamento

- [ ] ⬜ **Onde.** itch.io primeiro (o HTML roda direto, sem empacotar); Steam depois (precisa empacotar com Electron ou Tauri).
- [ ] ⬜ **Página.** Capa, 5 capturas, 2 ou 3 GIFs e um trailer de 30 segundos.
- [ ] ⬜ **Demo** (até o primeiro chefão, por exemplo).
- [ ] ⬜ **Canal de retorno** (Discord ou formulário) para bugs e opiniões.

## 6. Técnico (em paralelo, sem pressa)

- [ ] ⬜ Separar o `index.html` em arquivos (sistemas, dados, sprites) com um passo que gera o arquivo único para publicar.
- [ ] ⬜ Testes automáticos das regras principais: economia, missões, save e chefões. O `sim_bot.js` já simula partidas para equilíbrio e pode virar teste.
- [ ] ⬜ Medir o tamanho do arquivo e o tempo de carregamento (as imagens e músicas estão embutidas em base64).

---

## Ordem sugerida

1. **Semana 1:** organizar o projeto (commit, backups fora); esconder o painel dev e os cheats; decidir contratos, Pântano Azul e o nome.
2. **Semana 2:** final do jogo (vitória, créditos, o que vem depois) e a cauda do Açu entrando na carteira.
3. **Semana 3:** primeiro teste com 5 jogadores. Anotar tudo e não consertar durante o teste.
4. **Semanas 4 e 5:** primeiros 10 minutos, economia (carroça e missões) e equilíbrio com base no teste.
5. **Semana 6:** licenças, créditos, desempenho e save seguro.
6. **Semana 7:** segundo teste com jogadores; página no itch.io; lançar.
