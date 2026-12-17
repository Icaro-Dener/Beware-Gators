# Beware Gators! — checklist da versão 1.0

Levantado em 17/12/2026 e atualizado no mesmo dia, depois das rodadas do final do jogo.

**Legenda:** ✅ pronto · 🟡 pela metade (terminar ou esconder) · ⬜ falta · ✂️ cortar ou esconder na 1.0

> Regra da 1.0: **nada de sistema novo** até os itens da seção 1 estarem marcados.

**O jogo, definido:** sobreviva 100 waves de ataques à sua casa. O Bill vem a cada 5 waves (20 visitas), e um chefão vem logo depois do Bill a cada 10 waves (10 chefões). O último é o Purussaurus: "SUA CASA ESTÁ SEGURA, por enquanto...". Depois disso vem o modo infinito, e no ranking quem zerou fica acima de todos.

---

## 1. Bloqueadores: sem isso não dá para lançar

- [x] ✅ **Final do jogo.**
  - Vitória no Purussaurus em três atos: a casa de pé com o placar, créditos com a Gator Story e a escolha com a caveira.
  - Modo infinito cada vez mais difícil.
  - Ranking com quem zerou acima de todos.
  - Conquista CASA SEGURA.
- [ ] 🟡 **Polir os 10 chefões.** Passar por cada um com o mesmo roteiro: apresentação, ataques que dá para ler, fases, morte, música e Boss Run.
  - O Rei Caiman está sendo refeito (sprites novos, monolitos e cutscenes).
  - O Açu albino chega com 99.000 de vida e uns 6,9x o dano, o que provavelmente é demais.
  - Os outros 8 ainda não foram revisados um por um.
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
- [ ] ⬜ **Desempenho.** Medir o FPS em notebook fraco, no fim do jogo (wave 80 ou mais, com modificadores, chuva e chefão), no modo infinito e em Chrome, Edge e Firefox.
- [ ] ⬜ **Save seguro.**
  - Pôr número de versão no save, para migrar quando algo mudar.
  - Testar: fechar o navegador no meio da partida, ficar sem internet e jogar em dois aparelhos.
- [ ] 🟡 **Organizar o projeto.**
  - Feito: a v0.46 foi commitada e enviada, e o `.gitignore` deixa os backups `.bak` de fora.
  - Falta: commitar as rodadas de hoje (final, infinito, ranking, chefões, cheats), tirar os cerca de 300 `.bak` da pasta e trabalhar em uma sessão por vez no `index.html` (hoje há duas mexendo nele).

## 2. Pela metade: terminar ou esconder

- [ ] 🟡 **Contratos do Bill.** O código está pronto e completo, mas desligado (`CT_ON = false`). Decidir: ligar e equilibrar, ou ✂️ tirar da 1.0.
- [ ] 🟡 **Carroça do Bill.** Só 4 itens provisórios (Dente da Sorte, Bota, Tábuas, Pinga). Definir o catálogo final (10 a 15 itens), os preços e talvez níveis.
- [ ] 🟡 **Missões do quadro.** 30 missões, fila de marcos e Caçador funcionando, mas nenhuma foi jogada de verdade. Equilibrar metas e caudas depois do teste.
- [ ] 🟡 **Modo infinito.** Funciona e cresce sem teto (vida +4% composta, horda até 2x), mas o equilíbrio não foi jogado. Os chefões dele só revezam Açu albino e Purussaurus.
- [ ] 🟡 **Caçador de Recompensas.** O visual é improvisado (jacaré tingido, chapéu e rifle). Fazer o sprite próprio.
- [ ] 🟡 **Ícone da Bota de Couro.** Desenhado no código. Fazer o sprite.
- [ ] 🟡 **Armas do primo Antony** (uzi, revólveres, rifle, lança-chamas). Funcionam, mas o equilíbrio não foi testado em partida.
- [ ] 🟡 **Sprites marcados como "provisórios" no README** (armadilhas, fogueiras e outros). Levantar a lista e trocar ou aceitar.
- [ ] 🟡 **Nome do jogo.** O README diz "Gator Shooter" e o jogo diz "Beware Gators!". Unificar.
- [ ] 🟡 **Bebidas do Tio Tinga.** São só efeitos de tela momentâneos. Decidir se ficam assim (enfeite) ou se dão algum bônus na partida.
- [ ] ✂️ **Pântano Azul.** Tema só do painel dev. Fica escondido.
- [ ] ✂️ **Crocodilo Australiano.** Luta pronta com arte provisória, guardada só no treino.

## 3. Já existe: manter, só polir

- [x] ✅ Partida roguelike: defender a casa, waves, dentes, curva de dificuldade, dificuldade adaptativa, AMEAÇA e modificadores no fim do jogo
- [x] ✅ Ritmo fixo: 100 waves, Bill a cada 5, chefão depois do Bill a cada 10 e contrabandista nas visitas de noite
- [x] ✅ 5 cenários (Pântano, Cheia, Queimada, Místico e Assombrado) com chuva, dia e noite e eventos por cenário
- [x] ✅ 10 chefões em ordem fixa (Açu, Cuca, Nilo, Anaconda, Jaré, Gavial, Bebezinho e os Manos, Rei Caiman, Açu Albino, Purussaurus) e o Boss Run com os 10
- [x] ✅ Final, créditos, modo infinito e ranking de quem zerou
- [x] ✅ Personagens (Frank Jaré, Ricky Gavi, Tony Croc) com poder e cartas próprias
- [x] ✅ Armas (escopeta, uzi, revólveres e as novas: rifle, besta, tommy, magnum, granada, alien, minigun, lança-chamas) e golpes
- [x] ✅ Cartas, tags, relíquias, maldições e presentes
- [x] ✅ Loja do Bill em etapas e Contrabandista
- [x] ✅ Aliados: primo Antony, filhote, castores, Joey, capivara, sapos, Mordedora e Tio Tinga
- [x] ✅ Defesas: cercado, paliçada, trincheira, placas, minas, armadilhas, para-raio, fogueiras e besta
- [x] ✅ Jacarélandia: cidade andável, conquistas, Jacarepédia (com close no rosto dos chefões), Boss Run, boteco, quadro de missões e carroça
- [x] ✅ Inventário (TAB) com as abas Inventário, Jacarepédia e Missões
- [x] ✅ Progresso salvo no navegador e no servidor, e ranking online com filtro de apelidos
- [x] ✅ História (storyboard), treinamento, patch notes e painel dev (o campo de wave agora usa a wave da tela)
- [x] ✅ Configurações: volumes, mudo, tremor da tela, tela cheia, recarga automática, FPS e mira

## 4. Rejogabilidade (depois do primeiro teste)

- [ ] ⬜ **Desafio diário e semanal:** mesma semente para todos, com ranking próprio. É o maior ganho pelo menor custo, porque o ranking já existe.
- [ ] ⬜ **Pactos de dificuldade** antes da partida, em troca de mais caudas ou pontos.
- [ ] ⬜ **Um personagem que muda a regra do jogo**, não só os números: um que só comanda aliados, um construtor ou um com casa-barco.
- [ ] ⬜ **Missões paralelas dentro da partida:** proteger um visitante, escoltar o Bill ou segurar um ponto do mapa.

## 5. Acabamento de produto

- [ ] ⬜ **Esconder o que é de desenvolvedor** na versão pública: o painel dev, os cheats (`bichos`, `cutscene`, `chefoes`, `umtiro`) e os parâmetros `?wave=`, `?ordem=`, `?trocachefe`.
- [ ] ⬜ **Licenças.** Conferir a origem e a licença de cada música, som e fonte. Sem isso não dá para vender.
- [ ] 🟡 **Créditos.** Os do final existem; falta revisar o texto e pôr no menu.
- [ ] ⬜ **Teclas remapeáveis.**
- [ ] ⬜ **Controle (gamepad).** Hoje não há suporte. Decidir se entra na 1.0.
- [ ] ⬜ **Idioma.** Todo o texto é pt-BR, escrito direto no código. Decidir se a 1.0 é só pt-BR; o inglês exige tirar os textos para um arquivo.
- [ ] ⬜ **Acessibilidade.** Opção de reduzir os flashes (bordas vermelhas da casa, telas brancas, a vinheta pulsando no final), tamanho do texto e cores para daltonismo nas poças e tags.
- [ ] ⬜ **Servidor (Supabase).** Revisar as regras de segurança: o que um jogador consegue gravar no ranking e no progresso de outro, e se dá para trapacear o ranking. Hoje dá para mandar qualquer wave até 500.
- [ ] ⬜ **Tela de título** com logo final, e tela de pausa revisada.

## 6. Lançamento

- [ ] ⬜ **Onde.** itch.io primeiro (o HTML roda direto, sem empacotar); Steam depois (precisa empacotar com Electron ou Tauri).
- [ ] ⬜ **Página.** Capa, 5 capturas, 2 ou 3 GIFs e um trailer de 30 segundos.
- [ ] ⬜ **Demo** (até o primeiro chefão, por exemplo).
- [ ] ⬜ **Canal de retorno** (Discord ou formulário) para bugs e opiniões.

## 7. Técnico (em paralelo, sem pressa)

- [ ] ⬜ Separar o `index.html` em arquivos (sistemas, dados, sprites) com um passo que gera o arquivo único para publicar.
- [ ] ⬜ Testes automáticos das regras principais: economia, missões, save, ritmo das waves e chefões. O `sim_bot.js` já simula partidas para equilíbrio e pode virar teste.
- [ ] ⬜ Medir o tamanho do arquivo e o tempo de carregamento (as imagens estão embutidas em base64).

---

## Ordem sugerida

1. **Agora:** commitar as rodadas de hoje, deixar uma sessão só no `index.html`, esconder o painel dev e os cheats, e decidir contratos e o nome.
2. **Próximas semanas:** polir os 10 chefões, um por vez, jogando contra cada um. Ligar a cauda do Açu na carteira.
3. **Depois:** primeiro teste com 5 jogadores. Anotar tudo e não consertar durante o teste.
4. **Em seguida:** primeiros 10 minutos, economia (carroça e missões) e equilíbrio com base no teste, inclusive do infinito.
5. **Depois disso:** licenças, desempenho e save seguro.
6. **Por fim:** segundo teste com jogadores, página no itch.io e lançamento. A rejogabilidade (desafio diário e o personagem novo) entra em uma atualização logo depois.
