# Beware Gators! — checklist da versão 1.0

Levantado em 17/12/2026. **Atualizado em 18/12/2026** (v0.47), conferido no código.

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
  - Feito: Rei Caiman refeito na v0.47 (sprites novos, monolitos e cutscenes).
  - O Açu albino chega com 99.000 de vida e uns 6,9x o dano, o que provavelmente é demais.
  - Falta: revisar os 10 um por um, jogando contra cada um.
- [ ] ⬜ **Teste com jogadores de fora.** 5 ou mais pessoas que nunca jogaram, sem você explicar nada. Anotar:
  - onde travam e quando desistem;
  - o que nunca descobrem (golpe, Bill, porta da casa, Jacarélandia, quadro, carroça).
- [ ] 🟡 **Os primeiros 10 minutos.**
  - Feito: tutorial da Jacaroa (casa, dentes, cartas e cores, relíquias, inventário e modificadores), cena e tour da loja do Bill, texto "entre em casa", apresentação da Jacarélandia, cena do Dante em toda chegada, caudas explicadas por ele na primeira missão paga e bônus inicial com 3 escolhas.
  - Objetivo do começo: sobreviver o máximo possível e chegar no Dante (wave 15). Sem meta extra, de propósito.
  - Falta: ver no teste com jogadores se tudo isso é entendido sem ajuda.
- [ ] 🟡 **Economia de caudas.**
  - Feito: 12 itens com níveis em duas lojas (Bill e contrabandista). As 31 missões pagam 212 caudas e comprar tudo custa 136, então sobram 76.
  - Hoje só as missões pagam caudas.
  - Arrancar a cauda do Açu na partida já existe (`run.tailN`), mas não vai para a carteira. É a fonte natural: ligar.
  - Desenhar a tabela "o que ganho / em que gasto" da 1ª à 50ª partida e decidir o que fazer com a sobra.
  - O painel dev já soma caudas para testar (aba JOGO).
- [ ] ⬜ **Desempenho.** Medir o FPS em notebook fraco, no fim do jogo (wave 80 ou mais, com modificadores, chuva e chefão), no modo infinito e em Chrome, Edge e Firefox.
- [ ] ⬜ **Save seguro.**
  - Pôr número de versão no save, para migrar quando algo mudar.
  - Testar: fechar o navegador no meio da partida, ficar sem internet e jogar em dois aparelhos.
- [ ] 🟡 **Organizar o projeto.**
  - Feito: final, infinito, ranking, chefões e v0.47 enviados ao GitHub.
  - Falta: enviar o commit "12 minutos para o nevoeiro" (só está neste computador), commitar as rodadas seguintes (baús, Dante, caudas, Ricky, tiros, sprites), tirar os cerca de 345 `.bak` da pasta e trabalhar em uma sessão por vez no `index.html`.
  - Decidir o número da próxima versão e escrever as notas (o jogo ainda mostra 0.47).

## 2. Pela metade: terminar ou esconder

- [ ] 🟡 **Contratos do Bill.** O código está pronto e completo, mas desligado (`CT_ON = false`). Decidir: ligar e equilibrar, ou ✂️ tirar da 1.0.
- [x] ✅ **Carroça do Bill e mala do contrabandista.** 7 itens de loja no Bill e 5 de relíquias no contrabandista, com 1 a 3 níveis, valendo em toda partida. Falta só sentir os preços jogando.
- [ ] 🟡 **Missões do quadro.** 31 missões, fila de marcos e Dante funcionando, mas nenhuma foi jogada de verdade. Equilibrar metas e caudas depois do teste.
- [ ] 🟡 **Modo infinito.** Funciona e cresce sem teto (vida +4% composta, horda até 2x), mas o equilíbrio não foi jogado. Os chefões dele só revezam Açu albino e Purussaurus.
- [x] ✅ **Caçador de Recompensas.** Agora é o Dante, com sprite próprio, cutscene e lugar fixo na Jacarélandia.
- [ ] 🟡 **Quem libera o quê.** Dante (conhecido na wave 15) → bônus inicial e missões (pela missão de apresentação: chegar de novo até a wave 15). Contrabandista → relíquia da wave 1 (1 sorteada; escolher entre 2 ou 3 custa caudas). Cuca → feitiço do pântano (condição da partida). Bill → loja. Tio Tinga → bebidas. Falta jogar o começo do zero para ver se a ordem faz sentido.
- [ ] 🟡 **Conquistas (46).** Refeitas e mais difíceis. Falta conferir se as metas (100 mil abates, wave 20 em 15 min) estão justas.
- [x] ✅ **Ícone da Bota de Couro.** O item saiu da carroça, e quem comprou recebe as caudas de volta.
- [ ] 🟡 **Armas do primo Antony** (uzi, revólveres, rifle, lança-chamas). Funcionam, mas o equilíbrio não foi testado em partida.
- [ ] 🟡 **Sprites.** Lista levantada (seção 8). As 97 relíquias estão prontas; faltam 45 sprites, e os 18 mais visíveis são os do bônus inicial e das cartas da porta.
- [ ] 🟡 **Balanço das últimas mudanças.** Uzi e revólveres mais fortes, escopeta mais fraca e revólver empurrando o dobro. Conferido só pelos números, sem jogar partidas.
- [ ] 🟡 **Sons novos da uzi e do revólver.** Prontos, mas falta ouvir o volume no jogo.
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
- [x] ✅ 65 cartas, tags, 97 relíquias, maldições e presentes
- [x] ✅ Loja do Bill em etapas e Contrabandista
- [x] ✅ Aliados: primo Antony, filhote, castores, Joey, capivara, sapos, Mordedora e Tio Tinga
- [x] ✅ Defesas: cercado, paliçada, trincheira, placas, minas, armadilhas, para-raio, fogueiras e besta
- [x] ✅ Jacarélandia: cidade andável, conquistas, Jacarepédia (com close no rosto dos chefões), Boss Run, boteco, quadro de missões, carroça do Bill e mala do contrabandista
- [x] ✅ Inventário (TAB) com as abas Inventário, Jacarepédia e Missões
- [x] ✅ Progresso salvo no navegador e no servidor, e ranking online com filtro de apelidos
- [x] ✅ História (storyboard), treinamento, patch notes e painel dev (o campo de wave agora usa a wave da tela)
- [x] ✅ Configurações: volumes, mudo, tremor da tela, tela cheia, recarga automática, FPS e mira

## 4. Rejogabilidade (depois do primeiro teste)

- [ ] ⬜ **Desafio diário e semanal:** mesma semente para todos, com ranking próprio. É o maior ganho pelo menor custo, porque o ranking já existe.
- [ ] ⬜ **Pactos de dificuldade** antes da partida, em troca de mais caudas ou pontos.
- [ ] ⬜ **Um personagem que muda a regra do jogo**, não só os números: um que só comanda aliados, um construtor ou um com casa-barco.
- [ ] ⬜ **Missões paralelas dentro da partida:** proteger um visitante, escoltar o Bill ou segurar um ponto do mapa.

### Menu mais "jogo" (reaproveita dados que o jogo já guarda)

- [ ] ⬜ **CONTINUAR com contexto:** último personagem e melhor wave ("melhor: wave 64"), ou a caveira e a wave do infinito para quem zerou.
- [ ] ⬜ **Sua posição no ranking** direto no menu ("#12 no mundo · ZEROU"), com "falta 1 wave para passar o fulano".
- [ ] ⬜ **COLEÇÃO** com porcentagem total ("Pântano 63% completo"): Jacarepédia, relíquias, chapéus, conquistas e chefões.
- [ ] ⬜ **Desafio do dia** com contador e regra maluca do dia (mesmo item da rejogabilidade acima).
- [ ] ⬜ **PERFIL do jacaré:** horas, abates, dentes, chefões vencidos, personagem e arma favoritos e o que mais destruiu a sua casa.
- [ ] ⬜ **Menu que muda com você:** a casa do fundo de pé e iluminada para quem zerou, e o jacaré do menu com a arma do último personagem e os chapéus destravados.
- [ ] ⬜ **Notícias do pântano:** faixa curta com o patch, o desafio do dia e as novidades do Bill (substitui o botão de patch notes).
- [ ] ⬜ **Extras:** jukebox das músicas destravadas, galeria das cutscenes vistas e os créditos do final.
- Evitar: loja com moeda própria no menu, recompensa só por entrar no jogo e mais de 5 botões grandes na tela inicial (o resto fica agrupado em COLEÇÃO e PERFIL).

## 5. Acabamento de produto

- [ ] ⬜ **Esconder o que é de desenvolvedor** na versão pública: o painel dev, os cheats (`bichos`, `cutscene`, `chefoes`, `umtiro`) e os parâmetros `?wave=`, `?ordem=`, `?trocachefe`, `?condicao=`. O código do painel (0806) funciona para qualquer jogador no campo de treino.
- [ ] ⬜ **Licenças.** Conferir a origem e a licença de cada música, som e fonte. Sem isso não dá para vender.
- [ ] 🟡 **Créditos.** Os do final existem; falta revisar o texto e pôr no menu.
- [ ] ⬜ **Teclas remapeáveis.**
- [ ] ⬜ **Controle (gamepad).** Hoje não há suporte. Decidir se entra na 1.0.
- [ ] ⬜ **Idioma.** Todo o texto é pt-BR, escrito direto no código. Decidir se a 1.0 é só pt-BR; o inglês exige tirar os textos para um arquivo.
- [ ] ⬜ **Acessibilidade.** Opção de reduzir os flashes (bordas vermelhas da casa, telas brancas, a vinheta pulsando no final), tamanho do texto e cores para daltonismo nas poças e tags.
- [ ] 🟡 **Histórico de partidas e marcos.** Pronto e gravando no banco (testado em 18/12/2026). Falta decidir o aviso curto de que as partidas são registradas.
- [x] ✅ **Suporte no menu (bugs e opiniões).** Pronto e gravando no banco (testado em 18/12/2026).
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
- [ ] 🟡 Tamanho e carregamento: o `index.html` tem 3,5 MB, mas a pasta de músicas tem 87 MB. Comprimir e carregar cada música só quando for tocar, e medir o tempo.

## 8. Sprites que faltam (45)

Células de 16x16, salvo indicação.

- [ ] **Bônus inicial (12):** mira, luva, saco de dentes, casa, desconto, ganância, dado, raio, fogo, gelo, veneno, trevo
- [ ] **Cartas da porta (6):** gota de sangue, lâmina, barril de pólvora, aposta, troféu, fogueira
- [ ] **Itens de cauda (10, hoje com ícone emprestado):** Mala Maior, Cartão Fidelidade e Comprador Certo primeiro; depois Dente da Sorte, Primeira é Mais Barata, Prateleira, Caixa de Munição, Letras Miúdas, Baú Mais Fundo, Atalho no Brejo
- [ ] **No mapa (4):** armadilha fechada (9x7), lápide do Bebezinho (12x14), bomba do morteiro, caneco do Tio Tinga
- [ ] **Jacarélandia e tutorial (6):** quadro de missões aberto, lampião da carroça, cerquinha, poste com lampião, toras, base da fogueira
- [ ] **Recarga (7 armas, 2 quadros cada):** rifle, besta, tommy, magnum, granada, alien, minigun
- [x] ✅ Relíquias (97) e Ricky (retrato, corpo, pernas, rolamento)
- Opcional: visual próprio para o primo Antony

---

## Ordem sugerida

1. **Agora:** commitar e enviar as rodadas de hoje, fechar o número da versão, esconder o painel dev e os cheats, e decidir contratos e o nome.
2. **Próximas semanas:** polir os 10 chefões, um por vez, jogando contra cada um. Ligar a cauda do Açu na carteira. Em paralelo, os 18 sprites mais visíveis.
3. **Depois:** primeiro teste com 5 jogadores. Anotar tudo e não consertar durante o teste.
4. **Em seguida:** primeiros 10 minutos, economia (caudas e missões) e equilíbrio com base no teste, inclusive do infinito.
5. **Depois disso:** licenças, desempenho (músicas primeiro) e save seguro.
6. **Por fim:** segundo teste com jogadores, página no itch.io e lançamento. A rejogabilidade (desafio diário e o personagem novo) entra em uma atualização logo depois.
