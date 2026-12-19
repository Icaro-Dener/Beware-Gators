# Gator Shooter

Jogo top-down em pixel art feito em HTML5 Canvas puro, num único arquivo, sem dependências nem build.

## Como jogar

Abra `index.html` no navegador.

| Controle | Ação |
|---|---|
| WASD | mover |
| Shift (segurar) | correr (60% mais rápido) gastando **fôlego**: dá uns 3 s de corrida, a barrinha aparece embaixo dos pés; se esgotar (barra vermelha piscando) só volta a correr com 30% de fôlego. No começo da partida aparece uma dica de SHIFT e BOTÃO DIREITO, e o HUD tem o quadrado do golpe ao lado da munição |
| Mouse | mirar (o jacaré vira para a mira: de lado, de frente quando mira para baixo e de costas quando mira para cima, com a arma atrás do corpo; as pernas continuam as antigas, de lado) |
| Clique esquerdo | atirar (shotgun) |
| Clique direito | corpo a corpo escolhido no loadout (faca: dano 28, recarga de 0,85 s); segurando, golpeia sozinho sempre que recarrega (com o golpe rápido, como a katana, o jacaré fica na pose do golpe entre um e outro, sem voltar para a arma; com recarga de até 0,75 s o som de "golpe pronto" não toca) |
| R | recarregar até encher (a escopeta só volta a atirar com a recarga completa) |
| 1 / 2 / 3 | trocar de arma (escopeta, uzi, revólveres — depois de comprar) |
| Roda do mouse | zoom da câmera, suave (aproxima/afasta e para num passo que mantém o pixel art nítido; na loja rola os itens) |
| M | liga/desliga o som |
| TAB | abre/fecha o **inventário** (painel na esquerda: armas, corpo a corpo, upgrades com nível, relíquias e atributos; passe o mouse num ícone para ver o que faz) |
| 1 / 2 / 3 | escolher carta de upgrade |
| ESC / P | pausar (continuar, configurações, recomeçar, voltar ao menu). Durante o jogo o mouse fica preso na janela: ESC solta e pausa, e qualquer clique ou tecla prende de novo |
| Clique no jogo | prende o mouse na tela durante a partida (a mira segue o movimento); ESC solta e pausa |
| R (no game over) | recomeçar |

**Fim da partida**: quando a casa cai, a câmera vai até ela, a casa leva várias explosões e desaba afundando no chão; depois aparece o placar com **wave, abates e tempo** e o **GOLPE FINAL**: o inimigo (ou o fogo, ou o raio) que deu o último dano, com o retrato dele.

**Sons por inimigo**: o tiro no tank faz um som curto e seco (ele aguenta muito tiro) e a morte dele é densa e pesada; o rusher tem um estalo agudo e morre com um guincho estridente.
| ESC (no game over) | voltar ao menu |

No começo da partida aparece a dica **SHIFT correr · BOTÃO DIREITO (golpe) · TAB inventário**. Ela é obrigatória: cada tecla só some da dica depois de usada.

## Munição

- A escopeta tem **alcance curto**: os chumbos andam uns 650 px (metade da tela) e **caem no chão** (quicam, levantam terra e uma poeirinha); cada chumbo tem ±15% de variação, então uns caem um pouco antes e outros um pouco depois.
- Os chumbos da escopeta (e do Primo Antony) usam o sprite do tiro do revólver, um pouco maior e mais esbranquiçado; com a carta Calibre Maior a partir de +50% eles viram o tiro da uzi.
- A escopeta tem 6 cartuchos, e a reserva começa com só 6 (máximo de 30; no modo horda começa em 24 e cresce +2 por wave, até 60). A munição é escassa de propósito: a faca é a arma para economizar cartuchos.
- Cada cartucho leva 0,25 s para recarregar e sai da reserva. **A escopeta não atira no meio da recarga**: começou a recarregar, só volta a atirar quando enche (ou acaba a reserva). Clicar durante a recarga dá um clique seco e a barrinha pisca vermelha. O golpe ainda cancela a recarga.
- **Indicação de recarga**: uma barrinha fina amarela em cima da cabeça do jogador vai enchendo. No painel de munição, o cartucho que está entrando pisca. Com a arma vazia e munição na reserva, a tecla **R** pisca em cima da cabeça.
- **Sons de recarga**: cada arma tem som de abrir e fechar. Escopeta: abre o tubo, cada cartucho entra com um clique (tom levemente variado) e no fim dá a bombada "chk-chak". Uzi: solta o pente (cai no chão) e no fim pente entrando + ferrolho. Revólveres: tambor abrindo com as cápsulas caindo e no fim tambor fechando + cão armando.
- **Tremor ao atirar**: além do tremor que já existia, a câmera dá um coice para trás do tiro (escopeta 9 px, revólver 5, uzi 2,2), respeitando o ajuste de "Tremor da tela"; revólver e uzi também tremem um pouco.
- **HUD limpo** (inspirado no print de referência): painéis escuros com cantos em pixel e pouca informação na tela. A escala acompanha a altura da tela.
  - **Embaixo à esquerda:** barra da casa em pixel art ("vida/máx" dentro, verde e vermelha abaixo de 30%), com a mesma margem do painel de munição, e os **dentes** num painel pequeno ao lado.
  - **Topo no meio:** "WAVE N" (entre waves: "WAVE N · Xs"; na loja: "VELHO BILL").
  - **Topo à direita:** uma etiqueta por tag (ícone, nome e bolinhas dos bônus ligados); a borda fica da cor da tag quando liga o primeiro bônus.
  - **Chefão:** barra no meio, embaixo da wave, entre os painéis da esquerda e as tags.
  - **Embaixo à direita:** painel de **munição** com um cartucho em pé para cada bala do pente (vermelho; laranja com pimenta; azul no tiro do Sangue Frio) e **"pente / reserva"**. Uzi e revólveres usam balinhas. Ao lado, um quadrado com o **golpe** (escurece durante a recarga, com os segundos). Com mais de uma arma, os nomes aparecem pequenos em cima ("1 ESCOPETA 2 UZI…", a atual acesa).
  - **Fôlego:** barrinha fina embaixo dos pés, só aparece quando não está cheio (vermelha piscando ao esgotar).
  - **Mira:** duas opções em **Configurações → Mira**: **Completa** (`mira-completa.gif`, anel com marcas) e **Simplificada** (`mira-simples.gif`, círculo com cruz fina). As duas fecham ao atirar (2 quadros) e abrem um pouco a cada tiro.
- **Fonte**: voltou a ser a monospace (a Pixelify Sans ficava pouco legível).
- **Escolher upgrade não mostra mais texto na tela**: a linha da tag no HUD da direita pisca (mais forte quando liga um bônus de conjunto).
- **Dano contínuo**: inimigo pegando fogo ou envenenado mostra um contador ao lado (laranja com bolinha para fogo, roxo para veneno) que vai somando o dano enquanto o efeito dura e some logo depois que acaba.
- Ao morrer, os inimigos raramente derrubam caixas de munição: 8 cartuchos (0,4%), 4 (1,5%) ou 2 (4,3%). Nas **waves 1 e 2** a chance de drop é 2,5x maior. Quando a munição aperta a sorte ajuda: com a **reserva vazia** a chance de drop dobra, e **sem nenhuma bala** (nem na arma) fica 3,5x maior; a munição que está faltando (12 ou 9 mm) cai com mais frequência. Todos os drops somem depois de 5 s. A fonte principal de munição é a caixa do fim de cada wave.

## Modos

- **Campo de treino**: dois espantalhos no gramado, em cima à direita da casa, entre as árvores, e a casa só de enfeite, para treinar o tiro e a faca. Os espantalhos não morrem e não machucam (por isso o treino não mostra os corações): balançam quando levam tiro e mostram o dano. Um deles tem chapéu de palha, que voa longe no primeiro tiro (e não volta). Se a munição acabar de vez, aparece uma caixa ao lado da casa.
- **Chapéus**: 5% dos jacarés nascem de chapéu (palha, marrom, preto ou boné, sorteado). Ao morrer, o chapéu cai no chão e some como os itens (5 s, piscando no fim); chegue perto e aperte o **botão direito** para pegar (perto de um chapéu o botão direito pega em vez de dar facada), e o seu jacaré passa a usar o chapéu até o fim da partida. Só dá para usar um por vez: pegar outro troca, e o antigo cai no chão. O chapéu do espantalho também dá para pegar. Sprites em `sprites/treino/espantalho.png` e `sprites/chapeus/`.
- **Roguelike**: defenda a casa no centro, wave após wave. A partida começa com uma cutscene: o jacaré sai de dentro de casa pela porta e reclama "os vizinhos não me dão um dia de folga" (clique ou E pula/continua). Depois vem o aviso grande "DEFENDA SUA CASA" com a casa contornada, e só então a horda começa. Os jacarés vêm das bordas e mordem a casa; se a vida dela chegar a zero, você perde.
  - O jacaré básico é lento e frágil, com vida e velocidade fixas. O que cresce a cada wave é a quantidade e o ritmo (veja **Curva de dificuldade** abaixo).
  - **Ordem de estreia variável**: a cada partida, tank, range, rusher e healer estreiam numa ordem sorteada nas waves 5, 10, 15 e 20 (teste: `?ordem=range,tank,healer,rusher`). A quantidade de cada tipo conta a partir da wave em que ele estreou, e os eventos (ventania, lua cheia, neblineiro) só aparecem depois da estreia do inimigo deles. Rushers cedo vêm no máximo metade da wave + 2. O painel dev mostra a ordem da partida.
  - **ELITE** (`sprites/inimigos/elite/`): jacaré preto de **machado de batalha**, desenhado maior (escala 5). Anda balançando o machado de um lado para o outro e, ao morder a casa, a cerca ou o primo, desce o machado com um rastro vermelho (`machado-golpe.gif`). 380 de vida, velocidade 58, 22 de dano por golpe a cada 1,4 s, quase não é empurrado. Fraqueza: **EXPLOSÃO** (2x). Aparece a partir da wave 10 com 30% de chance por wave, nunca em duas waves seguidas (fora de wave de alívio, de evento e do chefão), até 2 a partir da wave 16, sempre antes dos últimos 30% da wave. Na primeira vez aparece o retrato dele. Ao morrer solta **sempre um presente** e 5 a 7 dentes; o tiro e a morte usam o som pesado do tank.
  - **Elites mais frequentes:** podem vir em **waves seguidas** (não há mais intervalo). A chance começa em 30% na wave 10 e sobe 1,2% por wave (até 80%). Quantidade: 1, com chance de +1 a partir da 16, da 28 e da 40; se a dificuldade adaptativa diz que está **fácil demais**, vem +1 (ou +2). Máximo de 6 por wave.
  - **Armadura dos básicos** (sprites do primo Antony): a partir da **wave 26** os básicos podem vir de **capacete** (4% a mais por wave, até 90%), com **+40% de vida**; quando essa vida extra acaba o capacete voa longe ("CAPACETE!"). A partir da **wave 41** podem vir de **colete à prova de balas** (4% por wave, até 80%), que corta **35% do dano dos tiros** (o golpe corpo a corpo não). Quem usa capacete não usa chapéu.
  - **Rusher da dinamite:** 2% dos rushers vêm com uma dinamite acesa nas costas. Ao chegar na casa, numa cerca ou no Antony, **explode na hora**: 45 de dano na casa, 70 na cerca, 30 no Antony e 60 nos jacarés em volta. Se você matar ele antes, a dinamite explode só nos jacarés em volta.
  - **Dificuldade adaptativa** (escondida): no fim de cada wave o jogo olha a casa. Se ela terminou abaixo de 40% ou perdeu mais de 35% da vida na wave, o ritmo cai; se terminou acima de 85% perdendo menos de 8%, o ritmo sobe. Ele sobe 0,25 e desce 0,5 por wave (desce rápido para não derrubar a casa numa wave ruim), só começa na wave 4, e no meio-termo volta devagar para o normal. O ritmo (-1 a +1) muda a quantidade de jacarés em até ±15%. Apertando, também dá até +20% de dentes e até +15% de chance de elite (eventos não são afetados); aliviando, dá até 2,5x de chance de presente e até +2 presentes na wave. O painel dev mostra o ritmo.
  - Antes a ordem era fixa; o texto abaixo descreve cada inimigo. Wave 5: **Tank** (maior que o básico, 240 de vida, resistente a tiro (65% do dano) e fraco a golpe (3x: a faca derruba em 3 golpes), sai sempre na primeira parte da wave (nunca nos últimos 40%), lento (50, o básico anda a 70), mordida de 18 na casa contra 5 do básico, quase não é empurrado). A partir daí aparecem tanks misturados na horda, um a mais a cada 2 waves. Wave 10: **Range**, um gavial armado (60 de vida). Ele não chega perto da casa: fica rondando em volta da clareira, sempre virado para ela, para, abre o olho para mirar e atira de longe (bala branca grande, 5 de dano, um tiro a cada 2,8–4,2 s e 0,7 s mirando antes). São poucos: 1 por wave nas waves 10–12, 2 nas 13–15 e no máximo 3. 6% dos ranges vêm com **dois revólveres** (atiram duas vezes seguidas) e 5% com **escopeta** (4 chumbos de 3). Aparecem 3 ranges na wave 10, um a mais a cada wave, até no máximo 5 por wave. A mira deles erra bastante no começo e vai ficando mais precisa a cada wave. Wave 15: **Rusher**, uma jacarezinha de lacinho que corre muito (175 contra 60 do básico) e tem pouca vida (12). A mordida dela é fraca (2), mas vem a cada 0,3 s (o básico morde a cada 1 s). São 4 na wave 15 e +2 por wave, até 12. Wave 20: **Healer**, um jacaré curandeiro com uma chama verde na mão, que brilha bastante (de dia e de noite). Ele não ataca e nunca se aproxima da casa: anda num anel em volta da clareira, puxando para o lado onde há jacarés machucados, e a cada 1,2 s solta uma onda de cura que cura todos os machucados num raio de 340 px (14 + 5% da vida máxima de cada um), com raios verdes e os curados brilhando verde. Tem 70 de vida. É 1 na wave 20, +1 a cada 2 waves, até 4.
  - **Waves de estreia** (5, 10, 15, 20: quando entra um inimigo novo) vêm com 75% dos jacarés, para a novidade ser a única coisa difícil. **Rushers** mordem a cada 0,5 s (antes 0,3 s) e vêm no máximo 10 por wave (antes 12): no simulador eram eles que derrubavam a casa na wave 20.
  - **Retrato do inimigo**: na estreia de um inimigo (e na wave 1, com os básicos e "OS JACARÉS ESTÃO VINDO") ele aparece na esquerda, sempre olhando para a direita, andando no lugar com pernas e braços animados (o healer mexe a vela, o range segura o revólver).
  - **Range** (buff): atira a cada 1,8-2,8 s (antes 2,8-4,2) e vem mais: 1 na wave 10, +1 a cada 2 waves, até 6.
  - **Jacaré Açu volta a cada 10 waves** (21, 31, 41...) sem apresentação, só como desafio: cor alternativa vermelho-ferrugem (no berserker fica roxo como sempre), +50% de vida e +35% de dano na casa a cada volta, e cada rugido (na chegada e ao virar berserker) chama **5 rushers**. Depois dele também vêm as SUPER cartas.
  - **Jacaré Açu**: morde a casa mais forte (investida 55, agarrão 8 por tique, arranco 60). Fogo e veneno aparecem nele (chamas pelo corpo e caveira em cima), mas ele resiste: só 30% do dano.
  - **Fraquezas**: quando entra um inimigo novo, o retrato dele aparece grande na esquerda, com luz vermelha atrás e **FRAQUEZA: ...** em cima. **Tank**: tiros fazem metade do dano e o golpe faz 2,5x, mas a mordida na casa subiu para 34. **Range**: golpe faz o dobro. **Healer**: o veneno faz o dobro. **Rusher**: frágil, qualquer tiro derruba.
  - **Lados da wave**: os jacarés vêm só por **1 lado até a wave 4**, **2 lados até a 12**, **3 lados até a 20** e depois pelos 4, sorteados a cada wave. O 3º e o 4º lado mandam bem menos jacarés (pesos 1 / 1 / 0,45 / 0,35), para o lado novo não pesar de uma vez. Setas vermelhas piscam na borda da tela nos primeiros 5 s mostrando de onde vêm. O chefão vem de onde quiser.
  - **Curva de dificuldade**: começo mais cheio (12 jacarés na wave 1, +4 por wave até 48 na wave 10) e depois cresce devagar (+2 por wave: 52 na 12, 68 na 20). Chegam em duplas desde a wave 1 (grupos de até 4) a cada 0,75 s, apertando 5% por wave até 0,4 s. Tanks: 1 a cada 3 waves desde a 5 (3 na wave 12). Presente de tank caiu para 8%.
  - **Banners curtos**: embaixo de "WAVE N" só aparece o que mudou (COMEÇOU A CHOVER, JACARÉS MAIS RÁPIDOS, A NOITE CAIU / AMANHECEU), e o inimigo novo só tem o "UMA NOVA AMEAÇA SURGE".
  - **Todos os inimigos ficam mais fortes** a partir da wave 3: +2% de vida e +1,25% de mordida por wave (wave 12: +20% de vida), menos o chefão. Isso não aparece para o jogador.
  - **Wave de alívio**: logo depois de cada visita do Bill (waves 6, 16, 21, 26...) e depois de cada chefão (waves 12, 22, 32...) vem uma wave de alívio (sem aviso na tela): 60% dos jacarés, um tank a menos, sem evento nem chuva nova e com mais presentes (até 7, 6% de chance por jacaré).
  - **Uma coisa de cada vez**: épicas a partir da wave 3, tank na 5, chuva a partir da 7, eventos a partir da 8, range na 10, chefão na 11.
  - **Inimigos evoluem** desde a wave em que aparecem: o **tank** ganha +3,5% de vida a cada wave (240 na wave 5, 450 na 30) e **freia as balas**: 40% param nele; as que atravessam só andam metade do que faltava e dão menos da metade do dano em quem está atrás; o **range** fica mais preciso a cada 5 waves (mira e leque da escopeta mais fechados); o **rusher** fica 8% mais rápido a cada 5 waves; o **healer** cura e dá escudo 8% a mais a cada 5 waves e anda **atrás dos tanks** (sem tank, atrás do jacaré mais próximo), do lado de fora, usando eles de escudo.
  - Para testar uma wave específica, abra o jogo com `?wave=N` no fim do endereço (ex.: `index.html?wave=10`). N é a wave que aparece na tela (os chefões não contam).
  - **Dentes** são o dinheiro do jogo. Há quatro: pequeno (vale 1), grande (5), prata (10) e ouro (25). Quanto mais longe na partida, maior a chance dos valiosos: o grande começa em 7% e vai até 20%, o prata aparece a partir da wave 9 (até 8%) e o ouro a partir da wave 16 (até 3%). Como as waves têm cada vez mais jacarés, a chance de cada um soltar dente cai aos poucos (÷ (1 + 6% por wave)), para a renda crescer de forma gradual. Na wave 1, o básico solta 1 dente 25% das vezes, a rusher 25%, o range 1–2 (80%), o healer 1–2 (90%) e o tank sempre 2–3. Os dentes **não somem**: ficam no chão até você pegar e, no fim de cada wave, todos os que sobraram voam até você. O total fica no canto inferior esquerdo.
  - **Velho Bill**: depois das waves 5, 10, 15… (antes de virar dia ou noite) um jacaré velho mercador chega correndo pela direita com o carrinho de loja e estaciona do lado direito da casa; ao ir embora dá meia-volta e sai pela direita. Na primeira vez rola uma cutscene em que ele se apresenta. Chegue perto do carrinho e aperte **E** para abrir a loja (o jogo para enquanto ela está aberta). A visita dura 45 s com a loja fechada, ou aperte **Enter** para dispensar o Bill e seguir para a próxima wave.
  - A loja é uma janela grande, quase tela cheia, com tema de madeira rústica (`sprites/interface/madeira.png`, ampliada inteira, sem repetir). Os cards são de madeira clara com texto escuro, e a frase de cada item fica justificada e ajusta o tamanho da fonte para preencher o card. À esquerda fica o Bill com o balão de fala e os **serviços**; à direita, 3 abas (1/2/3) com os itens em cards: nome, ícone grande, frase, o que o próximo nível faz (em verde), os níveis em quadrados (os comprados ficam verdes, maiores e brilhando) e o botão de compra (verde = dá para comprar, vermelho = falta dente, cinza = indisponível). Cada nível custa bem mais que o anterior, e a cada visita o Bill traz **só um nível de cada upgrade**. Tudo vale só para a partida atual. Perto do carrinho aparece só a tecla **E** e o carrinho ganha um contorno branco pulsando.
  - **Loja nova (de cima para baixo):** à esquerda o Bill e os serviços; no meio as abas e a **lista vertical** dos itens (cada linha mostra ícone, nome, níveis e preço), com **barra de rolagem** amarela (arrastar, clicar na trilha, roda do mouse ou ↑/↓) e uma seta piscando quando ainda tem item embaixo; à direita o **painel do item escolhido** (clique numa linha): explicação, efeito, níveis e o botão de compra. ←/→ ou 1/2/3 trocam de aba, ENTER compra o item escolhido.
    - **Armas:** a arma escolhida no loadout aparece sempre em primeiro.
    - **Defesa libera aos poucos:** 3 itens na primeira visita (Placas de Metal, **Cercado** e Minas) e +1 a cada visita, nesta ordem: Armadilhas, Primo Antony, Para-raio, Fogueiras, Besta no Telhado. O item que acabou de liberar ganha o selo **NOVO!**.
    - **Defesas novas** (sprites provisórios): **Armadilhas** (4 níveis: 2 a 5 por wave em volta da casa; quem pisa fica **preso 2,5 s** e leva 30), **Fogueiras** (3 níveis: 1 a 3 fixas em volta da casa; **põem fogo** em quem passa perto e iluminam à noite) e **Besta no Telhado** (3 níveis: atira sozinha no jacaré mais perto da casa, 18/26/36 de dano a cada 1,6/1,25/0,95 s).
    - **Relíquias:** só **3 por visita**, sorteadas de novo a cada visita (das que você ainda não tem), sempre com o selo **NOVO!** piscando (também na aba).
  - Em cada aba os itens ficam **sempre na mesma ordem** (na DEFESA: placas de metal, minas, para-raio, primo Antony, cercado), mesmo esgotados ou no nível máximo, e aparecem **3 por vez**: as setas nas laterais, a roda do mouse ou ←/→ (A/D) rolam para os lados, e as bolinhas embaixo mostram quais estão à mostra.
    - **Armas**: Escopeta (+1 cartucho por nível, de 6 até 12), **Uzi** (tiros rápidos e espalhados, dano 9, balas bem grandes, recarga de 0,65 s, atravessa 1 inimigo como a escopeta, mas a bala para uns 120 px depois; 5 níveis de dano e velocidade e, no nível 6, por 600 dentes, **DUAS UZIS**: uma em cada mão, atirando alternado, pente de 60; bom contra grupos; 3 níveis) e **Revólveres** (dois revólveres que atiram um de cada vez, cada um dando seu próprio coice, dano 26 (+5 por nível), cadência de 0,22 s entre tiros (até 0,14 s no nível 6), bala bem rápida e quase sem desvio, recarga de 0,9 s, atravessam 3 inimigos; 6 níveis baratos: 30, 40, 60, 90, 130, 180 dentes). A escopeta usa cartuchos (caixa verde). Cada arma tem a sua munição: a escopeta usa cartuchos (caixa verde), a Uzi (pente 30) usa 9 mm (caixa azul, reserva até 220) e os revólveres (pente 12) usam bala de revólver (caixa vermelha, `sprites/itens/caixa-revolver.png`, reserva até 100). Cada caixa só cai dos jacarés e só aparece no fim da wave se você tiver a arma dela. Os dois revólveres ficam lado a lado, bem separados, inclusive mirando para cima e para baixo.
    - **Defesa**: **Placas de Metal** (ícone `sprites/interface/icone-placas.png`; 15/30/50/80/180 dentes; diminuição de dano 8%, 16%, 25%, 35% e **55%** no último nível, o mais caro e mais forte). A casa muda a cada nível, ganhando placas até ficar toda de metal com grades nas janelas (`sprites/cenario/casa-placas.gif` de dia e `casa-placas-noite.gif` à noite, um quadro por nível), **Minas terrestres** ("CUIDADO! Quem pisar…": +1 mina por nível, até 8, sempre 2 de cada lado da casa; a ponta vermelha de cada mina armada acende num brilho a cada ~2 s; sprites `sprites/itens/mina.png` e `medkit.png`), **Para-raio** (25 dentes, sprite novo): fica em cima do telhado e puxa para si os raios que cairiam na casa, no Antony ou no jogador; aguenta 10 raios (luzinhas no poste) e quebra com um estalo; dá para recarregar; sprite `sprites/itens/para-raio.png`, **Primo Antony** ("Certeza que ele aparece…": +Dano +Vida, 3 níveis, preços 30/80/150; no nível 2 ganha um **capacete** e no 3 um **colete** (`sprites/jogador/antony-capacete-colete.png`); se morrer, os upgrades resetam e o card mostra **RESSUSCITAR**, que o traz de volta no nível 1) e **Cercado** (abaixo). Antony e Cercado têm dois botões separados no mesmo card.
    - **Serviços do Bill** (fora das abas, embaixo do retrato): **CURAR CASA** (tecla 5) deixa a casa em 100% (o Bill não reabastece mais munição). Uma vez por visita; ficam mais caros com o avanço da partida e com os upgrades (armas no reabastecer; Tábuas Extras e Cabana no curar).
    - **Cano novo** (aba ARMAS, só aparece com Cano Serrado, 15 dentes): desfaz o Cano Serrado e a escopeta volta ao normal.
    - **Cercado** ("Melhor maneira de impor limites.", aba DEFESA, 5 níveis): no nível 1 (100 dentes) o Bill monta uma cerca em toda a borda da terra (42 cercas; preços 60/120/200/300/420), deixando a casa, as minas e as armadilhas do lado de dentro. Os upgrades deixam cada cerca mais forte: vida 60 / 100 / 150 / 220 / 300, por 100 / 150 / 220 / 300 / 400 dentes (dá para comprar vários níveis na mesma visita; cada melhoria também **reconstrói as quebradas e enche a vida** de todas). O botão **CONSERTAR** do mesmo card refaz as quebradas e conserta as danificadas; o preço é proporcional ao estrago e sobe com o nível da cerca (2 a 8 dentes por cerca quebrada). As cercas não são vendidas avulsas. Os jacarés que vão até a casa param e mordem a cerca até quebrar, e ela também segura os tiros dos ranges; o jogador e os tiros dele passam por cima. Quando o velho Bill chega, as cercas da vaga e do caminho dele abaixam como um portão e voltam quando ele vai embora.
    - **Poças** (veneno e fogo) são desenhadas em pixel art, em blocos de 4 px, com borda escura, miolo claro e bolhas. **Consumíveis** não ficam mais na mochila nem são vendidos (a aba saiu da loja, que agora tem ARMAS, DEFESA e RELÍQUIAS). Eles vêm dos **presentes** e o efeito acontece **na hora** em que você pega: **Chuva de dinamite** (8 dinamites jogadas em volta, em todas as direções; +2 por nível de Pavio Curto), **Garrafas de veneno** (sprites de café, flashbang e garrafa em `sprites/itens/arremessaveis.png`; 6 garrafas jogadas em volta, como a dinamite; quebram, envenenam quem está perto, 5% da vida/s, e deixam poça), **Pimenta** (+30% de dano, tiro e golpe, e os tiros incendeiam por 7 s), **Café** (8 s com cadência x1,5 e recarga da arma e da faca 1,6x mais rápidas; vapor saindo do jogador), **Flashbang** (tela branca e estouro; todos os jacarés ficam atordoados com estrelinhas na cabeça, até 3 s para os mais perto e no mínimo 1 s; o Açu não é atordoado), **Gelo** (congela os inimigos em volta) ou **Relógio** (para todos os inimigos por 4 s, menos o chefão, com a tela em sépia; a música abaixa quase toda (e volta de onde estava, sem recomeçar) e toca um tique-taque acelerando com um riser; ícone do relógio ainda é placeholder). Ao pegar, aparece no topo um **aviso grande** com o ícone, o nome e o que o item faz; pimenta e café mostram o tempo restante embaixo, no centro.
  - **Healer**: cura a cada 0,9 s num raio grande e dá um **escudo verde** (hexágono) de 25% da vida máxima por 4 s a quem cura, que absorve tiros, faca e explosões. Ao morrer solta uma última onda que cura 30% de quem está perto. Para se destacar, tem um anel tracejado girando em volta dele no chão e quatro formas verdes (losango, triângulo, quadrado e X) girando em órbita; quem está com escudo ganha o hexágono verde em volta e um ícone de escudo em cima da cabeça, e a cura solta cruzes verdes subindo. Os efeitos vêm de `sprites/inimigos/healer/healer-efeitos.png`.
  - **Números de dano**: cada acerto mostra o dano causado em cima do inimigo (os chumbos de um mesmo tiro somam num número só). Quanto maior o dano, maior e mais vermelho o número (branco, laranja, vermelho a partir de 80). No crítico aparece "CRIT" com o número em amarelo. Os números ficam por cima de tudo, inclusive à noite.
  - **Tiros do Range**: balas redondas vermelhas grandes, todas do mesmo tamanho (48 px), girando devagar, lentas (250 px/s, dá para ver e desviar) e com um brilho vermelho pulsando em volta; à noite iluminam o caminho.
  - **Recarga automática** (ligada por padrão, dá para desligar em Configurações): quando o pente ou a escopeta esvazia e há reserva, a arma recarrega sozinha; atirar interrompe. R continua recarregando na hora, mesmo com balas no pente. Desligada, só recarrega com R.
  - **Dano na casa**: cada mordida e cada tiro que acerta a casa mostra o dano em vermelho ("-5", "-20"...), já com o desconto das Placas de Metal.
  - **Chuva**: a partir da wave 7, cada wave tem 22% de chance de começar a chover ("COMEÇOU A CHOVER" no banner). Dura 2 waves e depois fica pelo menos 3 waves sem chover. Na chuva: céu fechado, gotas e respingos, som de chuva; os jacarés andam 15% mais rápido; o chão escorrega um pouco (o jogador demora um pouco a frear e a virar); o fogo da pimenta apaga entre 1 e 2 s; a dinamite tem 25% de chance de molhar e falhar; o cubo de gelo fica mais forte (raio +30%, congela 60% mais tempo); e de vez em quando cai um raio (trovão e clarão) num alvo sorteado na tela: um jacaré (70 de dano em área), a casa (15), o primo Antony (15), uma cerca (15) ou o próprio jogador, que fica atordoado por 0,9 s (anda devagar e não atira). Na chuva venta forte: árvores e tufos balançam umas 4x mais, deitam para a esquerda e passam folhas voando. O som da chuva é baixo e fica abafado na pausa, nas cartas de upgrade e na loja. Teste: `?chuva` na URL força a chuva.
  - **Eventos de wave** (raros: 12% por wave a partir da wave 8, cada evento só depois da estreia do inimigo dele (ventania depois do range, lua cheia depois do rusher, neblineiro depois do tank e do healer), nunca na wave em que chega um inimigo novo, e depois de um evento ficam pelo menos 3 waves sem outro; cada um dura 1 wave, com banner próprio). **Dia quente** (só de dia e sem chuva): tudo fica alaranjado; só jacarés básicos, com 60% mais vida, 30% mais rápidos, brilhando e soltando brasas; a mordida põe fogo na casa (focos que queimam 2/s por 4 s, até 5 focos) e faz 50% a mais no Antony e nas cercas; não pegam fogo e não congelam. **Noite de lua cheia** (só de noite): lua enorme no céu; só rushers, com o dobro de vida e de velocidade e mordida 3. **Ventania** (dia ou noite): vento forte com folhas voando; só ranges, 45% com escopeta e, dos outros, 90% com dois revólveres. **Neblineiro** (só com chuva): neblina que deixa ver só perto do jogador; 70% tanks 50% mais rápidos e 30% healers. Os eventos têm menos inimigos que a wave normal (lua 80%, ventania 60%, neblineiro 50%). Teste: `?evento=hot|moon|wind|fog` na URL força o evento em toda wave; no painel de testes há botões para cada um.
  - Ao fim de cada wave aparecem na frente da porta uma caixa de munição pequena (6 + 2 por wave; 9 mm: 16 + 2 por wave; revólver: 6 + 1 por wave) e um curativo que recupera 12% da vida da casa (a caixa da arma inicial vem 2,5x maior quando ela é a uzi ou os revólveres). Somem em 5 s; com a casa em 100%, o curativo some na hora.
  - Entre uma wave e outra há uma pausa de 4 s.
  - **Ritmo**: a wave 1 já vem com 8 jacarés chegando a cada 1 s (+4 jacarés por wave, cada vez mais seguidos e em grupos maiores); entre as waves a pausa é de 3 s depois de escolher a carta; as caixas de recompensa voam sozinhas até o jogador. Quando sobram 3 ou menos jacarés na wave, eles ficam 70% mais rápidos (um "!" vermelho em cima).
  - **Alerta da casa**: quando a casa leva dano (mordida, tiro, fogo, raio, chefão), as **bordas da tela piscam em vermelho**; quanto maior o dano, mais forte.
  - **Setas de inimigos** (`sprites/interface/seta-inimigo.png`): todo jacaré fora da tela ganha uma seta vermelha na borda apontando para ele (de onde está vindo). Os que estão na mesma direção viram uma seta só, maior e com o número de quantos são; a seta fica mais forte quanto mais perto eles estão; os últimos da wave fazem a seta pulsar e o chefão tem uma seta grande.
  - Na visita do Bill, depois de entrar e sair da loja, sobe uma **gaveta roxa** discreta em pixel art embaixo da tela lembrando: tecla E + "entrar em casa".
  - **Virada do dia/noite entrando em casa**: depois de falar com o velho Bill (abrir a loja), vá até a porta e aperte **E** (aparece uma teclinha em cima da porta). O jacaré anda sozinho até a porta, entra de costas, a tela escurece (zzz), o cenário troca de dia para noite (ou o contrário) e ele sai pela porta de frente; aí começa a próxima wave. ENTER não segue mais o jogo. Se o tempo da visita acabar, ele vai para casa sozinho.
  - Ao entrar em casa o jacaré aparece só dentro do vão da porta, sumindo no escuro (nada de sprite ou arma para fora), e a música da loja some: silêncio lá dentro, e a faixa do novo período começa quando ele sai.
  - **Chefão: JACARÉ AÇU** (`sprites/boss/`, música `musica/jacare-acu.mp3`). Ao dormir depois da wave 10, no meio do sono escuro, um **rugido** acorda o jacaré ("!?" e "um rugido ecoa pelo pântano..."). A música da luta começa junto com esse rugido, ainda no escuro. De manhã, na **wave 11**, o Açu (enorme, 6x a escala do sprite) chega sozinho pela direita e o anúncio mostra o nome com a imagem dele grande rugindo. Ele ruge (empurra quem está perto) e passa a **correr em volta da casa, bem rápido**, numa pista oval. Barra de vida grande no topo com o retrato dele, marcas de 10%, a marca da metade (onde ele fica furioso) e a vida em números. Ataques:
    - **Partes do corpo**: a **cabeça** leva 1,7x de dano e brilha forte quando acertada; o **tronco** leva só 45%; a **cauda** não leva dano de tiro (as balas ricocheteiam), só da faca.
    - **Arrancar a cauda**: **5 facadas na cauda** (aparece "CAUDA 1/5"...) arrancam ela fora: a cauda voa girando e fica caída no chão, jorra sangue que **fica no cenário até o fim da partida**, o toco continua pingando sangue por um tempo e ele fica confuso. **Sem cauda ele não dá mais caudada** (nem deixa rastro); os sprites passam a ser os sem cauda.
    - **Investida (só de lado)**: quando chega a hora, ele corre para um lado da casa, para na altura dela e se prepara (treme, faixa tracejada no chão mostrando por onde vai passar: **vermelha = vai acertar a casa**, **amarela = vai errar**). Durante a preparação dá para:
      - **acertar com a faca** para interromper (um ícone da faca pisca em cima da cabeça dele enquanto dá tempo);
      - **atrair a mira**: se o jogador estiver do lado dele, a mira segue a altura do jogador; leve-a para cima ou para baixo da casa e ele passa reto.
      Errou ou foi interrompido: fica **confuso e atordoado** (estrelinhas na cabeça) e leva **2x de dano**. Quem for atropelado fica **atordoado** (1,5 s). Passando reto ele atravessa o mapa arrebentando cercas e caixas e bate nas árvores da borda. Se acertar a casa (**35 de dano**), bate a cabeça e logo depois...
    - **Mordida que agarra**: crava os dentes na parede e vai **arrancando pedaços da casa** (5 de dano a cada 0,45 s, aumentando com o tempo; pedaços de parede voam). Aparece um alvo vermelho na boca com uma barrinha: **acerte a boca** para ele soltar (e ficar confuso). Se demorar, ele arranca um pedaço grande (40 de dano).
    - **Bote que arremessa**: se o jogador passar na frente da boca, o Açu **agarra ele na boca** e começa um **QTE difícil**: aparece "SE SOLTE!" e uma tecla (**Q**, **F** ou **E**) com uma barrinha de tempo; são 3 teclas seguidas, a primeira com 0,7 s e as outras com 0,5 s (0,4 s no berserker). Acertou as três: o jogador escapa, enfia a faca na boca dele (220 de dano) e o Açu fica confuso. Errou a tecla ou demorou: ele sacode e **arremessa para o outro lado do mapa** (voa girando por cima de tudo) e o jogador cai **atordoado por 1,5 s**.
    - **Caudada**: se o jogador ficar perto da cauda (ou houver cercas e minas por perto), ele gira a cauda e arrebenta tudo num raio grande: cercas quebram, tufos e árvores se desmontam, **minas e caixas de munição são espalhadas**, o Antony leva dano. Quem é atingido fica **atordoado por 1,5 s** (sem andar, atirar nem usar a faca, com o efeito de atordoado na cabeça).
    - **Fase 2 — BERSERKER** (metade da vida): ruge e arrebenta o cenário em volta; brilho vermelho; corre mais rápido atropelando grama, cercas, minas e **esmagando as caixas de munição** do chão, **muito mais rápido** (corre a 760 e investe a 1450); **investidas consecutivas** (vira e investe de novo até 3 vezes), preparação mais curta, menos tempo entre ataques; quando erra fica confuso por mais tempo e leva **2,6x de dano**.
    - **Visual**: sprites verdes normalmente e **roxos no Berserker**, com e sem cauda; na ponta direita da barra de vida fica o **ícone grande da cabeça dele** (verde / roxo, treme quando a cabeça leva tiro). Ele deixa **pegadas** de vez em quando e, enquanto tem cauda, o **rastro da cauda** arrastando (somem depois de uns segundos). Quando a vida zera começa a **cutscene da morte**: a música para, ele ruge, treme e pisca, e **explosões estouram pelo corpo** cada vez mais seguidas por 3 s (soltando sangue), até a explosão final; só então aparece o SUPER UPGRADE (em silêncio). Na explosão final o **corpo some**, voando em pedaços; no chão só fica o sangue.
    - **Câmera tremendo**: cada passo pesado do Açu treme a tela (mais forte perto dele e no Berserker), a investida, a preparação, a mordida e a caudada tremem sem parar, e cada tiro nele dá um tranquinho.
    - O cenário reage: grama perto dele deita de vez e árvores próximas chacoalham forte quando ele passa. A grama não quebra (só deita). Cercas e paredes se **desmontam em pedaços** do próprio sprite; árvores ou são **arrancadas inteiras e voam longe para cima girando**, ou se desmontam. Numa partida nova o cenário volta inteiro.
    - **Munição acabou no meio da luta?** O velho Bill grita "TOMA, GAROTO!" e arremessa lá de fora da tela uma **caixa com 24 cartuchos de escopeta** (ou 60 balas de 9 mm / 30 de revólver, se você começou sem escopeta), que cai girando perto do jogador (de novo, se precisar, 6 s depois de pegar).
    - Vencendo, o **kit médico** que aparece na frente da porta **enche a casa 100%**.
    - No modo horda o jogador não perde vida: os golpes empurram forte e deixam ele tonto (a caudada atordoa de vez). O Açu não congela. Tem **11000 de vida**; derrotado, explode, solta muitos dentes e caixas de munição, e as cartas seguintes são SUPER.
  - Para testar: no painel dev (campo de treino) o botão **bossfight (Jacaré Açu)** começa uma partida já na manhã do chefão; ou abra o jogo com `?boss=1`.
  - **Reabastecimento a cada 5 waves** (5, 10, 15...): ao terminar a wave, todas as munições enchem (escopeta, reserva, 9 mm, bala de revólver e pentes das armas compradas) e a casa volta a 100%.
  - Ao fim de cada wave o jogo congela e aparecem 3 cartas de upgrade; escolha 1 (clique ou teclas 1/2/3). Os upgrades acumulam durante a partida:
    - **SUPER UPGRADE** só depois de derrotar o chefão (Jacaré Açu, wave 11): 3 cartas douradas, cada uma só uma vez: **Jacaré-Bomba** (todo jacaré explode ao morrer, 12 de dano em volta), **Fortaleza** (+30% de vida da casa e conserta tudo), **Fúria do Pântano** (+20% de dano, +12% de velocidade de ataque), **Faca Giratória** (a faca acerta em volta toda, +10% de alcance), **Mira Letal** (+10% de crítico e crítico 2,5x), **Boca de Ouro** (+50% de dentes), **Cinturão de Balas** (+12 de reserva e enche a munição) e **Pulmão de Aço** (correr cansa pela metade, +10% correndo).
    - Cartas minimalistas: ícone grande (`sprites/interface/icones-upgrades-v2.png`, folha 3 x 10 de quadros 32 px em escala inteira, e `icones-cartas-2.png`, folha 3 x 7 com as cartas de status, regra, exclusivas e evoluções), nome, um risquinho da cor da categoria e a descrição com **os números coloridos pela estatística** (dano vermelho, crítico amarelo, veneno verde, gelo azul-claro, fogo laranja, vida verde...). Sem "NOVO", nível ou número de tecla na carta (as teclas 1/2/3 continuam funcionando).
    - **Por categoria**, cada uma com a cor do fundo do ícone (a carta inteira fica nessa cor):
      - **AZUL = ARMAS**: Chumbo Grosso (+10% de dano das armas de fogo), Calibre Amplificado (+10% de tamanho dos projéteis), Espoleta Premium (+2 projéteis), Recarga Rápida (−8% de tempo de recarga por nível, no máximo −45%; a escopeta leva 0,2 s para começar a recarregar, então recarregar 1 cartucho e atirar não compensa).
      - **VERMELHO = MELEE**: Lâmina Afiada (+15% de dano corpo a corpo), Golpe Rápido (−10% de recarga da faca), Aumento Cortante (+10% de alcance), Coice Brutal (+10% de empurrão).
      - **VERDE = RECURSO**: Tábuas Extras (+10% de vida máxima da casa, até 5 vezes), Médico de Campo (+5% de cura nos kits: 12% → 17%...), Catador de Cartucho (+5% de balas nas caixas e +5% de chance de cair caixa), Farpas na Porta (quem morde a casa leva 8).
      - **AMARELO = EXTRAS**: Galope Apressado (+15% de velocidade), Fôlego Rústico (+30% de fôlego), Arrancador (+6% de dentes), Mestre dos Chapéus (ao pegar um chapéu, +10% por nível em dano, cadência, recargas, crítico, velocidade e faca por 3 s, com brilho dourado).
      - **ROXO = ÉPICO** (podem ser pegas mais de uma vez): a partir da wave 2, cada tela de cartas tem 15% de chance de virar uma **tela rara**: as três cartas viram épicas (ou evoluções), nunca misturadas com cartas comuns; com poucas épicas disponíveis elas podem repetir ("UPGRADE ÉPICO À VISTA!"). **Olhar Sanguinário** (+1% de vampirismo, máx. 10: cada abate cura a casa; 1 nível = 0,24 de vida por abate com a casa de 200, **no máximo 0,6 de vida por segundo por nível** (guarda até 2 s de cura), então não segura a casa sozinho), **Olhar Tóxico** (+1,4% de veneno: os tiros envenenam por 3 s (o inimigo fica **roxo**, com poucas bolhas), tirando 1,4% da vida máxima do alvo por segundo, contando no máximo 400 de vida), **Olhar Voraz** (+10% de crítico), **Disparo Congelante** (+20% de chance por carta, até 3, do tiro deixar o inimigo lento por 2,2 s; não pega no chefão), **Tiro Quente** (+20% de chance por carta, até 3, do tiro pôr fogo) e **Sangue Tóxico** (precisa do Olhar Tóxico: inimigo envenenado deixa uma poça de veneno por 4 s; +25% de tamanho por carta, até 3). **Disparo Congelante e Tiro Quente não se misturam**: tendo um, o outro não aparece mais.
  - **MONTANDO UMA BUILD**
    - **Primeira loja**: os jacarés básicos soltam dente com 40% de chance, então na primeira visita do Bill (depois da wave 5) você chega com uns 35 a 55 dentes. Se vier menos de 30, o Bill adianta o que falta. O primeiro upgrade da arma escolhida no loadout é mais barato que comprar outra arma (Uzi: 25, Revólveres: 20, Escopeta: 15; liberar outra arma custa 30 a 45).
    - **Uzi**: no começo de cada wave chegam 24 + 2 por wave de 9 mm na reserva.
    - **Loadout** ("MONTE SEU LOADOUT", antes da wave 1, numa tela só, uma linha para cada escolha: ARMA, CORPO A CORPO e BÔNUS, com 3 opções lado a lado): clique numa opção de cada linha e em COMEÇAR (ou ENTER).
      - **Arma**: **Escopeta** (+1 CHUMBO), **Uzi** (+1 RAJADA; começa com a uzi nível 1, pente de 30 e 120 balas de 9 mm na reserva) ou **Revólveres** (+1 PRECISÃO; pente de 12 e 48 balas de revólver na reserva). A arma escolhida conta +1 na tag dela e puxa as cartas dessa tag. As outras continuam na loja do Bill; sem a escopeta inicial, ela custa 45 dentes para liberar, e não caem cartuchos até você ter uma.
      - **Corpo a corpo**: **Katana** (rápida e longa: recarga 0,51 s, dano 18, alcance +25%, empurra menos), **Faca** (a de sempre) ou **Machado** (lento e pesado: recarga 1,36 s, dano 62, empurrão quase o dobro). Cada uma tem sprite próprio de golpe e ícone (`faca-golpe.gif`, `machado-golpe.gif`, `katana-golpe.gif` e os `*-icone.png`). Com **Terremoto** o machado ganha um rastro vermelho extra (`machado-terremoto.gif`), e com **Corte Duplo** a katana usa uma animação de 6 quadros que desce e volta (`katana-corte-duplo.gif`, 0,42 s; o segundo corte acerta na volta).
      - **Bônus**: **Mira Firme** (+20% de dano das armas: Chumbo Grosso 2), **Braço Forte** (+20% de dano corpo a corpo: Lâmina Afiada 2) ou **Bolso Cheio** (começa com 40 dentes).
    - **Cartas exclusivas** (rótulo "EXCLUSIVA · ARMA" ou "REGRA · ARMA"; só aparecem se você tiver a arma ou o corpo a corpo):
      - Escopeta: Espoleta Premium, Cano Serrado, Cartucho Explosivo, Sangue Frio. No HUD, com Cartucho Explosivo o último cartucho de um pente cheio aparece vermelho com TNT (`municao-explosiva.png`), e com Sangue Frio o próximo tiro crítico aparece dourado (`municao-sangue-frio.png`).
      - Uzi (RAJADA): **Pente Estendido** (+10 balas no pente, até 3), **Gatilho Leve** (+10% de cadência, até 5), **Rajada Selvagem** (REGRA: +40% de cadência, espalha o dobro). Com Pente Estendido a uzi na mão ganha o pente comprido (`uzi-pente-estendido.png` e `uzi-pente-estendido-recarga.gif`).
      - Revólveres (PRECISÃO): **Olho de Águia** (+8% de crítico, até 3), **Bala Perfurante** (atravessa +1, até 3), **Ricochete** (REGRA: a bala que mata pula para o inimigo mais perto).
      - Katana: **Corte Duplo** (REGRA: corta duas vezes, o segundo com 30%). Faca: **Sangria** (envenena 3%/s por 3 s; o golpe fica com a lâmina roxa, `faca-sangria.gif`). Machado: **Terremoto** (REGRA: onda de choque em volta com 40% do dano).
    - **Tags e bônus de conjunto**: cada carta tem tags (CHUMBO, LÂMINA, FORTALEZA, GANÂNCIA, VENENO, FOGO, GELO, EXPLOSÃO, RAJADA, PRECISÃO). Cada nível de carta, relíquia ou a arma inicial soma 1 na tag; com **2** e **4** liga um bônus (aparece um banner quando liga): Agora são **4 níveis de bônus por tag: 2, 4, 10 e 20** (o HUD da direita mostra 4 bolinhas). Cada tag tem ícone próprio no HUD (`sprites/interface/icones-tags.png`, 5 x 2 quadros de 16 px).
    - **Status nos inimigos**: envenenado ganha uma caveira roxa flutuando em cima da cabeça (`sprites/efeitos/veneno.gif`, 3 quadros) e congelado ganha um cristal de gelo nos pés (`sprites/efeitos/gelo.png`), além da cor. Olhar Tóxico e Sangue Tóxico têm ícones novos (`sprites/interface/icones-veneno.png`).
      - CHUMBO: +1 atravessar nos chumbos / +15% de cadência / **10**: +25% de dano das armas / **20**: +2 chumbos e mais +25% de dano.
      - LÂMINA: o golpe aplica os status dos tiros (veneno, gelo, fogo) / matar com o golpe devolve 1 cartucho (escopeta) ou 3 balas (uzi/revólveres) na arma em mãos / **10**: o golpe acerta em volta toda (360°) / **20**: o golpe dá o dobro de dano.
      - FORTALEZA: +20% de vida máxima da casa / a casa leva 20% menos dano / **10**: +40% de vida máxima da casa / **20**: a casa leva mais 25% menos dano.
      - GANÂNCIA: +20% de dentes / 1 troca de cartas grátis por tela / **10**: +50% de dentes / **20**: dentes em dobro.
      - VENENO: o veneno acumula até 3x / quem morre envenenado espalha veneno em volta / **10**: o veneno dá o dobro de dano / **20**: acumula até 6x.
      - RAJADA: +10 balas no pente da uzi / as balas da uzi atravessam +1 / **10**: +25% de dano na uzi / **20**: +50% de dano na uzi.
      - PRECISÃO: +10% de crítico nos revólveres / crítico dos revólveres dá +50% / **10**: +15% de crítico nos revólveres / **20**: as balas dos revólveres atravessam +2.
      - FOGO: o fogo dura 50% mais e quem queima anda 30% mais devagar / quem morre queimando incendeia os vizinhos / **10**: o fogo queima o dobro / **20**: todo tiro incendeia.
      - GELO: inimigos lentos levam +20% de dano / tiro em inimigo lento tem 10% de congelar de vez / **10**: lentos levam +50% de dano / **20**: tiro em lento tem 30% de congelar.
      - EXPLOSÃO: a cada 8 tiros (qualquer arma), um sai explosivo (35 de dano em área) / crítico tem 15% de chance de explodir / **10**: quem morre tem 20% de chance de explodir / **20**: explosões dão o dobro de dano.
    - O **painel de sinergias** fica no canto superior direito (cada tag com o número e os dois bônus acendendo). Nas cartas, **chips** mostram quanto aquela carta avança cada tag ("VENENO 3/4"); o chip fica cheio quando a carta liga um bônus.
    - **Cartas de REGRA** (uma vez cada, mudam o estilo com contrapartida): **Cano Serrado** (+4 projéteis, metade do alcance; a escopeta vira a serrada, com sprite e recarga próprios), **Cartucho Explosivo** (o último tiro de um pente que estava **cheio** explode: raio 85, dano 22), **Sangue Frio** (crítico garantido no primeiro tiro depois de recarregar **o pente vazio até o fim**; recarregar 1 cartucho e atirar em ciclo não ativa mais nenhum dos dois), **Mão Pesada** (faca com o dobro de dano, recarga 50% mais lenta), **Pacto do Pântano** (+40% de dano, casa com 30% menos vida máxima). Cartas novas de tag: **Brasa Viva** (FOGO: fogo dura +1 s e queima +25%), **Frio de Rachar** (GELO: lento +1 s e 10% mais lento), **Pavio Curto** (EXPLOSÃO: +20% de raio nas explosões e +1 dinamite).
    - **Evoluções** (cartas laranja, secretas): quando você junta as cartas certas aparece o aviso **"EVOLUÇÃO DESBLOQUEADA"** e a evolução entra na pool. Ela não é forçada: em cada tela de cartas tem 35% de chance de aparecer no lugar de uma carta, e não é vendida na loja.
    - **Trocar**: embaixo das cartas há **TROCAR [R]** (sorteia 3 cartas novas; custa 5 dentes e sobe 5 a cada troca na partida). Não vale na tela de arquétipo nem na de super. (O banimento de cartas foi removido.)
    - **Relíquias que mudam o jogo** (ícones provisórios): **Botas de Borracha** (anda na água sem ficar lento e não escorrega na chuva), **Sino da Varanda** (FORTALEZA; casa mordida solta uma onda que empurra os jacarés, a cada 8 s), **Cofrinho** (GANÂNCIA; toda wave começa com +10% dos dentes, até 15), **Totem de Osso** (VENENO; 30% dos jacarés mortos deixam poça de veneno), **Mola de Carroça** (LÂMINA; o golpe dá um avanço na direção da mira), **Relógio de Bolso** (o primeiro jacaré que encosta na casa em cada wave para o tempo por 3 s) e **Lampião** (FOGO; 1 a cada 5 tiros sai incendiário).
    - **Relíquias do Bill** (aba 3 da loja): itens passivos únicos, cada um +1 numa tag: Luva de Couro (LÂMINA, faca empurra +25%), Isqueiro Velho (FOGO, +25% de queima), Frasco de Peçonha (VENENO, +1 s), Pedra de Gelo (GELO, lento +1 s), Saco de Pólvora (EXPLOSÃO, +20% de raio), Prego Torto (FORTALEZA, +5 de farpas), Dente da Sorte (GANÂNCIA, +15% de dentes) e Bandoleira (CHUMBO, +6 de reserva). As evoluções também ficam nessa aba (bloqueadas até você ter as cartas). Ícones em `sprites/interface/icones-reliquias.png` (4 x 2 quadros de 16 px).
  - Os atributos ficam no **inventário (TAB)** e mudam em tempo real; o painel fixo da esquerda saiu. As **épicas e os super upgrades** que você já pegou ficam como ícones na direita da tela, em cima do ícone da corrida (borda roxa = épica, com a quantidade **x2, x3...** no canto; dourada = super). Inimigo **envenenado** fica bem verde soltando bolhas, **lento** fica azul-gelo com flocos caindo, e **pegando fogo** fica laranja soltando brasas.
  - **Explosões** usam o sprite oficial (`sprites/efeitos/explosao.gif`, 8 quadros de 33 px) com um tremor leve de câmera: dinamite (desenho menor, o raio do dano é o mesmo), minas, Jacaré-Bomba (menor) e a morte do Açu.
  - **Presentes**: ao morrer, 2% dos jacarés (25% dos tanks) soltam um **presente** (`sprites/itens/presente.gif`), **no máximo 4 por wave**. No chão ele é maior, tem um **brilho** pulsando e uma **coluna de luz** subindo; fora da tela, um ícone pulsando na borda aponta onde ele está. Chegando a ~280 px (mais com o Ímã) ele **voa até você**. Ao pegar, abre e a tampa voa e um dos 7 efeitos acontece na hora (dinamite, veneno, pimenta, café, gelo, relógio ou flashbang).

## Dev mode

**Como abrir:** no campo de treino, digite **0806** (vale para qualquer um). Quem tem o apelido **icarodener** no ranking também abre e fecha com **P**, em qualquer tela: menu, Jacarélandia, treino e roguelike. Para esse apelido a pausa fica só no ESC. O × fecha o painel.

**Topo, sempre visível:**
- Status ao vivo: modo, wave, fase e vida da casa.
- Velocidade do jogo: ❚❚ (congela), .25×, .5×, 1× e 2×. Ao fechar o painel, volta para 1×.
- Atalhos **matar** (todos os inimigos) e **curar** (casa cheia).

**Abas:**
- **JOGO**
  - Partida: treino, roguelike do zero (sem Jacarélandia e sem abertura) ou menu.
  - Wave: campo (1 a 110) com − / +. "Jogar nela" começa o roguelike direto nessa wave, já com o personagem e o cenário certos. "Pular para ela" funciona durante o roguelike. Abaixo do campo aparece o que é aquela wave (por exemplo "chefão: a cuca · pântano" ou "wave 41 na tela · queimada"), porque o número do painel conta os chefões. Também tem atalhos para o começo de cada cenário (1, 23, 45, 67, 89).
  - **Build automática**, ligada por padrão: começar numa wave sorteia as cartas que a partida teria dado até ali, como no Boss Run.
  - Fluxo da wave (só no roguelike): terminar a wave, começar já, abrir cartas, bônus inicial, noite na cabana (pacto) e achado do 1º item.
  - Personagem: Frank, Ricky ou Tony, já com a arma e o golpe de cada um.
  - Trapaças: munição infinita, casa invencível, todo inimigo solta presente, toda escolha de cartas com épica, encher munição, curar a casa, encher fôlego, habilidade pronta.
- **INIMIGOS**, separados por mundo (Pântano, Cheia, Queimada, Místico e Assombrado; abre no cenário atual):
  - Os 6 inimigos do mundo com miniatura, papel (básico, tanque, atirador, rápido, suporte, elite) e quantos estão vivos. O Assombrado mostra também o slimy.
  - Quantidade por clique (1, 3, 5, 10 ou 20). Arma do range (padrão, revólver, 2 revólveres, escopeta). Capacete, colete e dinamite valem para qualquer inimigo comum.
  - "Um de cada" solta os 6 do mundo de uma vez.
  - Chefões do mundo, cada um com: **no treino** (aparece ao lado da casa), **luta** (roguelike na wave dele) e **boss run** (build e relíquias sorteadas). O Crocodilo Australiano e o Caiman Rei, fora do jogo, aparecem no Místico só para o treino.
  - Eventos do mundo: ligam o evento e soltam o bando com o inimigo daquele mundo.
- **BILL:**
  - Bill e dentes: chamar ou mandar embora o Bill e o contrabandista, abrir a loja na hora, rever a cutscene, +20/+100/+1000 dentes ou zerar.
  - **Escolhas da cabana:** escolha a carta da esquerda (ir à caça, qualquer evento ou um encontro único) e a da direita (trancar a porta, cada maldição, pacto do diabo pagando dentes ou casa, ou um único). "Abrir com essas" abre a noite na cabana com as duas, sem sorteio. "Sortear normal" usa o sorteio da partida. "Começar a wave" mostra o efeito, e "limpar efeitos" tira pacto de sangue, votos e casa amaldiçoada e libera os únicos de novo. Embaixo aparece o que a escolha deixou valendo.
  - **Contratos:** o contrato atual com barra de progresso, mais os botões cumprir agora, +1 progresso, simular fim de wave (para os contratos de casa, sem golpe e waves), Bill volta e paga, contratos novos na loja e rasgar. Também dá para **assinar direto** qualquer um dos 26 contratos (com busca; * marca os que hoje não apareceriam na loja).
- **CARTAS:** busca por nome ou descrição; cada carta tem −, +, +5 e máx. Também tem "zerar todas" e "+10 cartas sorteadas". As épicas respeitam as regras de exclusão (gelo × fogo, tóxico liga o veneno).
- **ARSENAL:** armas (o "+" indica que ainda não é sua e será dada), dar todas as armas, corpo a corpo, consumíveis (+5 de dinamite, pimenta, gelo e cerca), relíquias (busca, ligar e desligar uma por uma, dar todas, tirar todas) e cauda do Açu.
- **DEFESA:** cada defesa e parceiro vai para o nível máximo, com botões "todas/todos" e "tirar".
- **MUNDO:** cenário (os 5 e o tema azul; no roguelike a wave vai junto), sortear a paleta do 1º cenário, noite, chuva e raio.

**Usabilidade:**
- Com o painel aberto, o mouse fica solto.
- Clicar num botão não prende mais o foco: o WASD continua andando.
- Rolar o painel não dá zoom na câmera.
- As ações que precisam de um campo, quando feitas no menu ou na Jacarélandia, abrem o treino sozinhas.
- Botões que não valem no momento aparecem apagados, com o motivo ao passar o mouse.

**Bill do treino igual ao da partida:** no treino, o Bill agora tem as mesmas abas do roguelike, todas liberadas: ARMAS, DEFESA, PARCEIROS e **CONTRATOS**. Ele não vende mais relíquias, que ficam com o contrabandista, como na partida. Toda chegada traz 3 contratos. Os abates no treino contam para o contrato, o HUD do contrato aparece e o Bill paga (ou rasga) quando volta.

**Bugs corrigidos do painel antigo:**
- O − / + da wave travava em 60.
- "Jogar nessa wave" a partir do treino caía na Jacarélandia.
- Depois de qualquer clique no painel, as teclas paravam de chegar ao jogo.
- Os chefões de cada wave podiam vir trocados pela rotação da partida.

Testado no navegador: as 45 cartas possíveis da cabana abrem, aparecem e podem ser escolhidas (o evento escolhido vale na wave seguinte). No treino, aceitar um contrato na loja, matar jacarés, cumprir e o Bill pagar na volta (+24 dentes). Depois da aba BILL, 1.477 cliques automáticos sem erro. Antes dela, 1.418 cliques automáticos em todos os botões de todas as abas e mundos, no treino e no roguelike, sem nenhum erro. Também testados: os 10 chefões no treino, luta e Boss Run, P com e sem o apelido e o 0806.

## Menu e configurações

Botões do menu, de cima para baixo: **JOGAR** (modo horda), **HISTÓRIA**, **TREINAMENTO** (campo de treino) e **CONFIGURAÇÕES** (também abre pela pausa, ou com C no menu).

Em Configurações: volume da música, volume dos efeitos, som ligado/mudo (M), tremor da tela (desligado, baixo, normal, forte), tela cheia, recarga automática e contador de FPS. Ao lado aparece a lista de controles. **PADRÃO** volta tudo ao original. Os ajustes ficam salvos no navegador. Mouse ou teclado (↑↓ escolhe, ←→ ajusta, ESC volta).

## História

No menu, o botão **HISTÓRIA** (ou a tecla H) mostra o storyboard *Beware Gators*: os 10 quadros de `sprites/historia/historia.gif`, um por vez em tela cheia, com o texto aparecendo como máquina de escrever na faixa preta de baixo de cada quadro. Clique, espaço ou Enter avançam (o primeiro clique completa o texto); ESC volta ao menu. Durante a história toca **Gator Story** (`musica/gator-story.mp3`), que começa do início toda vez e dá lugar ao tema do menu ao sair.

## Eventos, chefão e ajustes

- **Eventos mais leves:** Dia Quente (vida x1,3, velocidade x1,15, mordida x1,25, 85% dos jacarés), Lua Cheia (rushers com vida x1,4, velocidade x1,5, mordida 2, 60% dos jacarés), Ventania (28% dos jacarés; 30% com escopeta, 60% dos outros com dois revólveres), Neblineiro (tanks x1,25 mais rápidos, 40%).
- **Eventos com destaque:** o anúncio de cada evento mostra o retrato grande do inimigo, como na apresentação, com o nome da gangue: **JACARÉS EM BRASA**, **GANGUE DE RUSHERS**, **BANDO DE ATIRADORES**, **TANKS NA NEBLINA**.
- **ECLIPSE** (a partir da wave 20, de dia): a wave é **só de elites** (10% da quantidade normal), o céu fica vermelho-escuro e o sol aparece tampado. Anúncio: **LEGIÃO DE ELITES**. Teste: `?evento=eclipse`.
- **Açu sempre com cutscene:** toda chegada (waves 11, 21, 31...) tem faixas de cinema, a câmera acompanha ele chegando até o rugido e o título "JACARÉ AÇU" ("ele voltou ainda mais forte" nas voltas). O rugido na noite anterior e a música do chefão também valem para as voltas. O retrato na barra de vida voltou ao tamanho grande.
- **Healers:** cada pulso cura e dá escudo só aos **3 jacarés mais fortes** (mais vida máxima) por perto.
- **Configurações → Tamanho do HUD:** NORMAL, MÉDIO ou PEQUENO.
- **Sons por arma:** escopeta, escopeta serrada, uzi e revólveres têm tiros próprios; o primo Antony e os ranges (revólver e escopeta) também; o golpe soa diferente na katana (fino), na faca e no machado (grave e pesado).

- **Fim da bossfight**: o Açu derruba as cercas durante a luta; quando ele morre, o Bill reconstrói o cercado e enche a vida da casa, com o aviso **"CORTESIA DO VELHO BILL! defesas reconstruídas"** (aparece depois de escolher a carta).
- **Cauda do Açu**: dá para arrancar a cauda **só uma vez por partida**. Ela cai e fica no chão **brilhando**, com **"PEGUE A CAUDA!"** em cima e, fora da tela, um marcador dourado piscando na borda apontando para ela. Pegou: libera na loja do Bill o item especial sorteado no começo da partida:
  - **Lança-chamas** (arma, tecla 4, provisório): jato de fogo em cone; o **único dano é fogo** (as cartas e relíquias de fogo deixam mais forte; jacaré do dia quente é imune). Tanque de 100, reserva 400, enche a cada wave; o HUD mostra uma barra de combustível.
  - **Filhote de Açu** (defesa): jacarezinho aliado que **caça só os atiradores (range)**: mordida de 25 a cada 1,3 s, andando mais devagar que o jogador.
  - **Cauda Longa** (relíquia, LÂMINA): o golpe corpo a corpo tem 30% de chance de **atordoar** por 1,2 s.
  - **Foreshadowing**: matou o Açu sem arrancar a cauda? O item aparece na loja **bloqueado**, dizendo o que fazer ("arranque a cauda do Jacaré Açu e pegue ela no chão").
- **Selo NOVO!**: aparece em toda defesa liberada depois da primeira visita, nas relíquias da visita e nos itens da cauda, e **some quando o item é visto** (aparece no painel da direita). A aba perde o selo quando todos os itens novos dela foram vistos.

## Cenário

**Pântano** (`sprites/cenario/`: `tiles-pantano.png`, `arvore-salgueiro.png`, `arvore-alta.png`, `arvore-copada.png`, `tufos-pantano.png`, `pedras.png`, `vitorias-regias.png`):
- **Chão montado com o tileset** fora da clareira: grama clara, grama escura e capim do brejo em manchas suaves (ruído), grama seca em volta da clareira e manchas de lama. Na borda entre dois terrenos, o mais "forte" (água > lama escura > lama > gramas) invade o vizinho com a franja do tileset, em pixel.
- **7 lagoas** espalhadas pela mata (longe da clareira): cada lagoa usa **uma cor só** de água (azul-escura ou verde-água, sorteada); o meio é fundo (afunda mais e fica mais lento) mesmo com a cor igual. Em volta, anel de lama escura e lama, e capim do brejo perto. A água tem brilhos piscando e **vitórias-régias** (3 a 6 por lagoa) balançando devagar. A beira das lagoas ganha juncos.
- **Árvores variadas**: só os 3 modelos novos (salgueiro, alta e copada; a árvore antiga saiu), sorteados, ~28% delas maiores (escala 4 em vez de 3), espelhados, e nunca dentro da água ou da lama. Todas balançam, soltam folhas e quebram com o Açu como antes.
- **Gramas novas** (3 tamanhos) misturadas com os tufos antigos; **18 pedras** de 3 modelos, de preferência perto da água (só enfeite, sem colisão; ficam no chão, então os personagens passam por cima delas).
- **Movimento na água**: o jogador fica **mais lento** (rasa 78%, funda 60%) e afunda (os pés somem na rasa, até a cintura na funda), com um anel d'água em volta, respingos, ondinhas a cada passo, som de **splash** ao entrar e de passos na água. Os jacarés **nadam** sem perder velocidade: afundam do mesmo jeito e deixam ondinhas (o Açu não).
- **Chuva muda o cenário**: 30 poças aparecem aos poucos (enchem em ~8 s de chuva, a maioria na terra da clareira) e secam devagar (~26 s) depois que a chuva para. Os pingos fazem ondinhas nas lagoas e nas poças.

- **Luz:** as bordas do mapa ficam bem mais escuras e o centro mais claro; à noite a diferença é maior (bordas ainda mais escuras e o luar clareando mais a clareira).
- **Sangue do Açu** some aos poucos (uns 25 a 30 s depois).
- Depois da wave 15, tudo o que foi destruído no cenário (árvores arrancadas, tufos) volta ao normal.

A partida acontece numa clareira cercada de mata, num mapa maior que a tela: a câmera acompanha o jacaré com zoom (puxando um pouco na direção da mira), e quanto mais longe da casa, mais densa fica a mata. Quando a casa sai da tela, uma seta na borda aponta para ela e fica vermelha quando ela está sendo atacada. Jacarés escondidos atrás da casa aparecem como uma silhueta vermelha por cima dela (só a parte encoberta). Os tiros passam por trás das copas e troncos das árvores que estão na frente deles (só no desenho; o tiro continua igual). As árvores balançam com o vento, soltam folhas e tremem quando um jacaré passa por elas. As bordas ficam na sombra das árvores, o centro tem luz de sol, e alguns vagalumes piscam perto da mata. O jacaré anima as pernas ao andar e pisca de vez em quando.

**Dia e noite (modo horda):** 5 waves de dia, 5 de noite, e assim por diante (noite nas waves 6–10, 16–20…). A noite cai aos poucos no intervalo antes da wave 6 e o banner avisa ("A NOITE CAIU" / "AMANHECEU"). Uma coruja pia quando começa a anoitecer e o galo canta quando começa a amanhecer. À noite tudo fica escuro e azulado (a clareira da casa fica um pouco mais clara, como se recebesse a luz da lua de cima), aparecem muitos vagalumes, o jogador ilumina em volta, os tiros (seus e dos ranges) iluminam o caminho com luz amarelada, a casa acende as janelas (luz amarelada) e os jacarés ficam com um ponto vermelho brilhando nos olhos.

## Música

- **Gator Shooter Theme** toca no menu e no campo de treino; no modo horda (roguelike) a música segue o dia e a noite: de dia revezam **Swamp Attack** (a partida começa com ela) e **Morning Scale**; de noite revezam **Midnight Moss** e **River Wave**. Cada faixa toca até o fim e passa a vez para a outra, e cada dia ou noite novo começa pela faixa que não tocou por último; **Jacaré Açu** toca na luta contra o chefão (o arquivo foi normalizado para o volume das outras faixas); **Old Bill Shop** toca enquanto o velho Bill está na área com a loja (depois a horda volta de onde parou).
- O volume abaixa na pausa e na escolha de cartas. Os volumes de música e efeitos ficam em **Configurações**. M silencia música e efeitos.

## Arquivos

```
gator-shooter/
├── favicon.png   ícone da aba (cabeça do jacaré)
├── index.html      o jogo inteiro (código + sprites embutidos em base64)
├── README.md
├── musica/         músicas (carregadas pelo index.html: precisa ir junto)
├── sons/           originais da coruja e do galo (já embutidos)
└── sprites/        cópias originais dos sprites, só para referência e edição
    ├── jogador/    corpo, pernas, escopeta, uzi, revólver, faca, machado e katana (golpes e ícones), escopeta serrada, recargas animadas da uzi (o pente cai) e do revólver (engatilha; o jogo usa espelhado); jogador-direcoes.png/.gif = sprite sheet com 4 direções (o jogo usa os corpos; as pernas de cada direção estão guardadas)
    ├── inimigos/   basico/, tank/, range/, rusher/, healer/
    ├── velho-bill/ Bill e o carrinho
    ├── efeitos/    explosao.gif (e explosao-sheet.png, a mesma animação em tira)
    ├── boss/       Jacaré Açu: anim/ = uma animação por arquivo (verde e berserker, com e sem cauda: andar, mordida, batida, rugido, cauda; os -strip.png são os usados no jogo), corpo caído (acu-morto), cauda arrancada, pegada, rastro da cauda, ícones da vida e atordoado.gif; antigo/ = versões anteriores (sheets juntas)
    ├── itens/      itens da loja, caixas de munição, dentes, fogo
    ├── cenario/    casa, areia, grama, tufos, árvore
    ├── interface/  ícones das cartas (icones-upgrades-v2.png), título, mira, seta de inimigo
    ├── historia/   storyboard Beware Gators
    └── antigos/    versões antigas que não são mais usadas
```

Todos os sprites estão embutidos no `index.html`, então mexer na pasta `sprites/` não muda o jogo: ela serve para guardar os originais.

## Simulador de balanceamento

`sim_bot.js` (não é carregado pelo jogo) tem um bot que joga sozinho no navegador para testar a dificuldade: só enxerga o que está na tela, mira com erro, troca de alvo com atraso, atira de perto, vai na faca contra o tank, pega munição, escolhe cartas e compra na loja do Bill. O chefão fica de fora (mecânica própria). Uso no console com o jogo aberto:

```js
const s = document.createElement('script'); s.src = 'sim_bot.js'; document.body.appendChild(s);
SIM.start({ err: 0.22, react: 0.55 }); SIM.run(200000)   // devolve a wave em que a casa caiu e quem mordeu
```

**Rodada da ordem sorteada, elite e dificuldade adaptativa:**
- **Bot:** o desvio da casa só contornava por baixo e às vezes travava o bot na parede, por isso as calibragens antigas usavam um bot pior do que parecia. Agora ele contorna pelo lado livre e vai no elite como vai no tank. Com mira boa (`err 0.18`) ele passa da wave 35; com mira mais humana (`err 0.32, react 0.75`) morre entre a 9 e a 15 ou passa da 30, conforme as cartas.
- **Ventania:** com 60% da wave, eram ~40 ranges na wave 19 e a casa caía em uma wave. Caiu para **35%**, e eventos não recebem o ajuste da dificuldade adaptativa.
- **Dificuldade adaptativa:** subia rápido demais nas primeiras waves fáceis e não descia a tempo numa wave ruim. Agora **sobe 0,25 e desce 0,5**, e só começa a olhar a partir da wave 4.
- **Elite:** 28 de dano a cada 1,3 s pesava demais; agora são **22 a cada 1,4 s**. Na wave 8-9, um elite sozinho tirava 144 de vida do bot mais fraco, então ele passou a aparecer **a partir da wave 10** e nunca em duas waves seguidas. O bônus de chance da adaptativa caiu para +15%.
- **Como o bot morre:** de uma vez, numa wave em que vários básicos chegam juntos (8 mordendo a casa derretem 240 de vida em ~6 s), em geral com a arma vazia. Com poucas partidas por ordem, não deu para dizer que uma ordem de estreia é mais difícil que outra.

## Balanceamento e ajustes (rodada 'balance')

- **Recomeçar**: armadilhas, fogueiras e virotes da besta somem ao perder e começar de novo.
- **Cartas épicas**: a tela rara saiu de 30% para 15% de chance.
- **Munição na wave**: as caixas caem cerca de 35% menos durante a wave (as recompensas de fim de wave não mudaram).
- **Presentes**: no máximo 3 por wave, contando os presentes garantidos dos elites.
- **Nerfs**: Olhar Tóxico 2% para 1,4% por carta (teto de 600 para 400 de vida), Arrancador +10% para +6% de dentes, Corte Duplo com o segundo corte de 50% para 30%.
- **Primo Antony**: de vez em quando anda para um lado da frente da casa. Quando o Açu chega, ele e o filhote fogem com medo para a esquerda ("É O AÇU! Tô fora, primo!"), não atiram e não levam dano; voltam quando a luta acaba.
- **Bossfight**: sem a vinheta vermelha na tela quando a casa apanha; só a moldura da barra da casa (embaixo à esquerda) pisca em vermelho.
- **Velho Bill**: no fim da luta, em vez do banner grande, sobe um texto pequeno (15 px, lilás) por cima da casa: "cortesia do Velho Bill: defesas reconstruídas".
- **Caixa do Bill na bossfight**: é a caixa da munição da sua arma (também no arremesso), maior, dura 30 s e tem coluna de luz, anel pulsando e "MUNIÇÃO!" em cima.
- **Lança-chamas**: alcance de 290 para 420, jato contínuo (tique de 0,04 s com o mesmo gasto por segundo), cone de luz e partículas que chegam até o fim do alcance.
- **Identificar inimigos**: cada inimigo ganha um brilho fraco em volta na cor dele (básico vermelho, tank laranja, range amarelo, rusher azul, healer verde, elite vermelho), um pouco mais forte à noite.
- **Sprites novos** (`sprites/itens/itens-novos.gif`, 3 quadros): lança-chamas (com chama-piloto acesa ao atirar), relógio do presente, armadilha, fogueira animada e as relíquias Botas de Borracha, Cauda Longa, Sino da Varanda, Totem de Osso, Cofrinho, Mola de Carroça, Relógio de Bolso e Lampião. O colete escuro da folha ainda não é usado.

## Correções e efeitos (rodada 'fx')

- **Ranged parado no fim da wave**: se ele era empurrado para fora do círculo enquanto mirava (empurrão da escopeta, sino, explosão), ficava travado para sempre sem andar nem atirar. Agora, depois de começar a mirar, ele atira mesmo fora do círculo e volta a rondar.
- **Treino**: a balestra atira no campo de treino, e o botão do painel "chamar o Jacaré Açu aqui" traz o Açu sem sair do treino (no roguelike o botão continua sendo "bossfight").
- **Balestra**: sprite novo (`sprites/itens/balestra.png`), vista de cima, com o quadro armado e o vazio, e o virote também em sprite.
- **Câmera**: puxa até 30% na direção da casa quando você está perto dela (o efeito some a 1500 px), deixando a casa mais centralizada.
- **Tiros com efeito** (só os do jogador): **fogo** laranja soltando brasas; **gelo** azul-claro com halo e flocos; **veneno** roxo com halo e bolhas; **explosivo** maior, piscando branco, com brilho vermelho e fumaça. Ordem quando há mais de um: fogo, explosivo, gelo, veneno.
- **Lança-chamas**: o jato agora é feito de bafos de fogo que saem do cano com a mira daquele instante, então virar a mira entorta o jato (ele acompanha com atraso). Cada bafo cresce enquanto voa (de 11 para 48 px de raio), perde força e sobe no fim, passando de branco-amarelo para laranja e vermelho, com uma borda escura atrás para dar contraste e fumaça no fim. O dano vem dos bafos (46/s com as cartas de fogo, um acerto a cada 0,1 s por inimigo), com o mesmo alcance (~420 px) e o mesmo gasto de combustível.

## Lança-chamas, fogo e buffs (rodada 'flame2')

- **Som do lança-chamas**: chiado contínuo enquanto segura o tiro (ruído em loop, com volume e timbre tremulando), com um "vuump" ao acender, um sopro ao soltar e estalinhos por cima.
- **Jato**: além dos bafos em cone, uma "mangueira" contínua passa pelo centro do jato (branca perto do cano, amarela, laranja e vermelha na ponta), e ela entorta com atraso quando você vira a mira. Os bafos de fora abrem um cone de cerca de ±10°.
- **Sprites do lança-chamas** (`sprites/jogador/lanca-chamas.gif`): segurando, recarregando (troca do tanque, 2 quadros, na horizontal) e atirando (chama-piloto, 2 quadros).
- **Fogo mais aparente**: o tiro de fogo tem uma chama animada e brilho quente em volta, e solta mais brasas; o inimigo pegando fogo ganha três chamas animadas pelo corpo e um brilho laranja.
- **Brilho dos inimigos** bem mais fraco, e o corpo não é mais redesenhado por cima depois da noite (o range perdia as mãos).
- **Curado e buffado**: o hexágono saiu. Quem está com o escudo do healer mostra três "+" subindo pelo corpo e uma setinha verde ao lado da cabeça (`sprites/interface/icones-buff.png`).
- **Game over**: o range aparece com a mão e o revólver, e o elite com o machado, no "GOLPE FINAL".

## Magnum, canhão e fim de jogo (rodada 'magnum')

- **Eventos e habilidade**: quanto melhor você joga (dificuldade adaptativa positiva), mais difícil fica o evento: com o máximo, +40% de vida, +12% de velocidade e +30% de inimigos. Jogando mal, o evento não muda (ele já foi aliviado antes).
- **Elite**: o brilho dele agora é vermelho.
- **Preços do Bill**: armas e defesas custam 20% a mais (arredondado de 5 em 5). O último nível da escopeta e dos revólveres custa ainda 1,5x (escopeta 205, revólveres 325); a Uzi dupla, que já era a mais cara, fica em 720. Relíquias, itens da cauda, para-raio e cano novo não mudaram.
- **Revólveres nível 6 (MAGNUM)**: as 2 últimas balas de cada pente são de magnum. A mira fica vermelha quando a próxima bala é magnum (`sprites/interface/mira-vermelha-completa.gif` e `mira-vermelha-simples.gif`). O tiro faz 1,5x de dano, atravessa mais um inimigo, sai maior com rastro vermelho e tem som próprio (estrondo grave com eco), tranco forte na tela, coice no braço e empurrão no jogador.
- **Escopeta nível 6 (CANHÃO)**: coice no jogador e tranco da câmera em dobro, o chumbo empurra os inimigos 2,4x mais, e cada chumbo que passa num tronco tem 8% de chance de derrubar a árvore (cerca de metade dos tiros mirados no tronco) e 50% de arrancar o tufo de mato.
- **Depois da wave 50**: todos os inimigos (menos o Açu) ganham +5% de vida e +1,2% de velocidade por wave, sem limite.

## Ouro, combustível e acabamento (rodada 'gold')

- **Combustível do lança-chamas**: galão próprio (`sprites/itens/caixa-combustivel.png`). Cai dos jacarés como as outras caixas (só se você tem o lança-chamas; 120/60/30 de combustível conforme o tamanho), e o fim da wave deixa um galão de 150 ao lado da casa.
- **Revólveres dourados** no nível máximo (`sprites/jogador/revolver-dourado.png` e `revolver-dourado-recarga.gif`): na mão, na recarga, no HUD e na loja.
- **Teto dos revólveres**: no máximo 80 de dano por bala (magnum 120) e 10 tiros por segundo, com qualquer combinação de cartas.
- **Cutscene do Açu**: durante a chegada dele o jogador não anda, não atira e não golpeia.
- **Loja**: aviso de item bloqueado em vermelho. O próximo upgrade, quando é o último de uma arma, aparece com "★ UPGRADE FINAL ★" e texto dourado, e o último quadradinho de nível das armas (escopeta, Uzi, revólveres) é dourado (contorno dourado enquanto não foi comprado).
- **Árvores**: tiro que passa no tronco só faz a árvore balançar e soltar lasquinhas (as balas atravessam). Só o chumbo da escopeta no máximo "acerta" de verdade: a árvore fica branca por um instante, toca um "toc" de madeira e pode cair.
- **Escopeta no máximo**: o tiro toca também o estrondo do magnum.

## Range armado (rodada 'range')

- **Alcance da Uzi**: a bala some depois de 850 px (antes atravessava o mapa).
- **Range mais forte (leve)**: bala do revólver 5 para 6 de dano na casa; intervalo entre tiros de 1,8-2,8 s para 1,6-2,5 s.
- **Armas novas do range** (sprites em `sprites/inimigos/range/range-uzi.png` e `range-lanca-chamas.png`, com as mãos):
  - **Uzi** (a partir da wave 12): rajada de 5 balas menores e menos precisas, 2 de dano cada.
  - **Duas Uzis** (a partir da wave 18): rajada de 8, alternando as mãos.
  - **Lança-chamas** (a partir da wave 20): ronda mais perto da casa (55% do círculo) e espirra fogo vermelho forte por 1,4 s. O fogo tira 1 de vida da casa a cada 0,12 s em que encosta e põe fogo nela onde encostou (os mesmos focos do dia quente: 2 de dano/s por 4 s, até 5 focos, e a chuva apaga), queima cercas e o Antony, e põe fogo nas árvores por onde passa (chamas e fumaça por 4 s; a árvore não cai).
- **Chance de cada arma** (por range que nasce): wave 1-11: revólver 89%, dois revólveres 6%, escopeta 5%. Wave 12-17: revólver 81%, Uzi 8%, dois revólveres 6%, escopeta 5%. Wave 18-19: revólver 77%, Uzi 8%, dois revólveres 6%, escopeta 5%, duas Uzis 4%. Wave 20+: revólver 73%, Uzi 8%, dois revólveres 6%, escopeta 5%, duas Uzis 4%, lança-chamas 4%. O evento de ventania continua com a regra dele (45% escopeta, o resto quase tudo com dois revólveres).
- **Painel de testes**: botões "+1 range uzi", "+1 range 2 uzis" e "+1 range lança-chamas".

## Game over, cauda e filhote (rodada 'go')

- **Configuração do HUD**: as opções agora são "Grande", "Médio" e "Pequeno".
- **Game over** (no roguelike e no campo de treino): depois da casa desabar, "A CASA CAIU" entra bem grande em vermelho e, um por vez (com som), aparecem abates, waves, tempo, o que te destruiu (retrato com arma), todas as cartas (com o nível) e as relíquias. Só no fim aparecem os botões **RESETAR** e **MENU PRINCIPAL** (clicáveis; R e ESC continuam funcionando). Clicar antes do fim pula a sequência. O fundo fica quase opaco e esconde o HUD.
- **Cauda do Açu**: é arremessada para um ponto aleatório da clareira (entre 190 e 440 px do centro da casa). Ao pegar não aparece mais texto grande nem o nome do item: só um aviso pequeno "cauda coletada", com o desenho da cauda, embaixo à esquerda, por 3 s.
- **Filhote de Açu** com sprites próprios (`sprites/filhote/`: corpo, pernas, dormindo e alerta), no mesmo tamanho de antes. Depois de 5 s sem range para caçar ele deita e dorme (respirando, soltando "z"); quando aparece um range, acorda com o "!" por 0,9 s e sai correndo atrás dele.
- **Filhote no treino**: aparece também no campo de treino (botão "filhote" do painel de testes) e caça os ranges de lá.
- **Música no game over**: quando a casa cai, a música da partida some num fade; quando aparece "A CASA CAIU" toca a música de game over (`musica/game-over.mp3`, 16 s, uma vez só). Ao voltar para o menu, o tema principal toca do início.

## Loadout, filhote e fim de jogo (rodada 'load')

- **Loadout antes da abertura**: a partida começa com o "MONTE SEU LOADOUT" (o jacaré ainda dentro de casa); só depois de começar vem a cutscene dele saindo pela porta. Nada vem selecionado, e o botão COMEÇAR (e o ENTER) só funciona com arma, corpo a corpo e bônus escolhidos; até lá aparece "escolha: ..." com o que falta.
- **Filhote**: não atravessa mais a casa (é empurrado para fora e, quando a casa está no caminho, contorna pela lateral mais perto). À toa, passeia devagar (35% da velocidade) por uns cantinhos perto de casa e, depois de 8 s sem range, volta para o lugar dele e dorme.
- **Casa apanhando**: solta lascas e poeira enquanto leva dano; desabando, cospe entulho e fumaça sem parar até o placar.
- **"A CASA CAIU"**: entra com uma pancada grave e pesada e um tranco na tela.
- **Ajustes da abertura**: o fundo do loadout ficou quase opaco (só o loadout em destaque) e ele abre sem o "tchan" dramático, que agora toca junto com o "DEFENDA SUA CASA". Durante o loadout fica em silêncio; a música do jogo começa do início junto com a abertura, e recomeçar a partida (ESC → recomeçar ou R) também volta a faixa do início. Dentro de casa o jacaré e a arma não aparecem; saindo, só pelo vão da porta.
- **Música de game over** com volume maior (ganho 2,6x sobre o volume da música).

## Açu albino, cerca e testes (rodada 'albino')

- **Açu albino**: o segundo Açu (wave 21) e os seguintes são albinos (sprites novos em `sprites/boss/anim/albino-*`, retrato e cauda próprios). Comparado ao primeiro: 2x vida, 2x dano, 35% mais rápido e o rugido chama 9 rushers (em vez de 5). Furioso, pisca em vermelho.
- **Caudas**: até 2 por partida (uma por Açu), cada uma libera um item diferente da cauda (sorteados no começo). Sem arrancar nenhuma, nenhum item. Cada Açu derrotado mostra mais um item na loja, bloqueado até pegar a cauda.
- **Inimigo básico**: anda de costas (subindo) e de frente (descendo), tem quadro de hit e animação de morte; o corpo fica no chão uns segundos e some. Com chapéu, capacete, colete ou dinamite ele continua de lado.
- **Gelo e fogo**: o inimigo não fica congelado/lento e queimando ao mesmo tempo; vale o efeito que pegou por último.
- **Cerca menos META**: menos vida (50 → 200 por nível, era 60 → 300), mais cara (70/140/230/340/470) e conserto mais caro. Só 4 cercas no meio de cada lado (as diagonais e os cantos ficam abertos). Cada nível do cercado dá +3% de chance de rusher com dinamite (até 17%). No máximo, o botão e a lista mostram CONSERTAR.
- **Recarga**: não dá para atirar no meio da recarga (clique seco). O golpe ainda cancela.
- **Loja**: item bloqueado fica com o ícone apagado, um "?" grande, a faixa BLOQUEADO e o requisito em vermelho ("? PRECISA: ...").
- **Nuvens**: poucas sombras de nuvens passam pelo mapa com o vento (mais fechadas na chuva, quase somem à noite).
- **Muitos dentes**: no máximo 60 no chão (os mais antigos voam sozinhos até você), um "+N" só quando vários são pegos juntos, som e anel sem estourar e sem brilho quando há muitos.

## Ajustes de UI e balanceamento (rodada 'r2')

- **Boca de Ouro**: +37% de dentes (nerf de 25%; era +50%). **Arrancador**: +5% por carta (era +6%). **Olhar Voraz**: +7% de crítico (era +10%).
- **Escopeta**: o crítico é sorteado uma vez por disparo (todos os chumbos juntos), não por chumbo.
- **Lança-chamas**: +55% de dano, gasta 40% mais combustível e a reserva é 300 (arma especial). O range de lança-chamas ronda mais longe (fica atrás da cerca) e o jato dele alcança mais.
- **Relógio de Bolso** não para o Açu.
- **Loja**: no horda só aparece a arma escolhida no loadout (para melhorar); armas novas não são vendidas. Novo item **AMOLAR** (aba armas, 5 níveis): +20% de dano e +5% de alcance no corpo a corpo por nível. Seta de "tem mais embaixo" vermelha. Ícone novo das placas de metal.
- **Casa**: não se cura mais de graça quando o Bill chega (só pagando CURAR CASA). Depois do Açu albino a casa não é curada e as cercas não são reconstruídas (só no primeiro Açu).
- **Primo Antony caiu**: aviso no canto superior esquerdo por 4 s.
- **UI**: a tela de SUPER UPGRADE não mistura carta comum (se sobram menos de 3 supers, aparecem menos); o Açu albino aparece albino na apresentação e no game over; o fogo do "o que te destruiu" é pixel art; o inventário diminui os ícones para caber tudo e as relíquias em pixel art aparecem; o corpo do inimigo básico fica mais escuro e termina deitado inteiro.
- **Cenário**: sprites novos das 3 árvores do pântano; neblina removida e menos nuvens.
- **Firefox**: o primo Antony (e o título do menu) usavam `ctx.filter` a cada quadro, que é bem lento no Firefox; agora a cor é calculada uma vez e guardada.

## Armas mais pesadas (rodada 'r3')

- **Cadência bem menor**: escopeta 0,42 → 0,65 s; uzi 0,09 → 0,15 s no nível 1 (duas uzis 0,05); revólver 0,22 → 0,38 s no nível 1.
- **Jacaré básico com 60 de vida** (era 30): 3 tiros de revólver (22 de dano no nível 1) ou 4 de uzi (16 no nível 1).
- **Escopeta**: 8 de dano por chumbo (era 10).
- **Revólver**: alcance de ~560 px (não cruza mais o mapa; magnum um pouco mais) e atravessa 2 inimigos (era 3).
- **Uzi**: estilhaço pequeno no acerto (35% do dano em quem está colado no alvo) e sprite novo da bala (`sprites/itens/bala-uzi.png`).

- **Escopeta bombada**: depois de cada tiro ela é bombeada (`sprites/jogador/escopeta-bombada.gif`, com som de telha) antes do próximo tiro ficar disponível; a escopeta serrada não bombeia.

## Biomas: o pântano muda a cada 20 waves (rodada 'biome')

A luta com o Açu (waves 21, 41, 61, 81) é a última do bioma antigo. Quando ela termina (depois das cartas, ou ao entrar em casa na visita do Bill), o jacaré vai sozinho para casa; com a tela preta aparece o que aconteceu lá fora ("enquanto você dormia... uma terrível tempestade inundou a região", "a seca chegou e o pântano inteiro pegou fogo", "das cinzas, algo estranho fez a mata renascer", "uma névoa amaldiçoada cobriu o pântano"), o mapa é remontado e, ao sair, aparece "O PÂNTANO MUDOU" com o nome do bioma. As faixas ficam 1-21, 22-41, 42-61, 62-81 e 82+. Partida nova volta ao primeiro.

| Waves | Bioma | Como fica |
|---|---|---|
| 1-20 | Pântano | grama e árvores normais, sem lagoas |
| 21-40 | Cheia | 24 lagoas grandes que se juntam (mais água que grama) com água própria (`sprites/cenario/agua-cheia-*`: mais clara na margem, bem escura no fundo; a água não anima, só os reflexos claros deslizam de leve por cima), árvores saindo de dentro da água (o pé do tronco some na água; a marola contorna o tronco: metade atrás, metade na frente) e várias delas perto da margem com juncos em volta, sem pedras, muito mais lama e barro, terra da clareira molhada com manchas de barro, muitas vitórias-régias, menos mato, 2,5x vagalumes, chove 2,6x mais |
| 41-60 | Queimada | sem água, chão seco e marrom, árvores carbonizadas e 55% mortas (só o tronco), pedras queimadas próprias (`pedra-queimada-*`), brasas e cinzas no ar, de vez em quando uma árvore volta a pegar fogo, nunca chove |
| 61-80 | Pântano místico | paleta azulada/lilás, 3x mais vagalumes (azuis) |
| 81-100 | Pântano assombrado | cinza-esverdeado e escuro, névoa, 4 lápides (recoloridas) e 4 galões radioativos próprios (um pouco menores) (`lapide-*`, `galao-radioativo-*`; os galões brilham à noite), árvores mortas |

Depois da wave 100 continua no assombrado. Fora os sprites próprios, a cor do cenário é aplicada por código sobre os sprites atuais (em cache). Os inimigos ficam com os sprites normais em todos os biomas (por enquanto).

**Painel dev**: seção "CENÁRIO" com um botão para cada bioma (troca na hora e a próxima wave continua nele).

## Ajuste das armas (rodada 'r4')

- Escopeta: 0,50 s entre tiros e 10 de dano por chumbo. Uzi: 0,12 s no nível 1 (duas uzis 0,045 s) e 10 de dano (+2 por nível). Revólver: 0,31 s no nível 1 e 23 de dano (+4 por nível), atravessa 2, alcance de ~780 px (era 560).
- Jacaré básico com 50 de vida.
- Ícone das placas de metal na loja no tamanho certo.

## Ajustes (rodada 'r5')

- Revólver: 25 de dano no nível 1. Uzi: 0,10 s entre tiros no nível 1 (duas uzis 0,04 s).
- Golpes na cauda do Açu para arrancar: katana 6, faca 5, machado 4.

## Ranking online (Supabase)

- **1 score por jogador.** No fim da primeira partida do JOGAR (depois da sequência do game over) aparece "ENTRE NO RANKING" pedindo um apelido (3 a 16 letras, números, espaço, `_ . -`; não pode repetir). Dá para pular ("AGORA NÃO") e registrar numa próxima partida.
- Depois de registrado, cada game over envia a partida sozinho; o servidor só troca o score se for melhor (wave, depois abates, depois menor tempo) e mostra a posição ("NOVO RECORDE!" ou a marca que continua).
- Menu: botão **RANKING** com o top 50 e a sua posição (destacada, ou embaixo se estiver fora do top).
- Identidade: um token aleatório fica no `localStorage` do navegador (`gs_token`) e o apelido em `gs_nick`; o banco guarda só o hash do token. Trocar de navegador = jogador novo.
- `isRegistered()` diz se o jogador já tem apelido (para desbloqueios futuros).
- Banco: rode `supabase/schema.sql` no SQL Editor do projeto. A tabela `players` fica trancada (RLS sem políticas); o jogo só usa as funções `submit_score`, `get_leaderboard` e `get_me`, que validam o apelido, números impossíveis (wave 1-500, abates até 400 por wave, no mínimo 5 s por wave) e um envio a cada 15 s.
- A URL e a chave publishable do Supabase ficam no `index.html` (são públicas por natureza). Nunca colocar a service_role/secret key no jogo.

## Armas novas na loja (rodada 'armas')
- Ícones das armas **sem as mãos** na loja e no HUD (`sprites/armas/icone-*.png`); na mão do jogador as armas continuam com as mãos.
- 7 armas novas aparecem **bloqueadas** na aba ARMAS e liberam de 10 em 10 waves. Cada uma tem 5 níveis (caros e fortes), munição própria (enche no reabastecimento) e 3 cartas exclusivas.

| Wave | Arma | Jeito | Cartas exclusivas |
|---|---|---|---|
| 10 | Rifle | dano alto e preciso, atravessa 5, lento, pente de 5 | Calibre Pesado, Carregador Extra, Bala de Aço |
| 20 | Besta | 1 flecha por vez, atravessa todos, dano médio | Flecha Tripla, Flecha Incendiária, Corda Tensa |
| 30 | Tommy Gun | rápida, dano fraco, espalha médio, atravessa 2 | Tambor de 100, Calibre .45, Mão Firme |
| 40 | Magnum | dano massivo, lentíssima, 4 balas, perfura todos, coice gigante | Bala Explosiva, Cilindro Extra, Cão Leve |
| 50 | Lança-granadas | lenta, 4 granadas, explode uma área, coice forte | Pólvora Extra, Bomba Cacho, Tambor Giratório |
| 60 | Arma alien | feixe reto que acerta tudo na linha, lenta, dano médio | Sobrecarga, Feixe Largo, Raio Duplo |
| 70 | Minigun | dano médio, rapidíssima (gira até a velocidade máxima), coice crescente | Rolamento Novo, Cinta Longa, Cano Reforçado |

- O lança-chamas continua igual (cauda do Açu).
- Teclas 1–9 agora escolhem pela ordem das armas que você tem.

## Painel dev em abas e balanço das armas novas (rodada 'dev')
- Painel dev (0806) agora em abas: JOGO (wave, Bill, trapaças), CARTAS, INIMIGOS (inclui o chefão), ARMAS (armas, corpo a corpo, cauda), DEFESA, MUNDO (cenário e eventos). A wave vai até 120.
- Explosões (granada, dinamite etc.) agora acertam o Jacaré Açu: a distância conta até a borda do corpo dele, não até o centro.
- Armas novas mais fortes (elas chegam tarde, quando os jacarés já têm mais vida), nível 1:

| Arma | Dano | Intervalo |
|---|---|---|
| Rifle | 110 | 0,65 s |
| Besta | 80 | recarga 0,6 s |
| Tommy Gun | 13 | 0,075 s |
| Magnum | 320 | 1,1 s |
| Lança-granadas | 120 (área 120) | 0,85 s |
| Arma alien | 80 | 0,6 s |
| Minigun | 14 | até 0,045 s |

## Rangeds, armadura e painel dev (rodada "range")

- Os jacarés ranged não usam mais uzi, duas uzis nem lança-chamas: só revólver, dois revólveres ou escopeta.
- A chance de escopeta subiu de 5% para 16%.
- Os jacarés não nascem mais de capacete nem de colete (o Antony continua com o equipamento dele).
- No painel dev, aba INIMIGOS, cada botão de invocar mostra a miniatura do inimigo com a arma.

## Sprites novos dos inimigos: dano e morte (rodada "sheets")

- Rusher, range e healer ganharam as cores novas das sheets (o rusher agora é laranja); pernas, piscada e braços do healer foram recoloridos junto.
- Rusher, range, healer e tank têm quadro de dano (2 quadros, ao levar tiro ou explosão) e sprite de morte; o elite ganhou o sprite de morte.
- Arquivos: `sprites/inimigos/<tipo>/<tipo>-hit-1.png`, `<tipo>-hit-2.png`, `<tipo>-morte.png` e `elite/elite-morte.png`.
- Quem morre queimado (fogo, lança-chamas) ou explodido deixa o corpo bem mais escuro, carbonizado. Vale para o básico também.

## Inimigos da CHEIA (rodada "cheia")

A partir da CHEIA (o primeiro cenário depois do pântano), os inimigos de sempre param de aparecer e cada um dá lugar a um novo:

| Antes | Agora | O que faz |
|---|---|---|
| básico | **Croc** | básico mais forte (85 de vida, mordida 8) |
| tank | **Armoured** | 300 de vida, capacete (120) e colete (160) que levam o tiro antes, com metade do dano; golpe corpo a corpo vai direto nele |
| range | **Shielded** | tronco de 1000 de vida na frente: segura todo o dano e nenhuma bala atravessa; acerte por trás, com fogo ou veneno |
| healer | **Bomber** | corre com dinamite e explode casa, cerca e Antony; morto antes, explode nos jacarés |
| rusher | **Dasher** | muito rápido, mordiscadas a cada 0,35 s, pula para o lado e desvia de ~45% dos tiros |
| elite | **Crusher** | raro como o elite, 520 de vida, esmaga a casa (55 de dano), não recua e não tem quadro de dano; solta presente |

- Sprites em `sprites/inimigos/cheia/`.
- O corpo caído agora fica sempre com a cabeça para longe da casa.
- No painel dev (aba INIMIGOS) dá para invocar os 6 novos em qualquer cenário.

### Ajustes da CHEIA (rodada "cheia 2")

- O cenário novo recomeça as estreias: as primeiras waves só têm crocs. Nas waves 5, 10, 15 e 19 do cenário (26, 31, 36 e 40) estreia um inimigo novo, com apresentação, em ordem sorteada. O Crusher entra como o elite, a partir da 10ª wave do cenário, também com apresentação. Os inimigos antigos ficam só no pântano, e eventos de inimigos antigos não acontecem mais lá.
- Croc: 110 de vida e velocidade 95.
- Dasher: velocidade 270. Quando o jogador atira, os dashers por perto dão um dash para o lado (60%, com recarga). Andam em zigue-zague, dão uma mordida e fogem antes de voltar.
- Tronco do Shielded: cada tiro absorvido mostra "0". Só dá para acertar o Shielded por trás.
- Sprites: o tronco e o braço do Crusher ficam na frente das pernas, e as pernas do Bomber ficaram embaixo do corpo.
- (cheia 3) O Crusher e o Shielded com tronco tinham pernas já desenhadas no corpo e ganhavam outro par por cima. Essas pernas saíram do corpo, e as de todos os inimigos da CHEIA foram reposicionadas embaixo da barriga.
- (cheia 3) O esmagamento do Crusher termina com um par de braços só. O Dasher esquiva agachado de lado. O Shielded ficou maior (escala 5).

## A Cuca: chefão da CHEIA (rodada "cuca")

- Nas waves de chefão da CHEIA em diante (31, 41...), quem vem é a Cuca no lugar do Açu. Sprites em `sprites/boss/cuca/`.
- Ela fica parada com o caldeirão de um lado da casa e faz um ciclo:
  1. **Mexe o caldeirão e ri.** O caldeirão fica verde ou roxo, e a cor decide o próximo ataque.
  2. **Magia.** No verde, solta 3 leques de 5 bolas no jogador e, no fim, uma bola grande na casa. No roxo, solta um anel de 12 bolinhas e 2 bolas grandes que perseguem o jogador.
  3. Depois de 3 magias, **cai tonta sobre o caldeirão** por 5,5 s. É a única hora em que leva dano, e leva 50% a mais.
  4. Acorda, some numa fumaça e aparece do outro lado da casa.
- Fora do tonto ela é imune a tudo, inclusive explosões, fogo e veneno. O tiro bate num escudo mágico, mostra "0" e não atravessa.
- Com menos de metade da vida, fica **furiosa**: mexe mais rápido, cai tonta depois de 2 magias e solta mais bolas.
- Tem 4200 de vida, +50% a cada volta.
- As bolas empurram e atordoam o jogador e tiram vida da casa, da cerca e do Antony.
- Painel dev, aba JOGO: botão "bossfight (Cuca)".
- As estreias da CHEIA mudaram de 5, 10, 15, 19 para 5, 11, 15, 19, para não cair na wave da Cuca.

### Ajustes da Cuca (rodada "cuca 2")

- Só vem de noite: as waves de chefão da CHEIA em diante (31, 41...) agora são noturnas.
- Fica longe da casa e se move pulando com o caldeirão até outro ponto. Cada pulo derruba as árvores e os tufos embaixo dela.
- O caldeirão, a varinha e as bolas brilham forte em verde ou roxo, principalmente à noite.
- Menos bolas por magia:
  - Verde: 2 leques de 3 bolas no jogador e uma grande na casa.
  - Roxo: anel de 8 bolas e uma grande que persegue o jogador.
- As bolas só empurram o jogador: não atordoam e não tiram vida, nem no treino.
- Para interromper a magia: depois de começar a magia ela mostra um "!" e "GOLPEIE!". Um golpe corpo a corpo nesse momento a deixa tonta por 5 s, e é aí que ela leva dano (50% a mais).
- 2ª fase (menos de metade da vida): só magias roxas, sem escudo (tiro também machuca) e bem mais rápida para mexer, lançar e pular.

### Cuca: wave 21, música e ataques novos (rodada "cuca 3")

- A Cuca reveza com o Açu nas waves de chefão. Ela vem nas waves 21, 41, 61..., sempre de noite; o Açu fica com 11, 31, 51...
- Música própria na luta: `musica/cuca.mp3`.
- **Pulos:** cada pouso sacode bastante a tela e atordoa o jogador que estiver a até ~210 px.
- **Verde:** é o mesmo ataque de antes (2 leques de 3 bolas no jogador e uma grande na casa), mas agora ela lança bem de longe da casa. A bola atordoa o jogador por 1,5 s.
- **Roxo, fogos perseguidores:** ela lança 3 fogos, um de cada vez:
  - um pequeno e rapidíssimo;
  - um médio;
  - um grande e lento.

  Eles não acertam a casa enquanto perseguem o jogador. Se um pegar o jogador, ele fica tonto por 2,4 s, a Cuca ri e os fogos que sobraram passam a mirar a casa.
- **Caldeirão:** durante a magia, os tiros no caldeirão contam, e uma barra embaixo dele mostra a vida. Com 800 de dano, a magia é cancelada (somem as bolas e os fogos dela) e a Cuca fica tonta por 2,2 s.
- **Indicador de golpe:** quando dá para interromper a magia, aparece em cima dela o ícone da arma corpo a corpo com "GOLPE!" piscando.

### Cuca: ajustes (rodada "cuca 4")

- O velho Bill agora também joga a caixa de munição durante a luta da Cuca quando a munição acaba.
- Brilho das magias, do caldeirão e da varinha bem mais fraco.
- Ícone próprio na barra do chefão (`sprites/boss/cuca/icone.png`) e sprite próprio na apresentação e na tela de game over (`sprites/boss/cuca/apresentacao.png`).
- A Cuca é desenhada por cima da grama.
- O atordoamento funciona como o da cauda do Açu: o jogador é empurrado e fica parado, com as estrelinhas na cabeça e "ATORDOADO!". Duração:
  - pouso perto: 1,2 s;
  - bola verde: 1,5 s;
  - fogo roxo: 2,4 s.
- A Cuca tonta mostra as mesmas estrelinhas.
- O caldeirão agora tem 400 de vida durante a magia.

### Cuca: sons, sequência e desempenho (rodada "cuca 5")

- **Desempenho no pulo:** cada pouso derruba no máximo 1 árvore e 3 tufos, com menos poeira e uma onda de choque menor. O tremor da tela continua forte.
- **Fogos roxos:** mais lentos (pequeno 400, médio 260, grande 160) e com mais dano na casa (12, 20 e 32).
- **Brilho:** cores mais saturadas (verde e roxo) e menos clarão branco.
- **Sons novos:**
  - magia: subida mágica com brilhinho, mais grave na roxa;
  - Cuca tonta: um "boing" descendo com sininhos;
  - pouso do pulo: baque grave com o caldeirão batendo.
- **Sequência:**
  1. Fim da wave 20: o Bill aparece.
  2. Ao entrar em casa, toca uma risada maligna e aparece "uma risada maligna ecoa no pântano...".
  3. O jogador sai ainda de noite e começa a luta com a Cuca.
  4. Depois da luta e das cartas, o jogador volta para casa e o cenário troca.
  5. No texto da inundação tocam chuva forte e dois trovões.

## Chefões como interlúdio (rodada "interlúdio")

- O chefão não conta como wave. O jogador vê: waves 1–10, Açu, 11–20, Cuca (troca de cenário), 21–30, Açu, 31–40, Cuca...
- Por dentro, o chefão ocupa um número a cada 11 (`BOSS.every = 11`). `dispWave(n)` é o número mostrado no HUD, nos banners, no game over, no ranking e no desbloqueio das armas.
- Estreias de inimigos, noite e visitas do Bill seguem o número mostrado (5, 10, 15, 20).
- Durante o chefão o HUD mostra "CHEFÃO".
- Depois da Cuca:
  - o título é "A CUCA FOI DERROTADA";
  - depois da carta, o jogador vai direto para casa, ainda de noite e sem o Bill;
  - o cenário troca e começa a wave 21.
- Música da Cuca 50% mais alta.
- A apresentação dela dura 2,4 s e o sprite ficou menor.

### Cerca, tronco e croc (rodada "cerca")

- **Cerca nível 2+:** fecha também as 4 diagonais da clareira com 3 cercas em cada uma (16 → 28 cercas). Ao subir para o nível 2, as novas já aparecem.
- **Tronco do Shielded:** não toma mais dano. Pela frente segura tudo (tiro, golpe e explosão) e mostra "0". Para matar o Shielded, só acertando por trás ou com fogo e veneno.
- **Croc:** velocidade de 95 para 86.

### Música, cerca 3, armas e ranking no menu (rodada "menu")

- **Música:**
  - menu: a música da história;
  - tela da história: sem música;
  - campo de treinamento: a Gator Story (a `gator-shooter-theme.mp3` saiu do projeto).
- **Cerca nível 3+:** fecha a clareira inteira, cercando toda a borda (16 → 28 → 44 cercas).
- **Armas novas:** o dano é multiplicado pelo crescimento de vida dos jacarés na wave em que a arma desbloqueia:

  | Arma | Wave | Multiplicador |
  |---|---|---|
  | Rifle | 10 | 1,16 |
  | Besta | 20 | 1,38 |
  | Tommy | 30 | 1,60 |
  | Magnum | 40 | 1,82 |
  | Granada | 50 | 2,45 |
  | Alien | 60 | 3,95 |
  | Minigun | 70 | 5,70 |

- **Ranking:** saiu do menu como botão. Agora é uma tabela com o top 10 no canto superior direito do menu, atualizada a cada minuto; o seu apelido aparece em verde. A janela de ranking no fim da partida continua igual.

### Menu "Beware Gators!" e braços da Cuca (rodada "menu 2")

- **Nome:** o logo do menu agora é "Beware Gators!" (`sprites/interface/logo-beware-gators.png`), e a aba do navegador usa o mesmo nome.
- **Fundo do menu:** a casa aparece com uma defesa sorteada: cerca nível 1 a 3, torreta ou minas.
- **Cenário do menu:** é sorteado a cada vez:

  | Cenário | Chance |
  |---|---|
  | Pântano | 60% |
  | Cheia | 20% |
  | Queimada | 2% |
  | Pântano místico | 15% |
  | Pântano assombrado | 3% |

- **Cuca:** na magia, a mão segura a varinha na altura do peito (antes o braço passava na frente da boca). O ícone ao lado da vida ficou cerca de 30% menor.

### Balanceamento de armas e healer (rodada "balanço")
- **Cadência base +15%** em todas as armas (`BASE_ATK` multiplica `atkMul`).
- **Healer mais fraco:** raio de cura de 400 → 290 px, cura de 18 + 6% → 12 + 4% da vida máx., e a cura ao morrer caiu de 30% → 20%.
- **Rifle:**
  - recarga de 1,6 s → 1,05 s;
  - som próprio (`sfx.rifle`), um estalo alto com estrondo grave e eco;
  - empurra os inimigos 6× mais por acerto (`knock`);
  - coice maior na tela e no jogador.
- **Uzi:** caixas de 9 mm caem cerca de 70% mais e trazem 25% mais balas (`mult` 4 → 5).
- **Tommy gun:** dano de 13–25 → 19–35 por nível. No nível 1 já dá cerca de 30 por bala (com o bônus da wave), contra 10–18 da uzi.

### Munição nova, loja e armas compradas (rodada "munição")
- **Sprites novos de munição** (`sprites/itens/municao-nova-*.png`):
  - escopeta (verde), revólver (vermelho), uzi (azul);
  - rifle (prata), besta (flechas), tommy (rosa), magnum (preto), lança-granadas (granada).
  - São desenhados um pouco maiores, porque são caixas de 14x8.
  - O galão do lança-chamas continua o mesmo.
- **Arma alien e minigun:** munição infinita (`INF_GUNS`); o HUD mostra ∞.
- **Armas compradas** (rifle, besta, tommy, magnum, granadas):
  - agora têm caixa própria (`ammo_<id>`) que cai dos inimigos;
  - pesam 1,8× no sorteio, e ter uma dá +40% de chance de drop.
- **Golpe corpo a corpo** não cancela mais a recarga.
- **Loja:** arma nova bloqueada mostra só "? BLOQUEADO: chega na wave X", sem frase nem descrição.
- **Buff das armas novas:**
  - `gunWaveK` passa a ser 1,3 × (1 + 3,5% por wave), antes 2% por wave;
  - a vida dos jacarés cresce 2% por wave, então a arma chega mais forte que a wave dela;
  - resultado: rifle cerca de 1,66×, tommy cerca de 2,67×, minigun cerca de 10,7×.

### Ícones das cartas das armas novas (rodada "ícones")
- `sprites/interface/upgrades-armas-novas.png` (grade 3×7, células de 32 px) entrou como terceira folha de ícones (`UPG_SHEET3` / `UPG_ICON_ORDER3`).
- Cada linha é uma arma, na ordem rifle, besta, tommy, magnum, granada, alien e minigun.
- As 21 cartas dessas armas agora têm ícone próprio.

### Dentes dos inimigos da CHEIA e dos chefões (rodada "dentes")
- Os 6 inimigos da CHEIA não estavam na tabela `TEETH.drop`, então não soltavam dente nenhum.
  - Agora cada um usa a chance e a quantidade do inimigo antigo que substitui: croc = básico, armoured = tank, shielded = range, dasher = rusher, bomber = healer, crusher = elite.
- Os chefões também não soltavam dentes. Agora sempre soltam uma chuva deles: Açu 25–30 e Cuca 30–36. Cada dente pode valer 1, 5, 10 ou 25.
- **Ajuste:**
  - os inimigos da CHEIA agora soltam mais dentes que os antigos: croc [0,6; 1–2], armoured [1; 3–4], shielded [1; 2–3], dasher [0,45; 1–2], bomber [1; 2–3], crusher [1; 7–9];
  - os chefões soltam um número fixo: Açu 30 e Cuca 60;
  - a Cuca ficou mais forte: vida de 4200 → 5600, bolas de 3/4/12 → 4/6/17 de dano, fogos na casa de 12/20/32 → 16/26/42.

### Repaginação dos upgrades (rodada "cartas")
- **Removidas:** Mestre dos Chapéus, Coice Brutal, Sangue Frio e Mão Pesada. Elas entraram em `RETIRED_UPGRADES` e ficam sempre em 0.
- **Buffs:**
  - Cano Serrado: +3 projéteis (antes +4) e +15% de dano;
  - Sangria: veneno de 5%/s;
  - Farpas na Porta: 10 de dano.
- **Nerfs:**
  - Pacto do Pântano: a casa perde 50% da vida máxima;
  - Terremoto: a onda dá 25% do dano e o golpe do machado recarrega 15% mais devagar;
  - Corte Duplo: o segundo corte dá 25%.
- **Tiro Quente → Chumbo Quente:** "20% de chance de seus tiros incendiarem inimigos".
- **Pré-requisitos:**
  - Brasa Viva só aparece com Chumbo Quente;
  - Frio de Rachar só aparece com Disparo Congelante;
  - Pavio Curto só aparece com alguma carta, relíquia ou bônus de explosão.
- **Épicas:** as cartas exclusivas de arma ou de corpo a corpo e as cartas de regra viraram épicas (roxas). Agora só aparecem nas telas épicas, com o rótulo "ÉPICO · ARMA" ou "ÉPICO · REGRA".
- **Peso pelo dano:** com várias armas, a carta de uma arma pesa mais conforme o dano que ela causou na wave (`run.gunDmg`, zerado a cada tela de cartas).
- **Troca por carta:**
  - cada carta tem seu botão TROCAR, e R troca a carta embaixo do mouse;
  - o preço dobra, triplica... na mesma tela e volta ao base na próxima escolha;
  - a base é 5 e sobe 5 a cada 20 waves.
- **Status:** a janela de atributos mostra o crítico dos revólveres (`revCrit`), no lugar do "Empurrão faca".
- **Dica do inventário (TAB):** não aparece mais no começo do jogo.
- **Correção:** as cartas exclusivas das armas novas (rifle etc.) agora mostram o nome da arma no rótulo.
- **Botão de troca:** só tem uma seta circular (gira quando o mouse passa), o preço e o dente. O texto "TROCAR" saiu.
- **Ícone de dente novo** (`sprites/interface/icone-dente.png`): substitui o `toothImg` em todos os lugares da interface (HUD, loja, troca, cartas). Os dentes que caem no chão continuam iguais.

### Munição escassa, menu, noite e Cuca 2 (rodada "escassez")
- **Munição:**
  - drop normal 30% menor;
  - a caixa é sempre coletada, mesmo com a reserva cheia;
  - no último pente (reserva da arma em mãos vazia), 50% de chance de cair munição dessa arma;
  - sem nenhuma bala, o próximo inimigo morto sempre solta.
- **Menu:** hover nos botões com som, o botão desliza e mostra uma seta ▶.
- **Noite e chuva:** a noite ficou mais clara (escuridão 0,74 → 0,6) e a chuva mais sutil (tinta e gotas com cerca de metade da opacidade).
- **Cuca:**
  - vida 5600 → 9000;
  - caldeirão 400 → 750;
  - a magia e o pouso destroem as cercas;
  - ao mexer o caldeirão, tem 45% de chance de invocar um healer ao lado dela (no máximo 2 vivos);
  - os healers invocados ficam colados nela e a curam com valor fixo (sem escudo).
- **Cartas épicas:** chance de 15% → 25%.
- **Rushers:** não nascem mais com dinamite.

### Loja, serviços do Bill e ajustes (rodada "serviços")
- **Minas e armadilhas:** máximo de 5 níveis (armadilha ganhou o 5º, por 105).
- **Caixas de munição:** são atraídas até o jogador quando ele chega a 170 px (o Ímã aumenta o raio).
- **Dentes:**
  - +35% de chance de dente para todos os inimigos (`TEETH.dropK`);
  - Boca de Ouro caiu para +25%.
- **Escopeta:**
  - cada melhoria comprada no Bill dá +12% de dano;
  - preços de 20/40/65/95/135/185 (antes 15/25/40/60/85/115);
  - a carta Espoleta Premium dá +3 projéteis.
- **Revólveres:** as melhorias aceleram bem menos a cadência (0,31 → 0,26 s no nível 6; antes ia até 0,2).
- **Cuca:**
  - os fogos roxos somem em 4,5 s;
  - o golpe só a deixa tonta no ataque verde.
- **Serviços do Bill:**
  - lista com nome em verde e preço com dente, sem a tecla e sem subtítulo;
  - Curar Casa fica sempre em cima;
  - Consertar Cerca, Cano Novo e Ressuscitar (Antony) aparecem quando fazem sentido;
  - os três saíram da lista de itens das abas.
- O cercado nível 1 já custava 70.

### Tema azul do 1º cenário (rodada "tema azul", só no painel dev)
- Sprites em `sprites/cenario/azul/`:
  - originais: `tufos-azul.png`, `arvore-azul.gif`, `pedras-azul.png` e `tiles-azul.png`;
  - recortes: `tufo-azul-1..3`, `pedra-azul-1..3`, `arvore-azul.png` (quadro 1 do gif), `tileset-areia-azul.png` e `tiles-pantano-azul.png`.
- `tiles-pantano-azul.png` é o tileset do pântano com as gramas trocadas pelo tile azul (variações mais clara e mais escura) e as lamas pelo roxo escuro.
- O tile lilás vira a terra da clareira.
- Novo cenário `PÂNTANO AZUL` (`theme: 'azul'`), no fim de `BIOMES`.
  - Tem a mesma geração do 1º cenário, com árvores, tufos e pedras azuis, névoa azulada e vagalumes azuis.
  - `STORY_BIOMES = 5`: as waves nunca levam a ele.
  - Pelo painel dev ("tema: pântano azul") ele fica ativo sem mudar a wave e continua enquanto a wave seria do 1º cenário.

### Cuca v2, curandeiro, bugs e variações do 1º cenário (rodada "variações")
- **Cuca (folha nova `sprites/boss/cuca/cuca-folha-v2.gif`):**
  - os sprites foram recortados nas mesmas posições da folha antiga; as versões antigas estão em `sprites/boss/cuca/antigo/`;
  - novidades: braço da varinha roxa, tonta com 2 quadros e fogos que somem em 3 quadros quando acaba o tempo (`some-*`).
- **Alvo dos fogos roxos** (`alvo-1/2.png`): fica girando em cima do jogador. Se o fogo acerta o jogador, o alvo passa para a casa. Tem bipe de mira (`sfx.lockOn`).
- **Curandeiro da Cuca** (`curandeiro/`): sprite próprio para os healers invocados por ela (parado, braços para cima ao curar, apontando no raio, morto).
- **Cura da Cuca:** caiu pela metade e nunca passa de 50% da vida (o limite da 2ª fase) depois que ela fica furiosa.
- **Açu:** abre e fecha a boca antes de prender o jogador.
- **Bugs corrigidos:**
  - o crusher batia na casa de longe: a caixa de contato dele estava alta demais;
  - corpo a corpo não dá mais crítico;
  - os matos quebrando na queimada soltavam pedaços verdes (agora usam a cor do cenário);
  - o relógio deixava a música muda na tela de cartas: só abaixa a música durante a wave e acaba quando a wave termina.
- **Katana:** a animação do golpe acelera junto com a recarga, então as cartas de recarga agora valem de verdade.
- **Loja do Bill:**
  - 10% menor;
  - serviços com ícone;
  - passando o mouse, o Bill explica o que o serviço faz.
- **1º cenário sorteado a cada partida** (`swampVar`):
  - paleta: padrão, alaranjada, azulada ou esverdeada (sutil);
  - disposição: pântano, clareira (poucas árvores, longe da casa), mata densa (anel de árvores em volta da clareira) ou poças (1 a 3 pequenas);
  - o painel dev tem um botão para sortear.

### Resistência a dano, Cuca e QTE (rodada "resistência")
- **Inimigos comuns** resistem a dano conforme a wave que o jogador vê (`enemyRes`):
  - ~~25: 10%, 50: 35%, 75: 60%~~ (trocado na rodada "resistencia 2", abaixo).
  - Vale para tiro, golpe, explosão, fogo e veneno.
- **Cuca:** se perder mais de 22% da vida em 8 s, ganha 15% de resistência até o fim da luta (aviso "A CUCA SE PROTEGE!").
- **Olhar Voraz** (crítico): perdeu a tag Lâmina.
- **Clareira (1º cenário):** as árvores ficam mais longe da casa.
- **QTE "SE SOLTE!":** desenhado depois da barra do chefão e sempre abaixo dela (antes o ícone do chefão cobria).

### Novo chefão: Crocodilo do Nilo (rodada "nilo")
- Sprites em `sprites/boss/nilo/` (folha original `folha.gif` e `icone.png`).
  - Recortes de 4 quadros: `andar`, `morder`, `agarrar`, `investida`, `giro`, `tonto`, `deitado` (morte), `preso` (jogador na boca) e `boca` (close do QTE).
- **Quando aparece:** é o chefão da CHEIA. Entra no lugar do Açu no meio do cenário (wave interna 33). A Cuca continua fechando o cenário.
- **Andar:** vai atrás do jogador quando ele está perto (520 px); senão, vai até a casa.
- **Mordida:** morde para frente. Na casa tira 28. No jogador, agarra.
- **Agarrão (QTE):** aparece uma tecla (Q, E ou F) para apertar 8 vezes em 2,6 s e depois "GOLPEIE!" (botão direito) em 1 s.
  - Não apertou a tempo: o crocodilo **engole o jogador e o jogo acaba na hora**.
  - Apertou, mas não golpeou: ele só solta.
  - Apertou e golpeou: o jogador escapa, tira 300 e o crocodilo fica tonto 2,6 s (leva 1,5x de dano).
- **Giro da morte:** prepara (0,7 s) e investe rolando até a casa (ou no jogador, se ele estiver perto).
  - Tiros e explosões não pegam enquanto ele rola, e as cercas no caminho quebram.
  - Bate na casa (55) e atordoa quem estiver perto.
  - Furioso (menos de 50% de vida): mais rápido e gira mais vezes.
- Vida 7000 (+50% por volta), solta 45 dentes; tem barra com ícone, apresentação e botão no painel dev.
- **Correção:** Açu e Cuca voltaram a soltar 30 e 60 dentes. O código que cria cada chefão sobrescrevia esses valores com 25–32.
- **Ajustes do crocodilo (rodada "nilo 2"):**
  - **Quando aparece:** é a luta da 31ª posição (entre as waves 30 e 31, como o Açu na 11ª e a Cuca na 21ª).
  - **Corpo e movimento:**
    - maior (escala 5) e mais rápido (150; furioso, 205);
    - anda em zigue-zague, com arrancadas e trocas de lado;
    - só vira de lado com folga e no máximo a cada 0,35 s (acabou o pisca-pisca);
    - o corpo encaixa na sombra (`NI_FOOT`: o pé de cada quadro).
  - **Giro da morte:** mais curto (0,85 s); solta 90 dentes.
  - **QTE:**
    - painel no meio da tela, bordas escurecidas e close da boca;
    - a barra começa em 45%, enche a cada toque na tecla e desce sozinha; cheia, vem o golpe, que mostra o ícone do botão direito em vez de texto;
    - se a barra zera, ele engole o jogador.
  - **Engolido:** a casa não cai. A música some, a câmera dá zoom nele por 2,2 s e entra o fim de jogo com o título "ENGOLIDO".
  - **Chegada:** a câmera dá zoom na beira da clareira, com bolhas e ondas na água; ele surge com um espirro d'água, rugido e o nome na tela.
- O placar do fim de jogo mostra a wave que o jogador vê (antes mostrava o número interno).
- **Ajustes do crocodilo (rodada "nilo 3"):**
  - **QTE mais difícil com o tempo:** cada toque enche 11%, e a barra desce cada vez mais rápido quanto mais o jogador demora.
    - 10 toques/s: enche em ~0,7 s.
    - ~7 toques/s: ~1,7 s.
    - 5,5 toques/s ou menos: não enche, e ele engole.
  - **Golpe:** mostra o ícone da arma corpo a corpo equipada (faca, katana…) e não tem barra caindo (o tempo para golpear continua 1,1 s).
  - **Engolido:** corte seco para o sprite novo da boca fechada (`sprites/boss/nilo/engolir.png`, com as linhas de impacto).
    - O zoom já começa em 1,7x.
    - Clarão branco, som de tapa (`sfx.slap`) e tremor.
  - **Movimento novo:** modos sorteados.
    - **Ronda:** dá voltas na casa numa elipse larga, mais rápido que andando.
    - **Perseguir:** vai abocanhar o jogador.
    - **Fugir:** se o jogador chega perto, sai correndo (1,75x) contornando a casa.
    - **Casa:** vai morder a casa pela lateral.
  - Depois de morder, ou foge (bate e corre) ou volta a rondar.
  - **Avanços:** sequências de 2 ou 3 arrancadas curtas com pausinha, às vezes só para se aproximar.
  - **Giro da morte:** no jogador ou na casa, só quando está longe dela (antes, perto da casa, o giro terminava no primeiro quadro).
  - **Chegada:** começa longe, do lado da lagoa. Treme a tela, vem girando até a beira da clareira (quebrando cercas no caminho) e para com baque, rugido e o nome.

## Personagens no lugar do loadout e filtro de apelidos

- **Escolha de personagem:** antes da wave 1 o jogador não monta mais o loadout (arma + corpo a corpo + bônus). Agora escolhe um personagem (`CHARS`). Por enquanto só existe um:
  - **Billy Gator:** escopeta, faca e a habilidade **Rugido Atordoante**.
  - **Armas desbloqueáveis:** Rifle (wave 20), Tommy Gun (wave 40) e Minigun (wave 60). Na loja do Bill só aparecem essas armas novas (`charGunOk`); as outras ficam escondidas. O cartão do personagem não mostra essas armas.
  - Os bônus iniciais (Mira Firme, Braço Forte, Bolso Cheio) saíram junto com o loadout.
- **Rugido Atordoante (tecla Backspace):**
  - atordoa por 2,2 s os jacarés num raio de 340 px e empurra um pouco;
  - o Billy fica parado 0,8 s rugindo (sprite `sprites/jogador/rugido.gif`, sem a arma): não anda, não atira e não golpeia;
  - recarga sorteada entre 45 e 60 s; chefões não são afetados;
  - sacode as árvores em volta e mostra uma onda;
  - não funciona em cenas, loja, cartas ou quando o jogador está agarrado.
  - No HUD fica um quadradinho com ⌫ à esquerda da faca, com a recarga. A dica do começo mostra "BACKSPACE rugido" até o primeiro uso.
- **Apelidos impróprios:** o registro no ranking recusa apelidos com palavrão, ofensa ou termo sexual, em português e inglês (`nickImproprio`).
  - Antes de comparar, tira acentos, troca números por letras (`p0rr4` → `porra`) e junta letras repetidas (`fuuuck`).
  - Palavras curtas como "cu" e "pau" só contam como palavra inteira, para não barrar nomes como "Cuca" ou "Pauline".
  - O filtro roda só no jogo; o servidor (Supabase) não confere.
- **Waves das armas novas:** o Rifle passou a desbloquear na wave 20 (era 10), a Tommy Gun na 40 (era 30) e a Minigun na 60 (era 70).
- **Novo personagem: Ricky Gav** (sprites em `sprites/jogador/ricky/`):
  - Começa com **uzi** (a escopeta fica na loja do Bill) e **katana**, que usa as animações azuis dele (golpe e corte duplo).
  - **Armas desbloqueáveis:** Besta (wave 20) e Arma Alien (wave 60).
  - **Esquiva Eficaz (Backspace):** avança rápido (~260 px em 0,32 s) na direção em que está andando. Parado, vai para onde mira.
    - Não leva dano, passa entre os jacarés e ignora água e lama; recarga de 4 s.
    - Raspando num jacaré ("ESQUIVA!"), a recarga cai pela metade.
    - Tem animação própria em 4 direções.
  - **Corpo:** 3 direções (lado, frente, costas) com perninhas próprias.
  - **Mão nas armas:** os sprites das armas têm a mão verde do Billy; com o Ricky os 3 tons de verde viram os azuis dele (`handSwap`). Vale para todas as armas.
- **Tela de escolha:** os dois personagens lado a lado; clique ou ← → para trocar, ENTER para começar. O jogo lembra o último escolhido (`gs_char` no navegador).

## Tony Croc, poder no Espaço e chapéus mais raros

- **Tecla de poder:** agora é o **Espaço** para todos os personagens (rugido, esquiva, besta).
- **Chapéus:** a chance de um jacaré básico vir de chapéu caiu de 5% para 2%.
- **Novo personagem: Tony Croc** (sprites em `sprites/jogador/tony/`; a folha original e os pngs separados):
  - Começa com **revólveres** e **machado de bombeiro** (animações novas de golpe e da carta Terremoto). A mão nas armas fica vermelha (`handSwap`).
  - **Armas desbloqueáveis:** Lança-granadas (wave 50) e Magnum (wave 40).
- **Besta Interior (Espaço):** só durante uma wave.
  - Dura até 30 s ou até a wave acabar; recarga de 7 waves. O HUD mostra as waves que faltam ("7W") e, transformado, uma barra do tempo.
  - **Primeira vez na partida:** cutscene com o mundo parado, faixas de cinema e zoom 2x. Os estágios são os da folha: encolhe tremendo → pose com suor → agacha → silhueta branca com clarão → silhueta preta → besta rugindo, com o título "BESTA INTERIOR".
  - **Nas outras vezes:** versão curta, sem parar o jogo.
  - Ao virar, atordoa os jacarés em volta.
  - **Montada com as partes separadas:** braço de trás, perna de trás, torso com rabo, perna da frente, cabeça e braço da frente (`drawBeast`, posições em `BEAST_POS`).
    - Parada, respira (torso e braços animados).
    - Andando, as pernas se alternam e o corpo balança.
  - **Garras (clique esquerdo):** o braço gira a partir do ombro, a cabeça morde e o rastro das garras aparece na frente. Acerta em cone (1,8x o dano do corpo a corpo) e deixa risco no chão.
  - **Esmagada (botão direito):** levanta a perna e pisa. Dá 3x o dano do corpo a corpo e atordoa por 1,6 s num raio de 210 px. Deixa rachadura, poeira, cratera e tremor forte.
  - **Pegadas:** ficam no chão a cada passo e somem em 14 s.
  - **Árvores:** são arrancadas andando por cima, com as garras e com a esmagada.
- **Ajustes dos personagens (rodada "polimento"):**
  - **Tela de escolha:**
    - começa sem personagem escolhido;
    - cartões mais estreitos (340 px), com o retrato em cima e a ficha embaixo, em letras maiores;
    - o Billy aparece com a escopeta e o Ricky com a katana.
  - O nome certo é **Tony Croc**.
  - **Chapéus:** só o Billy pega e usa (o Ricky e o Tony ignoram os chapéus no chão).
  - **Falas do Bill:** o "garoto" das falas e das citações da loja vira "rapaz" com o Ricky e "grandão" com o Tony (`billWord`).
  - **Poder:** a barra larga fica embaixo, no meio da tela, com ícone, nome, tecla, barra de carga e o tempo (ou waves) que falta. A Besta Interior não mostra a dica de tecla no começo.
  - **Billy:** o rugido agora tem pernas (o GIF só tinha o corpo).
  - **Ricky:**
    - a esquiva dura 0,5 s e usa a coluna certa da folha para cada direção (antes direita e esquerda estavam trocadas);
    - de lado, as perninhas ficam atrás do corpo (o rabo cobre).
  - **Besta Interior:**
    - **Tamanho:** maior (escala 4).
    - **Montagem:** um quadro fixo de cada parte, presas no torso (ombros e pescoço), sem quadros que mudam de tamanho e deixavam peças soltas.
    - **Animação:** feita por código, em pixel de tela: respiração, cabeça balançando, braços que acompanham a passada, pernas que alternam e sobem, e o corpo que sobe e desce e se inclina.
    - **Golpes:** têm preparo, golpe rápido e volta.
    - **Impacto:** congelamento rápido no acerto (*hit-stop*), mais tremor, empurrão maior, sangue, faíscas e, na esmagada, pedrinhas voando e mais poeira.

- **Cartões de personagem e ícones de poder:**
  - Cada cartão tem a cor do personagem: verde (Billy), azul (Ricky), vermelho (Tony).
  - Saíram o texto explicando o poder e os títulos "ARMA" / "CORPO A CORPO"; cada linha tem só o ícone e o nome.
  - As armas aparecem pelo ícone sem as mãos (escopeta, uzi, revólveres).
  - Retratos: o Billy segura a escopeta virada para a frente; o Ricky segura a katana na frente do peito, sem tapar o rosto; o Tony segura o machado de bombeiro.
  - Os personagens só andam quando o cartão está escolhido.
  - O poder fica embaixo no cartão, em destaque: nome em cima e o ícone grande com brilho.
  - Ícones novos: `sprites/interface/poder-rugido.png`, `poder-esquiva.png`, `poder-besta.png` (32x32).
  - No jogo, o poder mostra só o ícone (embaixo, no meio) com a recarga: a parte de cima fica apagada enquanto carrega, com o número no meio; pronto, o ícone acende e brilha.

### Rodada "combo da besta"
- **Velho Bill:** a fala da loja ("o que vai ser, garoto?") e "nada por aqui hoje" agora também trocam o "garoto" (Tony = grandão, Ricky = rapaz).
- **1º cenário:**
  - a disposição "mata densa" saiu (sobram pântano, clareira e poças);
  - as 4 paletas saem por igual: uma sacola embaralhada (guardada entre partidas, `gs_palBag`) entrega cada paleta uma vez antes de repetir.
- **Tony Croc:**
  - **Revólveres:** sobem para a altura dos braços (`GUN_HAND_CHAR`), porque o Tony é mais alto que o Billy.
  - **Música:** na transformação a música para na hora; transformado, toca `musica/crock-and-roll.mp3` desde o começo; no fim da transformação ela para seco e a música da wave volta de onde estava.
  - **Fim da transformação:** clarão branco da besta, o Tony encolhido tremendo e depois o Tony normal (~0,9 s, parado e invulnerável), com fumaça, anel e som de sopro.
  - **Braço esquerdo (o da frente):** fica na beira de trás do peito, afastado do direito, como na imagem de exemplo (`BEAST_ARMF`); o direito continua onde estava.
  - **Combo de garras:** clicar durante o golpe (ou até 0,45 s depois) emenda o próximo; segurar o botão também emenda.
    1. garra com o braço da frente;
    2. revés com o braço de trás, de baixo para cima (rastro invertido);
    3. golpe final: os dois braços sobem e descem no chão, com avanço maior, rastro grande, 3,4x de dano, empurrão forte, atordoa por 0,9 s, poeira, pedrinhas, anéis e clarão.
  - **Árvores:** a garra não arranca mais de primeira: a árvore pisca branco, balança, solta lascas e folhas, e cai na 3ª garrada (o golpe final derruba de vez). Passar por cima e a esmagada continuam arrancando na hora.
  - **Sons novos:** corte de cada golpe (mais pesado a cada passo do combo), acerto, estrondo do golpe final, tremor da esmagada com pedrinhas caindo, passos pesados, lasca no tronco e o sopro da volta.
  - **Impacto:** *hit-stop* maior (cresce com quantos jacarés a garra pega), mais tremor, mais sangue e um anel de impacto em cada jacaré atingido.
- O `dt` do loop nunca fica negativo (um quadro atrasado do navegador podia inflar os timers).
- **Seleção de personagens:** os cartões começam fechados, só com o retrato e o nome (e uma setinha embaixo). Ao escolher um personagem, o cartão desce numa animação de ~0,3 s e a ficha aparece aos poucos (frase, arma, corpo a corpo e o poder); trocar de personagem fecha o anterior.

### Rodada "começo da partida"
- Ao começar, não aparece mais o banner com o nome do personagem e o poder.
- **Dicas de teclas** (correr, golpe, poder): só aparecem (com fade) depois que o banner da WAVE 1 some.
- **Fala de abertura** por personagem (`INTRO_LINES`):
  - Billy: "os vizinhos não me dão um dia de folga";
  - Ricky: "vamos ter um pouco de diversão";
  - Tony: só grunhe ("grrrrrr...", com um som de grunhido grave no lugar dos bipes do texto).
- **Tony lento mas forte, Ricky rápido** (campos `speed` e `stam` em `CHARS`):
  - Tony: 86% da velocidade base e 70% do fôlego;
  - Ricky: 112% da velocidade base e 135% do fôlego;
  - Billy continua igual (100%).

### Rodada "Ricky v2"
- **Loja do Bill:** sem limite de tempo. A visita só acaba quando o jogador entra em casa (E).
- **Ricky, sprites novos** (`sprites/jogador/ricky/ricky-folha-2.gif`, recortes `corpo2-*.png`, `pernas2-*.png`, `rolamento-*.png`):
  - corpos 23x24 nas 4 direções: de lado para a esquerda (olho aberto), de lado para a direita com o **olho fechado** (sprite próprio, não é mais o espelho), de frente e de costas (olhando para cima);
  - pernas novas de lado e pernas de frente/costas (2 passos) para andar para cima e para baixo;
  - **rolamento lateral** (4 quadros) na esquiva para os lados; para cima e para baixo continua a esquiva antiga.
- **Armas no Ricky:** arma e golpe desenhados em 3/4 do tamanho (`GUN_SCALE_CHAR`), e o cano acompanha (o tiro sai da ponta da arma menor).
- **Esquiva:** vai mais longe (~480 px em vez de ~350; 0,55 s) e parece um pulo: o Ricky sobe e desce em arco, a sombra fica no chão e encolhe/clareia no alto, a poeira sai só na saída e na aterrissagem (com um "tum" de passo).

### Rodada "músicas"
- **2º cenário (Cheia)** tem faixas só dele (`cycle2` em `music`):
  - dia: `musica/bog-trail.mp3` e `musica/hurricane-hollow.mp3`;
  - noite: `musica/fogday.mp3` e `musica/pacific-noon.mp3`;
  - igual ao 1º cenário: cada faixa toca até o fim e passa a vez para a outra; ao entrar no cenário começa pela primeira da lista.
- **Jacaré Açu:** música nova (`musica/acu-bossfight.mp3`; a antiga `jacare-acu.mp3` continua na pasta, sem uso).
- **Crocodilo do Nilo:** a luta agora tem música própria (`musica/nilo-bossfight.mp3`), em vez da do Açu.

## Crocodilo do Nilo: ajustes de movimento e QTE

- **QTE mais justo:** quando ele te agarra, a barra ainda desce mais rápido conforme o tempo passa, mas bem menos que antes (`ramp` 0.3 → 0.1).
- **Não trava mais na casa:** a ronda dele passava por dentro da parte sólida da casa nos cantos de baixo, e a casa o empurrava de volta. Agora a elipse é maior e centrada um pouco abaixo da casa. Quando a casa está no caminho (perseguindo, fugindo ou nas arrancadas), ele contorna pelo canto livre mais curto (`niloRoute`). Para morder a casa, ele encosta na lateral em vez de empurrar a parede.
- **Ronda mais rápida e menos previsível:** a velocidade na ronda subiu de 1,35× para 1,75× a base e varia de leve (±15%). O raio da volta muda a cada ronda e oscila um pouco (±7%).

## Jacarepédia (rodadas "jacarepedia" 1 a 4)
- **Botão no menu principal:** "JACAREPÉDIA", entre "HISTÓRIA" e "TREINAMENTO" (atalho: tecla **J**).
- **Caderno de campo:** um livro aberto com capa de couro costurada e páginas pautadas.
  - **Página da esquerda:** grade de **6 colunas × 5 linhas** (30 lugares). Cada inimigo é um **selo postal** com borda picotada, o desenho dele no cenário e o número. Os lugares vazios ficam tracejados com "?", para os inimigos que ainda vão entrar no jogo.
  - **Página da direita:** uma **polaroid** presa com fita, com a **foto do cenário onde o inimigo aparece** (Pântano ou Cheia) e o bicho andando por cima; ao trocar de ficha, a foto "revela" (clareia e escurece) e se ajeita na página.
  - Embaixo: "encontrado em", os números **carimbados** (vida, velocidade e dano do começo da partida), a **fraqueza** num carimbo vermelho torto e a descrição em tinta de caneta.
- **Fitas marcadoras** no alto do livro trocam entre **JACARÉS** (12) e **CHEFÕES** (Jacaré Açu, A Cuca, Crocodilo do Nilo), cada aba com sua grade 6 × 5.
- **Fotos dos cenários:** ao abrir a Jacarepédia, o jogo desenha o próprio mundo do Pântano e da Cheia (de dia, longe da casa; na Cheia, mirando no grupo de lagoas) e guarda as imagens. O cenário do menu volta ao que era.
- **Nomes e descrições** vêm do arquivo "Jacaré Pédia.txt" (Mundo 1 = Pântano, Mundo 2 = Cheia, Bosses).
- **Controles:** clique nas fitas e nos selos; setas (ou WASD) andam pela grade; Q / E (ou 1 / 2) trocam a fita; ESC, J ou "FECHAR ✕" voltam ao menu.
- Textos e números ficam em `JPEDIA` no `index.html` (campos `nome`, `hab`, `vida`, `vel`, `dano`, `fraq`, `lore`); a grade em `JP_GRID`.

### Ajustes (rodada "jacarepedia" 4)
- **Tamanho fiel ao jogo na polaroid:** o cenário e o bicho usam a mesma escala, e ela é uma só para a aba inteira (a do maior bicho dela caber). Assim o Filhote Corredor fica pequeno, o Curandeiro do tamanho de um jacaré e o Esmagador grande, como no jogo; os chefões têm a escala da aba deles. O bicho pisa sempre na mesma linha do chão.
- **Animação mais calma:** o retrato anda a um passo fixo e lento (`JP_STEP`, px do mundo por segundo), em vez de avançar a cada quadro.
- **Cenário mais escuro:** uma camada leve escurece o fundo da polaroid e dos selos para o bicho se destacar.
- **Descrição em destaque:** polaroid um pouco menor e números mais compactos; a descrição vai numa folha de bloco presa com fita (pauta azul, margem vermelha, título "ANOTAÇÕES"), em letra grande e negrito. A letra só diminui se o texto não couber inteiro.

## Resistência por cenário (rodada "resistencia 2")
- A resistência dos inimigos comuns agora sobe junto com o **cenário**, e não mais nas waves 25 / 50 / 75: **+10% a cada cenário novo**, com teto de **50%**.
  - Waves 1–20 (Pântano): 0%.
  - A partir da 21 (Cheia): 10%.
  - A partir da 41: 20%; da 61: 30%; da 81: 40%; da 101 em diante: 50%.
- As waves são as que o jogador vê (os chefões não contam). Os chefões continuam sem essa resistência; a da Cuca ("A CUCA SE PROTEGE!") não mudou.
- Antes era 10% / 35% / 60%: a Cheia continua com 10%, mas o resto da curva ficou bem mais suave.
- Ajustes em `RES` no `index.html`: `from` (primeira wave com resistência), `every` (waves por degrau), `step` (quanto cada degrau soma) e `max` (teto).

## Inimigos da Queimada (rodada "queimada")
- Sprites em `sprites/inimigos/queimada/` (recortados de `Pastas/pixel arts/Beware Gators/enemy/world 3`) e embutidos no `index.html` (`QM`).
- Como na Cheia, entram **no lugar** dos de sempre quando o cenário vira a Queimada (`QUEIMA_SWAP`):
  - básico → **Toasted**; tank → **Roller**; range → **Burner**; rusher → **Blade**; healer → **Commander**; elite → **Hopper** (raro, como o elite).
- **Estreias sorteadas:** a ordem de Roller, Burner, Blade e Commander é sorteada a cada partida, um novo a cada 5 waves (`QUEIMA_AT`, igual à Cheia). O Hopper aparece de vez em quando a partir da 10ª wave do cenário.
- **Regras de todos (`fireproof`):** imunes a fogo (lança-chamas, queimadura, pimenta, fogueira); quando acertam a casa, ela **pega fogo**; gelados (lentos ou congelados) levam **10% a mais** de dano (`QUEIMA.iceMul`).
- **Toasted:** o básico do cenário, com mais vida (170) e mais dano (11) que o croc.
- **Blade:** rapidíssimo (235), katana com golpes seguidos na casa (2,5 a cada 0,3 s) e andar em zigue-zague (`BLADE`).
- **Burner:** lança-chamas que queima a casa de longe. Se houver cercas, vai até a mais próxima e a queima de mais longe (jato 35% mais comprido); a cerca **pega fogo** e perde vida aos poucos (`BURNER`, `QFENCE`).
- **Hopper:** pula pelo mapa em volta da casa; depois de 3 a 5 pulos, pula direto na casa por cima das cercas e morde 4 vezes antes de voltar a pular (`HOPPER`).
- **Roller:** rola até a casa (50% de chance de derrubar a cerca no caminho; se não derrubar, trava nela), desenrola e fica de linha de frente. Se ficar **12 s sem levar dano**, incha e **explode**: dano e fogo na casa, derruba as cercas em volta e machuca o jogador perto (`ROLLER`).
- **Commander:** fica atrás do grupo; quem está a até 340 px ganha **+20% de dano e +25% de velocidade de ataque** (faísca vermelha em cima). A cada 3 s dá um grito de guerra (braços para cima). Se sobrar só ele, **foge do jogador** (`COMMANDER`).
- A Jacarepédia ganhou os 6 (Nº 13 a 18) com a foto da Queimada. Os textos vieram de como cada inimigo foi pedido, porque ainda não estão no "Jacaré Pédia.txt".
- Números a ajustar nos testes: vida/dano em `ENEMY_TYPES` (toasted, blade, burner, hopper, roller, commander) e as constantes acima.

### Painel dev e dentes da Queimada (rodada "queimada 2")
- Aba **INIMIGOS** do painel dev: botões com miniatura para +1 / +5 toasted, +1 / +5 blades, +1 burner, +1 hopper, +1 roller e +1 commander (nascem como estão, em qualquer cenário).
- As miniaturas mostram a katana da Blade, o lança-chamas do Burner e os braços do Commander.
- **Dentes:** os inimigos da Queimada não soltavam dentes; agora soltam, um pouco acima dos da Cheia (`TEETH.drop`): toasted 70% (1–2), blade 50% (1–2), burner 1–3, commander 2–4, roller 3–5 e hopper 7–9.
- O **Hopper** (no lugar do elite) solta presente, como o elite e o crusher.

### Ajustes da Queimada (rodada "queimada 3")
- **Mais vida:** Blade 45 → 80 e Burner 95 → 160 (morriam fácil demais mesmo sem upgrades).
- **Commander é o elite da Queimada** (`QUEIMA_SWAP`): aparece no lugar do elite, com 360 de vida, solta presente e 7–9 dentes. O **Hopper** passou para o lugar do healer (sempre solta 2–4 dentes, sem presente).
- **Braços do Commander:** cada sprite de braços tem os dois braços lado a lado; agora o de trás é desenhado atrás do corpo e o da frente no peito (`CMD_ARMS` / `cmdBody`), sem nada saindo pelas costas.
- **Golpe da Blade:** o sprite do golpe foi desenhado virado para trás; agora os quadros do ataque são espelhados em volta da mão (`BLADE.hand`) e o corte vai para o lado em que ela olha.
- **Morte do Roller:** ao morrer, ele incha (quadros `puff`) por ~0,6 s e estoura (só efeito, não machuca nada). Explodir pelo pavio continua igual.

## Crocodilo do Nilo: presos por personagem, engolido e couro grosso

- **Cada personagem preso no seu sprite:** antes, o agarrão sempre mostrava o Billy na boca, tanto no mundo quanto no retrato do painel do QTE. Agora o Ricky e o Tony têm sprites próprios de 2 quadros (`sprites/boss/nilo/presos-personagens.gif`, recortados em `preso-<char>-N.png` e `boca-<char>-N.png`). O Billy continua com os 4 quadros dele.
- **Engolido não ataca:** depois de ser engolido, o jogador não atira, não golpeia e, se estiver transformado, a besta não ataca. Na boca do crocodilo também não dá para atirar (o golpe da fuga continua valendo).
- **Silêncio menor:** a cena de engolir dura 1,2 s em vez de 2,2 s antes da tela de fim de jogo.
- **Couro grosso:** o crocodilo mede o dano que levou nos últimos ~4 s. Se o ritmo passar de 1,3× o de uma luta de 55 s, ele fica levemente mais resistente, até 20% a menos de dano. A resistência sobe e desce devagar e volta ao normal quando o ritmo cai. Na primeira vez aparece "COURO GROSSO!". Ajustes em `NILO.adapt`.

### Jacarés por descobrir (rodada "jacarepedia descoberta")
- Todo jacaré (e chefão) começa **por descobrir** na Jacarepédia: selo com a sombra do bicho e um "?", ficha com "???" no lugar de nome, números, habitat e fraqueza.
- Ele é **descoberto quando aparece na tela numa partida** (fora o TREINAMENTO). Conferido a cada 0,25 s em `jpSpot`.
- Descoberta nova ganha o selo **NOVO!** piscando (o mesmo da loja do Bill) no botão JACAREPÉDIA do menu principal, na fita da aba e no selo do jacaré. O NOVO! some quando a ficha dele é aberta; ao abrir a Jacarepédia, ela já vai para o primeiro NOVO.
- Rodapé: "X de N descobertos".
- **Banco:** as descobertas ficam no navegador (`gs_jp_seen`, `gs_jp_new`, `gs_jp_push`) e sobem para a tabela `discoveries` do Supabase, pelo mesmo token do ranking (não precisa de apelido). Ao abrir o jogo, `get_discoveries` traz o que o banco já tem; o que não subiu (sem conexão) tenta de novo depois.
- Para ligar no banco: rode `supabase/jacarepedia.sql` no SQL Editor do projeto (tabela trancada com RLS; o jogo só usa as funções `discover` e `get_discoveries`, que validam o token e os ids e limitam 200 jacarés por jogador). Enquanto não rodar, tudo funciona só no navegador.

## Anaconda: chefão final da Cheia (wave 41)

- **Onde aparece:** na wave 41 (a interna 44), a última do cenário 2. Ela entra no lugar da Cuca nesse cenário; a Cuca continua fechando o cenário 1. Na pausa antes e durante a luta toca a música de chefão da Cheia (`nilo-bossfight.mp3`). O painel dev tem o botão "bossfight (Anaconda)".
- **Corpo em partes:** cabeça + 4 partes grandes + 4 pequenas + cauda (`sprites/boss/anaconda/`, recortadas de `folha.gif`). A cabeça deixa um rastro e cada parte segue esse rastro, então as curvas saem fluidas. Cada parte troca de sprite pelo ângulo do corpo, entre as 4 orientações da folha (deitada, em pé e as duas diagonais). A cabeça tem 4 vistas (cima, baixo, esquerda, direita) e a cauda aponta em 8 direções.
- **Como se destrói:** cabeça e cauda são blindadas e os tiros batem e voltam. Só as 8 partes do corpo levam dano; o corpo a corpo tira 25% a mais. A barra do chefão é a soma das partes, cada parte mostra uma barrinha própria quando leva dano e pisca vermelho quando está quase quebrando. Cada parte destruída explode, solta munição e o corpo encolhe para fechar o buraco. Sem partes, ela morre e o jogo segue para o próximo cenário.
- **Comportamento:** sempre vai para a casa, enrola em volta dela e esmaga a cada 0,8 s. O esmagamento fica mais forte quanto mais tempo ela fica enrolada (até 1,8x em 8 s) e depende de quantas partes estão em volta da casa. Ao perder uma parte ela recua e depois volta, às vezes pelo outro lado. Se você ficar na frente da cabeça, ela dá um bote que empurra e atordoa. O corpo é sólido e empurra o jogador. Abaixo de metade da vida fica FURIOSA (20% mais rápida e mais forte).
- **Números:** os ajustes ficam em `ANA` no `index.html` (vida das partes, velocidades, esmagamento, bote).
- **Corpo liso e maior:** o corte vermelho nas pontas das partes foi pintado com a cor do corpo (`parte-grande-lisa-N.png`, `parte-pequena-lisa-N.png`), então o corpo parece um tubo contínuo. As partes também ficaram um pouco mais próximas umas das outras. A anaconda passou da escala 5 para 6 (20% maior), e a volta em torno da casa abriu junto para o corpo não atravessar a parede.

### Efeitos dos buffs do Commander (rodada "buffs")
- Jacaré buffado pelo Commander mostra dois ícones em cima da cabeça (`commander effect.png`, recortados em `sprites/inimigos/queimada/commander-buff-*.png`): **+** = mais dano e **seta para cima** = ataque mais rápido. Piscam amarelo/vermelho e balançam de leve (`CMD_BUFF`, desenhados em `drawEnemyStatus`).
- Sobem acima da caveira do veneno quando as duas aparecem e acompanham o pulo do Hopper. Saíram as partículas vermelhas que marcavam o buff antes.

## Cartas por personagem, relíquias novas e fim do Catador de Cartucho

- **Saiu:** a carta "Catador de Cartucho" (mais balas nas caixas e mais chance de cair caixa) não aparece mais.
- **Cartas do personagem:** cada personagem tem 3 cartas que só aparecem para ele (campo `char` em `UPGRADES`). As de regra única entram como épicas, igual às outras cartas de regra.
  - **Billy:** Pulmão de Fazendeiro (rugido recarrega 15% mais rápido, até 3x), Berro do Velho (+25% de área e +0,5 s de atordoamento, até 2x) e Grito de Guerra (o rugido dá 2x o dano do golpe em quem atordoa).
  - **Ricky:** Reflexo Felino (esquiva recarrega 15% mais rápido, até 3x), Rolamento Cortante (a esquiva corta quem atravessa com 75% do golpe) e Adrenalina (+25% de dano por 2 s depois de esquivar, até 2x).
  - **Tony:** Fera Insaciável (transformação +5 s, até 2x), Sangue Quente (a fera volta 1 wave mais cedo, até 2x) e Garras Afiadas (garras e esmagada +20% de dano, até 3x).
- **9 relíquias novas no Bill (35 a 100 dentes):**
  - Ferradura (35): +5% de crítico.
  - Cantil (40): cura 5% da casa no começo de cada wave.
  - Chapéu de Palha (45): +8% de velocidade.
  - Espora (50): +25% de fôlego.
  - Gatilho de Latão (60): +10% de cadência.
  - Colar de Presas (70): +20% de dano corpo a corpo.
  - Garrafa de Cachaça (80): quem está pegando fogo leva +20% de dano.
  - Crânio de Jacaré (90): +20% de dano em chefões.
  - Estrela de Xerife (100): +10% de dano em tudo e +10% de dentes.
  - Os ícones são provisórios, em pixel art no código (`RELIC_PIX`).

## Ícones das cartas de personagem e novo nome do Billy

- As 9 cartas exclusivas de personagem ganharam ícones próprios (`sprites/interface/icones-personagens.png`, grade 3x3 de 32x32):
  - Frank: dano do rugido (`bRoarDmg`), alcance do rugido (`bRoarWide`), recarga do rugido (`bRoarCd`).
  - Ricky: corte na esquiva (`rDodgeCut`), adrenalina (`rAdren`), recarga da esquiva (`rDodgeCd`).
  - Tony: duração da fera (`tBeastDur`), recarga da fera (`tBeastCd`), garras (`tClaw`).
- Entram pelo `ICON_OVERRIDE`, então aparecem em todo lugar que já mostra ícone de carta (escolha de cartas, pausa, lista de upgrades).
- O personagem verde passou a se chamar **FRANK GATOR** na tela. O id interno continua `billy`, então saves, placar e lógica não mudam.

## Menu com os lados trocados

- As opções (Jogar, História, Jacarepédia, Treinamento, Configurações) e o ranking agora ficam do lado esquerdo.
- O jacaré e o logo "Beware Gators!" foram para a direita; o jacaré é desenhado espelhado, olhando para os botões.
- No hover, o botão desliza para a direita (antes ia para a esquerda).

## Eventos por cenário

- Cada evento diz em quais cenários aparece (`biome` em `EVENTS`). O Pântano tem Dia Quente, Lua Cheia, Ventania, Neblineiro, Eclipse, Bando Faminto e Noite Sem Lua.
- A Cheia tem Cardume, Enchente, Correnteza, Maré de Aço, Chuva de Bombas e Noite dos Esmagadores.
- A Queimada tem Onda de Calor, Nuvem de Cinzas, Avalanche, Vento de Lâminas, Praga de Hoppers e O Quartel. O Místico e o Assombrado usam esses até ganharem os seus.
- Os eventos saem sozinhos de vez em quando, em todos os cenários, e o jogo evita repetir os dois últimos.

## A noite na cabana (escolha depois do Bill), correções e relíquias novas

- O mapa de caminhos saiu: escolher a cada wave deixava o ritmo arrastado.
- No lugar dele, depois da loja do Velho Bill (waves 5, 15, 25...), quando o jogador entra em casa a tela escurece e vem uma cena com uma escolha para a próxima wave (clique ou teclas 1 e 2):
  - **Ir à caça:** elites garantidos, jacarés 25% mais fortes e 30% mais jacarés. Se vencer, ganha relíquia grátis, cartas épicas e +50% de dentes.
  - **Trancar a porta:** wave bem mais calma, sem evento nem chuva, mas com metade dos dentes e sem carta de upgrade no fim.
  - Na noite antes do chefão não tem escolha. Os números ficam em `PACT`.
- Corrigido: a dica do ESPAÇO não sumia depois de usar o poder. Um comentário tinha engolido o resto da linha do rugido e da esquiva.
- Corrigido: Sangue Quente ("a fera volta 1 wave mais cedo") não valia para a recarga que já estava correndo. Agora a volta é contada da wave em que virou fera.
- Corrigido: a recarga da fera do Tony passava para a partida seguinte.
- Corrigido: os presentes ativos (pimenta, café, relógio) ficavam em cima do ícone do poder. Agora ficam acima dele.
- A anaconda entrou na Jacarepédia, na aba de chefões.
- A casa ficou menor (escala 5 para 4), e o jacaré do menu e o retrato de inimigo novo também diminuíram.
- Nomes: Frank Jaré e Ricky Gavi.
- 7 relíquias novas:

| Relíquia | Efeito |
|---|---|
| Espelho de Bolso | poder recarrega 20% mais rápido (a fera dura +5 s) |
| Pena de Garça | a primeira troca de cartas de cada escolha é grátis |
| Pote de Mel | curativos da casa curam +50% |
| Vidro de Pimenta | pimenta, café e relógio dos presentes duram +50% |
| Pena de Urubu | +50% de chance de presente e +1 presente por wave |
| Tábuas de Ipê | +10% de vida máxima da casa |
| Polvarinho | recarrega 15% mais rápido |

## Sprites das relíquias, Cuca, Uzi e Jacarepédia

- As 16 relíquias que eram desenhadas em código ganharam sprite (`RELIC_SHEET`, folha 4x4 de 16 px na ordem das relíquias).
- Noite na cabana: o ícone de "Ir à caça" é o rosto do elite, e o olho fica vermelho no hover. Durante a escolha toca uma fogueira (ronco baixo e estalos de lenha) que some ao sair.
- O caldeirão da Cuca leva 2,2x de dano da uzi (`CUCA.potUzi`).
- O segundo upgrade da uzi custa 150 dentes.
- Os aprendizes da Cuca não soltam presente.
- Esquivando, o jogador atravessa as magias da Cuca e o pouso do pulo dela.
- Jacarepédia: a anaconda vem depois do Crocodilo do Nilo, a aba de chefões tem só 10 lugares (5 x 2) e a dica dos botões saiu do rodapé.
- Cheat temporário: digitar `bichos` em qualquer tela libera a Jacarepédia inteira até recarregar a página. Nada é salvo nem enviado ao banco.

## Cartas sorteadas na cabana, maldições e loja

- A noite na cabana sorteia as duas cartas:
  - Esquerda: A CAÇADA (50%) ou um EVENTO (50%).
  - Direita: PORTA TRANCADA (50%) ou uma MALDIÇÃO (50%).
  - As chances ficam em `PACT.eventChance` / `PACT.curseChance`.
- **Evento:** é um dos eventos do cenário que valem para a próxima wave. O ícone é o rosto do inimigo do evento; nos eventos de vento passam rajadas na frente.
  - Dentes e carta de upgrade normais.
  - O evento vem 20% mais cheio e com os jacarés 15% mais fortes (`PACT.evCount`, `PACT.evHp`).
- **Maldição:** o jogador paga um preço na hora e leva uma relíquia grátis. A wave segue normal. O preço é um destes:
  - -15% de vida máxima da casa até o fim da partida (no máximo 3 vezes);
  - metade dos dentes (só aparece com 20 ou mais). Esta não dá relíquia: dá cartas épicas no fim da wave;
  - toda a munição (pente e reserva). Esta não dá relíquia: dá +50 dentes. Nessa wave o Bill joga uma caixa de cartuchos quando ela zera, como nos chefões.
- Ícones novos: a caçada é o rosto vermelho e a maldição é a caveira roxa. Os dois flutuam e balançam devagar, e acendem no hover.
- Loja:
  - **Trancar relíquia:** custa 30% do preço da relíquia (mínimo 10 dentes) e ela volta garantida na próxima visita. Só uma por vez.
  - **Vender a cauda do Açu:** quando o jogador pega uma cauda, aparece no lado direito da loja um quadro "VENDER CAUDA". Ela vale 60 dentes (+5 por visita), mas o item que a cauda liberaria some da loja.
  - A lista de relíquias mostra uma descrição curta (`RELIC_SHORT`) no lugar de "+1 FORTALEZA" ou "muda o jogo".

## Ajustes: aviso de relíquia, rolamento cortante e preços

- Quando a caçada ou a maldição dá uma relíquia, aparece um aviso com o ícone grande, o nome e a descrição curta. Ele espera a tela voltar ao jogo (depois das cartas, fora da cabana e da loja) e some em 4 s.
- Rolamento Cortante (Ricky): durante a esquiva ele segura a katana, que gira junto com o rolamento.
- Preços finais na loja (já com os +20% do Bill): o segundo upgrade da Uzi custa 150 e o nível 1 do Cercado custa 75.

## Balanço: resistência, preços das armas, vampirismo e vida da casa

- Resistência a dano dos inimigos comuns por cenário: Cheia 20%, Queimada 40%, Místico 60%, Assombrado 80% (`RES`). Chefões não têm.
- Escopeta e revólveres usam a mesma tabela de preços da Uzi. Na loja, com os +20% do Bill, os 6 níveis custam 50, 95, 150, 240, 335 e 720. Essas três armas não levam mais o +50% do último nível. As armas novas (rifle, besta etc.) continuam com os preços delas.
- Vampirismo (Olhar Sanguinário): no máximo 5 níveis (antes 10). Cada abate cura 0,08 (antes 0,12) e a reserva enche 0,35/s por nível (antes 0,6). Abate de chefão cura 5x (antes 10x). Os valores ficam em `VAMP`.
- Vida máxima da casa:
  - Tábuas Extras: +10% por carta (antes +15%), até 5 cartas.
  - Fortaleza (super): +20% (antes +30%).
  - Tag Fortaleza: +10% no nível 2 (antes +20%) e +20% no nível 10 (antes +40%).
  - Tábuas de Ipê: +10% (antes +20%).

## Rework das tags

- Os bônus de tag agora sobem de forma gradual: 2, 4, 7 e 11 pontos (`TAG_AT`).
- Cada tag tem 10 fontes (cartas, supers, evoluções e relíquias). Rajada e precisão continuam com 3.
  - **Chumbo:** Chumbo Grosso, Calibre Amplificado, Espoleta Premium, Recarga Rápida, Cano Serrado, Fúria do Pântano, Cinturão de Balas, Bandoleira, Gatilho de Latão, Polvarinho.
  - **Lâmina:** Lâmina Afiada, Golpe Rápido, Aumento Cortante, Corte Duplo, Terremoto, Faca Giratória, Redemoinho, Luva de Couro, Cauda Longa, Colar de Presas.
  - **Fortaleza:** Tábuas Extras, Médico de Campo, Farpas na Porta, Olhar Sanguinário, Fortaleza, Prego Torto, Sino da Varanda, Cantil, Pote de Mel, Tábuas de Ipê.
  - **Ganância:** Arrancador, Caçador de Recompensa, Agiota, Boca de Ouro, Sorte Grande, Dente da Sorte, Cofrinho, Estrela de Xerife, Pena de Garça, Pena de Urubu.
  - **Veneno:** Dardo Envenenado, Peçonha Concentrada, Sangria, Olhar Tóxico, Sangue Tóxico, Praga, Pântano Podre, Frasco de Peçonha, Totem de Osso, Sapo Seco.
  - **Fogo:** Brasa Viva, Fósforo, Chumbo Quente, Inferno, Napalm, Isqueiro Velho, Garrafa de Cachaça, Vidro de Pimenta, Lampião, Carvão em Brasa.
  - **Gelo:** Frio de Rachar, Bala Fria, Estilhaço de Gelo, Disparo Congelante, Nevasca, Zero Absoluto, Pedra de Gelo, Relógio de Bolso, Moringa Gelada, Presa de Gelo.
  - **Explosão:** Pavio Curto, Chumbo Explosivo, Dinamite Pura, Cartucho Explosivo, Jacaré-Bomba, Napalm, Bombardeio, Saco de Pólvora, Barril de Pólvora, Estopim.
- Tags removidas: Farpas e Sangria ficaram só com uma tag cada. Rolamento Cortante, Garras Afiadas, Olhar Voraz e Mira Letal perderam a tag. A Fúria do Pântano ficou só com chumbo. A Mola de Carroça ficou sem tag, o Relógio de Bolso foi para gelo e a Estrela de Xerife para ganância.
- Disparo Congelante e Chumbo Quente podem vir juntos.
- Cartas novas:
  - Dardo Envenenado (veneno): chance de o tiro envenenar.
  - Peçonha Concentrada (veneno): +25% de dano do veneno por nível.
  - Bala Fria (gelo): chance de o tiro deixar lento.
  - Estilhaço de Gelo (gelo): inimigo lento que morre deixa os vizinhos lentos.
  - Fósforo (fogo): chance de o tiro queimar.
  - Chumbo Explosivo (explosão): chance de o tiro explodir.
  - Dinamite Pura (explosão): +20% de dano das explosões por nível.
  - Caçador de Recompensa (ganância): elites, tanques e chefões dão +50% de dentes.
  - Agiota (ganância): no fim da wave rende 5% dos dentes (até 10 por carta).
- Supers novos: Praga (veneno dobra de duração e pega nos chefões), Nevasca (a cada 10 s deixa todos lentos por 3 s) e Inferno (fogo 50% mais forte e quem morre queimando deixa fogo no chão).
- Evoluções novas: Zero Absoluto (tiro em inimigo lento pode congelar; congelado leva +30%), Bombardeio (a cada 5 s explode o jacaré mais perto da casa) e Sorte Grande (4% de chance de cair um dente de ouro de 25).
- Relíquias novas: Sapo Seco, Moringa Gelada, Presa de Gelo, Carvão em Brasa, Barril de Pólvora e Estopim.
- Nas cartas o chip mostra "+1 TAG" com a contagem (ex.: 6/7) e embaixo o próximo bônus: "LIGA: ..." quando a carta liga o bônus, ou "faltam X: ...".
- No HUD de sinergias aparece a contagem n/próximo. Com o TAB aberto, um quadro abaixo lista os 4 bônus de cada tag: ✓ ligado e › o próximo.
- Os ícones das cartas novas reaproveitam ícones parecidos (`ICON_ALIAS`) até ganharem sprites próprios.

## Menu novo, patch notes, cadeado na loja e cartas de poder

- Menu:
  - JOGAR fica em destaque (verde com borda dourada). Embaixo vêm História, Jacarepédia e Treinamento, e por último uma fileira com Patch notes e Opções.
  - Cada botão tem um ícone, uma legenda curta e a tecla de atalho no canto (2, H, J, 1, N, C).
  - As setas (ou WASD) escolhem o botão e ENTER entra.
- Patch notes (`PATCH_NOTES`, `GAME_VERSION`):
  - Mostra a versão atual (v0.38) e o que entrou em cada versão.
  - Abre por cima do menu, no mesmo quadro do ranking.
  - O botão ganha o selo NOVO! até o jogador abrir a versão nova (guardado em `gs_patch`).
  - A cada versão: subir `GAME_VERSION` e pôr a entrada nova no topo de `PATCH_NOTES`.
- Cartas:
  - O chip da tag mostra só "+1 TAG", sem a contagem e sem o texto do bônus. Ele ainda acende quando a carta liga um bônus.
  - As cartas de poder do personagem (as que têm `char`) usam a cor e o fundo dele, com o rótulo "PODER · NOME". O inventário e o HUD também usam essa cor.
- Loja: trancar relíquia agora é grátis. É um cadeado no canto superior direito do card da relíquia. Um clique tranca e outro destranca, e continua sendo uma relíquia trancada por vez.

## Sprites novos, menu de madeira e cartas retiradas

- Ícones das cartas:
  - Folha nova `sprites/interface/icones-cartas-v3.png` (3 x 17 quadros, agrupados por tag), na ordem de `UPG_ICON_A`.
  - Folha nova das armas `sprites/interface/upgrades-armas-v2.png` (3 x 11), na ordem de `UPG_ICON_B`. Ela inclui Sangria, Corte Duplo e Terremoto refeitos.
  - As duas folhas têm prioridade sobre as antigas. `ICON_ALIAS` ficou vazio: todas as cartas novas têm sprite próprio.
  - Quadros vazios na folha nova: 15 (fundo roxo), 21 (fundo laranja), 26 e 44.
- Relíquias das tags (Sapo Seco, Moringa Gelada, Presa de Gelo, Carvão em Brasa, Barril de Pólvora e Estopim) usam `sprites/interface/icones-reliquias-2.png` (3 x 2 de 16 px) no lugar da pixel art do código.
- Galope Apressado (`moveSpd`) e Fôlego Rústico (`stamina`) saíram do jogo e foram para `RETIRED_UPGRADES`.
- Cartas épicas, supers e evoluções de personagem mantêm a cor da categoria (o épico continua roxo). Só as comuns usam a cor do personagem.
- Menu:
  - Placa de madeira com pregos nos cantos, uma tábua por botão e o JOGAR maior, com borda dourada.
  - Saíram as legendas e as teclas de atalho da tela. Os atalhos e as setas continuam funcionando.
  - O quadro do ranking também virou madeira.

## Patch notes em gavetas, transições do menu e cores das cartas de elemento

- Patch notes:
  - Cada versão é uma gaveta (`<details>`) que abre e fecha com um clique. Só a atual vem aberta, com o selo ATUAL.
  - O quadro desce ao abrir.
  - Os itens ficaram mais curtos.
- Transições do menu (`MENU_TR`, `menuGo`): a tábua clicada afunda e cada botão tem a sua transição.
  - JOGAR: um círculo fecha no botão e abre no jogo.
  - História: persianas cor de sépia.
  - Jacarepédia: cortina verde na diagonal.
  - Treinamento: tábuas caindo de cima.
  - Opções: a tela escurece um pouco.
  - Patch notes: só o aperto, e a gaveta desce.
  - Durante a transição o menu ignora cliques e teclas. Os atalhos também passam pela transição.
- Ganância: o chapéu agora é o ícone do Agiota e o pergaminho o do Caçador de Recompensa.
- Cartas comuns de veneno, gelo, fogo e explosão usam a cor da tag (`cardElem`) e um fundo escuro dela, no lugar do azul das armas. Épicos, supers, evoluções e cartas de personagem não mudam.

## Abertura com CONTINUAR, ordem do menu, Jacarepédia e SFX variados

- Abertura (`boot`):
  - Ao carregar a página aparece o logo no meio, sobre o cenário escurecido.
  - Embaixo vêm uma barrinha fina e "carregando o pântano...", enquanto o jogo busca o ranking e as descobertas da Jacarepédia no banco e termina de carregar as imagens.
  - Pronto (ou depois de 8 s sem conexão), entra a tábua **CONTINUAR**. Ela pulsa, tem setas piscando dos lados e a dica "clique para entrar com som".
  - O clique (ou qualquer tecla) libera o áudio, então a música do menu entra junto. A abertura some em fade por cima do menu.
- Ordem do menu: Jogar, Treinamento, História, Jacarepédia e, embaixo, Patch notes e Opções.
- Jacarepédia: saiu a cortina diagonal, que não funcionava porque a Jacarepédia tira fotos do cenário ao abrir. Agora o botão só afunda e o livro sobe de baixo da tela (0,4 s), com o fundo escurecendo junto.
- SFX: cada som sai com um tom (±10%) e um volume um pouco diferentes a cada vez, para não repetir igual.
- O ranking do menu encolhe as linhas quando a tela é baixa, para não encostar na placa dos botões. Os nomes dos botões pequenos encolhem para caber.

## Correção: Jacarepédia travando o jogo, CONTINUAR mais calmo e sons

- Jacarepédia travava a página ("Página sem resposta"):
  - Ao abrir, ela chama `render()` para fotografar os cenários (`jpHabitats`). Esse `render()` também desenhava a transição do menu, que ainda estava no fim e chamava `openJpedia` de novo, sem parar.
  - Agora a transição não roda durante a foto (`jp.shot`) e muda de fase antes de executar a ação.
- CONTINUAR: sem a dica "clique para entrar com som", com pulso e setas bem mais sutis.
- Seleção de personagem: o botão diz só "COMEÇAR" (sem [ENTER]) e a dica "← → troca de personagem" saiu. A tecla ENTER continua funcionando.
- Som duplo ao abrir História, Jacarepédia, Opções e Patch notes: o clique no botão não toca mais o próprio som, só o da tela que abre. Jogar e Treinamento mantêm o som do clique.

## Resistência dos chefões e elites, sons do menu mais suaves

- Dano recebido (`BOSS_RES`, multiplica junto com a resistência do cenário em `enemyRes`):
  - Crocodilo do Nilo: -25%. Vale para tiro, golpe, fogo, veneno, explosão e o dano do QTE. Soma com o couro grosso que ele já ganha.
  - Anaconda: -35%, em todas as partes do corpo.
  - Elites: -8%. Vale para o elite e as trocas dele na Cheia (crusher) e na Queimada (commander), além da resistência do cenário.
- Sons do menu:
  - O hover agora é um toque de madeira bem baixinho (antes era um bip quadrado agudo) e não repete tão rápido.
  - O clique virou um "toc" macio (antes eram dois bips fortes).
  - Os dois continuam variando o tom a cada vez.

## Fim de jogo mais difícil (v0.39)

Até a Cheia o jogo continua igual. Da Queimada em diante (`LATE`), uma build fechada passa a encontrar resistência:

- Vida composta (`lateHpK`): a cada wave a vida dos jacarés cresce 2,5% na Queimada, 3% no Místico e 3,5% no Assombrado, e o crescimento acumula de um cenário para o outro. No fim da Queimada eles têm ~1,6x a vida, e no fim do Místico ~3x. Isso soma com o crescimento antigo (+2% por wave).
- Hordas maiores: 25%, 45% e 65% mais jacarés (e tanks) por wave, mais 1 ou 2 elites extras nas waves que têm elite.
- AMEAÇA (`THREAT`, aparece ao lado da wave):
  - Sobe 1 nível quando a casa perde no máximo 3% da vida na wave. Sobe 2 quando sai intacta e os jacarés morrem em menos de 6 s, em média.
  - Cai 1 nível se a casa perder 20%, e 2 se perder 40%.
  - Vai de 0 a 10. Cada nível dá +10% de vida, +5% de jacarés, +2% de velocidade, +4% de mordida e +1,5% de chance de modificador. A cada 4 níveis vem mais 1 elite.
- Modificadores (`AFFIX`): 10%, 16% e 22% dos jacarés nascem com um afixo (elites têm o dobro da chance). Eles têm um anel colorido nos pés e o nome embaixo:
  - BLINDADO: leva 40% menos dano.
  - VELOZ: 45% mais rápido.
  - REGENERA: recupera 5% da vida por segundo depois de 1,5 s sem apanhar. Fogo e veneno cortam a cura.
  - INABALÁVEL: não é empurrado, atordoado, congelado nem fica lento.
  - ESCUDO: escudo de 40% da vida.
- Resistência a controle (`ccRes`):
  - Empurrão reduzido em 30%, 45% e 60%, e elites resistem mais 20% (até 85%).
  - Atordoamento, congelamento e lentidão passam na mesma proporção mais rápido (`ccDecay`).
- Resistência a fogo e veneno (`dotRes`): 15%, 25% e 35% a menos de dano contínuo.
- Chefões não mudam.

## Golpe contra chefões, personagens e uzi (v0.40)

- Golpe corpo a corpo em chefões (`BOSS_MELEE`): +80% de dano. Vale para faca, katana, machado, esquiva cortante e garras da besta.
- Cuca:
  - O golpe no caldeirão vale 4x (`CUCA.potMelee`). A faca do começo quebra a magia em ~3 golpes, inclusive a roxa, que antes só caía com tiro.
  - O pouso do pulo atordoa 0,6 s (antes 1,2 s), o que punia muito quem fica perto dela.
- Uzi:
  - Dano de 12 a 22 por bala, contra 10 a 18 antes.
  - Estilhaço de 50% do dano, com raio maior (antes 35%).
  - Recarga de 0,55 s (antes 0,65 s).
  - 32 balas de 9 mm a mais por wave (antes 24).
- Ricky:
  - Esquiva recarrega em 3 s (antes 4 s).
  - Velocidade 1,15x (antes 1,12x).
  - A katana não mudou (já era a mais forte por segundo).
- Tony:
  - Machado: recarga 1,45x e dano 2,3x da faca (antes 1,6x e 2,2x).
  - Revólveres: 27 de dano por tiro (antes 25).
  - Velocidade, fôlego e recarga da besta não mudaram.
- Elites: sem os -8% de dano extra (`BOSS_RES.elite = 1`) e resistência a controle extra de 10% (antes 20%).
- Besta Interior:
  - Não é agarrada (Açu e Crocodilo do Nilo) nem atordoada. Os empurrões caem para 25%.
  - A garra mira a cabeça do Açu quando ela está ao alcance. Antes o acerto media até o centro do corpo, contava como tronco (dano ×0,45) e nunca soltava a mordida na casa.

### Golpe giratório, encontros únicos e menu novo (ainda v0.40)

- Golpe giratório (`SPIN`, `updateSpin`, `drawSpinBlade`):
  - Quando a recarga do golpe chega a 0,32 s ou menos, segurar o botão direito faz a arma girar em volta do jogador. Clicar continua dando o golpe normal.
  - Uma volta dura 2,2x a recarga. Cada jacaré no raio leva um golpe inteiro por volta, com empurrão leve. Lâmina 2 e 4 valem.
  - A arma da mão some enquanto gira.
- Épicas de arma, golpe e regra (as cartas de `UPGRADES` marcadas como épicas) voltaram para a coluna da direita (`drawOwnedSpecials`). A lista antes só olhava `EPIC_UPGRADES`.
- Encontros únicos na cabana (`UNIQUE_PACT`): cada carta da noite tem 35% de chance de virar um encontro que só aparece uma vez por partida.
  - PACTO DE SANGUE: casa -25% de vida máxima, +25% de dano em tudo, até o fim.
  - VOTO DA LÂMINA: armas -25% de dano. Em troca, o golpe dá +50% de dano e recarrega 15% mais rápido, até o fim.
  - VOTO DA PÓLVORA: golpe -40% de dano. Em troca, as armas dão +20% de dano e a reserva tem +30% de munição, até o fim.
  - APOSTA DO BILL (com 30+ dentes): aposta metade dos dentes. Se a casa perder menos de 15% na wave, volta o triplo; senão, perde tudo.
  - CABEÇA A PRÊMIO (depois do 1º chefão): wave com 5+ elites e jacarés 15% mais fortes. Prêmio: duas relíquias e cartas épicas.
  - Os dois votos se excluem.
- Menu principal no layout do print:
  - Logo no canto superior esquerdo (`menuLogoRect`).
  - Seis tábuas soltas da mesma largura embaixo da logo, com JOGAR em destaque dourado.
  - Ranking no canto superior direito e jacaré no canto inferior direito.
  - PATCH NOTES e OPÇÕES deixaram de ser meia tábua.
- Logo nova: `sprites/interface/logo-v2.png` (128x64), embutida em `titleImg`. Vale também na tela de abertura.

## Cheia mais dura, chefões mais fortes e menos dentes (v0.41)

- Dentes:
  - Bônus de dentes empilhados rendem só 35% do que passa de 1,8x (`TEETH_SOFT`, `teethMul` sobre `teethMulRaw`).
  - Ganância: +15% / troca grátis / +25% / +40% (era +20% / troca / +50% / dobro).
  - Caçador de Recompensa +30% (era +50%), Agiota 3% até 6 por carta (era 5% até 10), Boca de Ouro +15% (era +25%), Sorte Grande 1,5% (era 4%).
  - Dentes de prata até 5% (era 8%) e de ouro até 1,5% (era 3%) por queda.
- Uzi: metade do buff da v0.40 desfeito. Dano 11 + 2 por nível, recarga 0,6 s, estilhaço 36 px a 40%, 28 balas por wave.
- A coluna da direita (`drawOwnedSpecials`) mostra só evoluções e supers. As épicas saíram.
- Cheia (`CHEIA`):
  - Os tipos novos estreiam nas waves 2, 4, 6 e 8 do cenário (era 5, 10, 16 e 21) e os crushers a partir da 6ª.
  - Tipos novos vêm 60% mais numerosos. A horda tem +12% de jacarés, +15% de vida e +10% de mordida.
  - A Queimada continua no ritmo antigo (`QUEIMA_WAVES`).
- Crocodilo do Nilo:
  - 11.000 de vida (era 7.000) e resistência de 32% (era 25%).
  - Mais rápido. Morde com mais frequência e tira 38 da casa (era 28).
  - O giro sai mais vezes e tira 75 da casa (era 55).
- Anaconda:
  - Gomos com o dobro de vida (18.400 no total) e resistência de 45% (era 35%).
  - Mais rápida. Esmaga a casa a cada 0,65 s com mais força.
  - O bote vem mais longe, mais rápido e com mais frequência. Ela solta a casa por menos tempo.

### Cabana, Ricky e chapéu (ainda v0.41)

- Maldições sem prêmio: casa, dentes e munição só cobram o preço. Sem relíquia, sem cartas épicas e sem os +50 dentes. Na munição, o Bill ainda joga uma caixa se zerar.
- APOSTA DO BILL saiu dos encontros únicos.
- CABEÇA A PRÊMIO (`TROPHY`):
  - Wave com 8 ou mais elites (+4 sobre o normal) e +35% de jacarés, com 2 tanks a mais.
  - Os jacarés têm +45% de vida, +10% de velocidade e +30% de mordida.
  - O prêmio continua sendo duas relíquias e cartas épicas.
- Ricky, Esquiva Eficaz (`DODGE`):
  - A esquiva corta todo jacaré que atravessa com 60% do dano do golpe e o atordoa por 0,7 s. O Rolamento Cortante soma +75% e alarga o corte.
  - A esquiva também tira o Ricky do atordoamento.
  - Raspando num jacaré, além de cortar a recarga pela metade, dá FOCO (+25% de dano em tudo por 2,5 s) e devolve balas como o golpe da Lâmina.
- O aviso do botão direito e o contorno do chapéu no chão só aparecem para o Frank, o único que usa chapéu.

### Loja de fim de jogo (ainda v0.41)

- Preços por cenário (`SHOP_LATE`): tudo na loja, menos os itens da cauda, custa 1x no Pântano, 1,35x na Cheia, 1,8x na Queimada, 2,3x no Místico e 2,9x no Assombrado. O aumento entra por cima dos preços de sempre.
- Itens novos da Cheia em diante (`late: true`, ícones em `LATE_PIX`):
  - ARMAS:
    - BALA DE PRATA: 10 níveis, +8% de dano das armas por nível.
    - AÇO DE FORJA: 10 níveis, +10% de dano do golpe por nível.
    - PONTA PERFURANTE: 5 níveis, ignora 12% da resistência dos jacarés por nível (a do cenário e a do blindado).
  - DEFESA:
    - PAREDE DUPLA: 10 níveis, +8% de vida máxima da casa por nível.
    - CARPINTEIRO: 3 níveis, cura 6% da casa por nível no começo de cada wave.
  - Na DEFESA esses itens aparecem no fim da lista, sem esperar a ordem de liberação.
- Relíquias novas que só entram no sorteio da Queimada em diante (inclusive as grátis da caçada):
  - COROA DO AÇU (200): +15% de dano em tudo.
  - OSSO DE ELITE (170, Lâmina): +30% de dano em elites e jacarés com modificador.
  - AMPULHETA (160, Gelo): os jacarés resistem só metade ao atordoamento, gelo, lentidão e empurrão.
  - ÂNCORA VELHA (180, Fortaleza): +20% de vida máxima da casa.

### Patch notes com nome em cada versão (ainda v0.41)

- Cada versão em `PATCH_NOTES` ganhou um `name`, que aparece em destaque. O `title` antigo virou o resumo embaixo dele.
  - 0.41: A Cheia Transborda
  - 0.40: Lâmina Afiada
  - 0.39: O Pântano Revida
  - 0.38: Madeira Nova
  - 0.37: A Noite na Cabana
  - 0.36: A Serpente

### Correção: crushers invisíveis mordendo a casa (ainda v0.41)

- Na separação entre jacarés, o empurrão é dividido pelo `knockMul` dos dois. O crusher tem `knockMul: 0`, então dois crushers encostados davam 0/0 e a posição deles virava NaN. Eles sumiam da tela, mas a mordida na casa continuava valendo.
- Agora, quando nenhum dos dois recua, cada um anda metade. Testado na NOITE DOS ESMAGADORES: nenhum NaN, e todos aparecem na casa.

### Menu com grama (ainda v0.41)

- O fundo do menu é sempre a Cheia (`pickMenuBiome` devolve 1).
- Grama na parte de baixo (`MENU_GRASS`, `drawMenuGrass`):
  - Sprite em `sprites/interface/grama-menu.png` (250x57), embutido no código.
  - Repete na largura em escala inteira e fica na frente do jacaré e atrás dos botões.
  - Balança de leve (`GRASS_SWAY`): as pontas mexem até 1,6 px do sprite e a base fica parada, em 10 colunas com fases diferentes.
- Botões do menu mais claros (tábua sem escurecer, com um leve clareado) e mais juntos.
- Proporções da imagem de referência (`MENU_LAYOUT`, frações da tela):
  - Logo com até 38% da largura e 32% da altura, em escala de meio em meio, no canto superior esquerdo.
  - Tábuas a 10% da esquerda, com 27% da largura e 8% da altura cada (JOGAR 1,2x), com espaço de 0,8% e começando em 42% da altura.
- A grama ficou mais sutil (`GRASS_SWAY`): 13% da altura, escurecida em 45% (versão pronta guardada em `drawMenuGrass.dark`) e balançando só até 0,8 px.

### Menu: logo, contraste e ícones (ainda v0.41)

- Logo maior e centralizada em cima da coluna de botões (`MENU_LAYOUT.logoW 0.44`, `logoK 1.5` = até 1,5x a largura das tábuas, `logoH 0.37`). Em 1280x720 fica com 512x256.
- Tábuas mais escuras para o texto e os ícones claros se destacarem (JOGAR continua com a borda dourada).
- Ícones novos em pixel art 11x11 de dois tons (`MENU_ICON` + `drawMenuIcon`): play, alvo, livro aberto, cabeça de jacaré, pergaminho e engrenagem, com sombra.
- Ícone com cerca de 60% da altura da tábua e mais espaço até o texto.

## Magia no Pântano: inimigos do Pântano Místico (v0.42)

- Os inimigos do Místico saíram da 0.41 e viraram uma versão própria nas patch notes: v0.42 "Magia no Pântano" (`GAME_VERSION` 0.42).

- O 4º cenário tem inimigos próprios (`MIST_SWAP`), no lugar dos da Queimada. Eles estreiam um a cada 2 waves, em ordem sorteada (`MIST_WAVES`), e o elite entra na 8ª wave do cenário.
- Sprites em `sprites/inimigos/mistico/`, com os quadros já montados (corpo, pés, braço e cajado) e embutidos no código em `MI`.

| Inimigo | Lugar de | Vida | O que faz |
|---|---|---|---|
| Caiman | básico | 230 | anda rápido (105) até a casa e morde forte (25) |
| Big Caiman | tank | 700 | mesma base do crusher (escala 5): corpo, braço da frente e de trás balançando ao andar, braço levantado atrás da cabeça e golpe na casa. Não toma empurrão e por isso não tem quadro de dano; ao morrer cai com o olho em X (os quadros dele, não os do caiman); fraqueza: explosão |
| Ice Caster | rusher | 190 | ronda de longe e atira a cada 2,2-3 s, com a lasca de gelo bem rápida (720 px/s); a lasca de gelo congela o jogador por 1,1 s e depois deixa ele 45% mais lento por 2,2 s. Se o jogador estiver longe, congela a defesa mais próxima por 5 s: besta do telhado, minas, armadilhas, fogueiras e cercas (cerca congelada leva 1,5x de dano) |
| Wizard (verde) | range | 240 | ronda de longe e joga esferas brancas na casa (12), que as cercas seguram; não toma empurrão |
| Transform Caster (marrom) | healer | 200 | não ataca; lança um sol que persegue um wizard (vira Super Lizard, no máximo 2 vivos) ou um caiman (vira Big Caiman). O alvo para por 1,6 s dentro de uma coluna de luz, cresce tremendo e pisca até explodir na forma nova. A porcentagem de vida se mantém |
| Super Lizard (elite) | elite | 1500 | flutua meditando sobre um círculo mágico, com runas girando; lança uma esfera direto na casa (34) que ignora e quebra as cercas em volta; solta presente |

- Montagem dos quadros conferida com o print de referência: pés embaixo do corpo, braço dos magos para a frente na altura da boca e cajado em pé atrás da cabeça.
- Conjuradores vêm em menor número que os tipos que substituem: até 3 ice casters, 4 wizards e 2 transform casters por wave.
- Cada um tem entrada na Jacarepédia (habitat "Místico") e botão no painel dev.

## O Abraço da Serpente: rework da anaconda (v0.42)

Sem versão nova: entra na 0.42 como "Rework na anaconda." Os patch notes de todas as versões ficaram mais curtos (2 a 5 itens cada).

A anaconda, chefona final da Cheia (wave 44), ganhou corpo mais longo, um ataque próprio contra o jogador e uma segunda fase com veneno.

- **Corpo bem mais comprido:** cabeça + 8 partes grandes + 6 pequenas + cauda (antes 4 + 4). Cada parte tem menos vida (1.500 e 1.100 na base), então a vida total ficou parecida. As partes não mostram mais barra de vida; só a barra do chefão.
- **Cauda nova:** os três sprites da cauda vêm de `folha-2.gif` (azul em `cauda-*.png`, roxa em `roxa-cauda-*.png`).
- **Bote que não erra:** o bote persegue o jogador e sempre acerta; só o rolamento escapa. A espera entre botes caiu para 1,1 a 1,8 s. O bote que não prende empurra menos e atordoa por 0,5 s.
- **Abraço (QTE com o mouse):** quando o bote acerta e o abraço não está em recarga (9 a 13 s; o primeiro só depois de 6 s), há 55% de chance de ela se enrolar no jogador. A cabeça gira em volta dele e aparece o painel "CLIQUE!": cada clique do botão esquerdo enche a barra, que desce sozinha cada vez mais rápido. Há 4 s (3,4 s na fase 2).
  - Encheu: o jogador se solta e ela fica **tonta** e parada por 1,8 s.
  - Não deu: **morre esmagado na hora**. O jogo e a música param na hora, e a câmera fecha no jogador. Ela continua se enrolando por 1,5 s (sprite "sendo esmagado"), o sprite vira "esmagado", ela para, e entra o fim de jogo com o título **ESMAGADO**.
- **Sprites do jogador nas mãos dela** (`sprites/jogador/anaconda/`, da `folha.gif`), para Frank, Ricky e Tony: agarrado (2 quadros, durante o QTE), sendo esmagado (2 quadros) e esmagado. Enquanto está enrolado, o jogador fica virado para onde estava (não segue mais a mira) e as voltas da frente da cobra passam por cima dele.
- **Fase 2 pela vida:** quando a vida total chega à metade (não mais pelo número de partes), ela troca de pele, fica roxa, passa a levar **30% menos dano** nas partes e fica **60% mais rápida** (anda, enrola e dá bote mais rápido e faz curvas mais fechadas).
  - Cospe uma bola de veneno teleguiada; o rolamento passa por dentro. Se errar, cospe de novo em pouco tempo.
  - O cuspe que acerta **envenena** e começa o cronômetro de **30 s** fixos.
  - Cada parte destruída devolve 5 s. Cuspe e bote que pegam tiram 6 s.
  - Envenenado, o jogador pisca verde como se estivesse tomando hits e aparece uma caveirinha verde em cima da cabeça (`sprites/efeitos/veneno-caveira.gif`), com bolhas subindo e a borda da tela esverdeando.
  - Zerou: o jogo e a música param, a câmera fecha no jogador, ele fica todo verde, treme cada vez mais e cai de lado. Depois entra o fim de jogo com o título **ENVENENADO**. Caído, o corpo fica parado: sem arma e sem virar com o mouse. A mira some durante a morte e volta quando aparece a tela de fim, para clicar nos botões. Matar a anaconda cura o veneno. Com "casa invencível" no painel dev, o cronômetro só reinicia.
- **Painel dev:** no modo treino, o chefão chamado pelo painel toca a música dele (Anaconda e Nilo: Nilo; Cuca: Cuca; Açu: a do Açu), e o tema volta quando ele morre.
- Testado no navegador com os 3 personagens: botes (8 de 8 acertaram), abraço com e sem cliques, morte esmagado, troca de fase pela vida, resistência maior na fase 2, veneno, morte envenenada e a cauda nova.
- Balanceamento ainda é chute (chance e tempo do abraço, tempo do veneno, resistência da fase 2).

## O Incêndio Final: chefões novos da Queimada (v0.43; nasceu como "Os Reis do Pântano", com 6 chefões)

- Queimada, Místico e Assombrado ganharam chefões próprios no meio e no fim do cenário (`NB_WAVES`, `nbBossFor`). Eles entram no lugar do Açu albino e da Cuca, que continuam só no Pântano. Nas voltas depois do Assombrado, os dois do Assombrado se repetem com +50% de vida e +35% de dano a cada volta (`nbTier`).
- Arte provisória: pixel art gerada no código (`nbCroc` monta o jacaré de lado a partir de medidas e cores em `NB_ART`; tronco, obelisco, lápide e peixe em `NB_PIX`). Dá para trocar pelos sprites de verdade depois.
- Base comum: marcas no chão (`nbMarks`), zonas de fogo e ácido (`nbHaz`), tiros (`nbShots`), ondas (`nbRings`), rachaduras (`nbCracks`). Chefão enterrado, no ar ou submerso fica intangível (`e.untouch`): tiro, explosão e fogo passam por ele. Resistência de 30% (`NB.res`), 130 dentes e um super upgrade no fim, como os outros.
- Painel dev, aba JOGO: um botão de bossfight para cada um. Cada um tem ficha na Jacarepédia, e o Assombrado virou habitat.

| Chefão | Onde | Vida | Luta |
|---|---|---|---|
| Jaré | Queimada, meio (wave 55) | 42.000 | Sprites próprios. Morde a casa e dá bote no jogador. Se enterra e vem por baixo deixando rastro de fogo; sai num círculo marcado com fogo em volta. Campo de cinzas: montes falsos em volta do jogador (veja abaixo). Furioso: 3 saídas seguidas e mais montes. |
| Gavial Armado | Queimada, fim (wave 66) | 36.000 | Sprites próprios. O mais rápido do jogo: corre entre pontos de tiro, esquiva dos tiros rolando e atira na casa com revólver, uzi ou duas armas. Aos 66% saca a escopeta; aos 33% fica furioso e só usa escopeta. Golpe nos tiros dele: destrói, reflete ou explode. Tiro devolvido o deixa VULNERÁVEL. Katana de perto e agarrão com QTE de ritmo (veja abaixo). |
| Crocodilo Australiano | Místico, meio (wave 77) | 52.000 | Dá saltos com marca no chão, 2 seguidos (3 furioso), que esmagam cercas e atordoam. Emboscada: vira um tronco entre 4 a 6 troncos falsos chegando na casa. O verdadeiro solta bolhas e pisca o olho. Atire nele para ACHAR (fica tonto). Se ninguém achar em 7,5 s, ele morde a casa (80). |
| Caiman Rei | Místico, fim (wave 88) | 66.000 | Coroa e capa. Três obeliscos (5.200 de vida cada) deixam ele imune; furioso, os obeliscos voltam. Decretos reais: AJOELHEM (você fica lento), GUARDA REAL (4 caimans e 1 big caiman) e ESPELHO (por 3 s os tiros nele voltam em você). O cetro varre até a casa (36), mas a primeira cerca no caminho segura o raio e quebra. Também solta uma onda real. |
| Bebezinho e os Manos | Assombrado, meio (wave 99) | 14.000 + 20.000 + 15.000 + 15.000 | Grandão (morde a casa e investe em linha), Cuspidor (ácido em arco, que deixa poças) e Ligeiro (bote no jogador e foge). O bebê não leva dano enquanto houver mano ou lápide: tiro nele enche a MANHA. O choro atordoa e deixa os manos furiosos (+40% de velocidade, +30% de dano). Mano caído vira lápide: quebre antes que o bebê chegue e traga o mano de volta como fantasma (metade da vida). Sozinho, o bebê foge e chora mais vezes. |
| Purussaurus | Assombrado, fim (wave 110), chefão final | 115.000 | Gigante. Pisão com onda e 4 rachaduras (uma na sua direção), que quebram cercas e passam por baixo da casa. Também morde na frente e dá cauda atrás. Na metade, a carne queima e ele vira FÓSSIL VIVO, com esqueleto verde: inspira puxando você (tiro na boca aberta leva 3x; se chegar na boca, ele cospe você), sopra fogo fantasma em cone e faz chover ossos em você e na casa. |

- Testado no navegador com cada chefão: ciclos de ataque, intangibilidade, tontura, decretos, revive pelas lápides, fase de fóssil, fim da luta com o super upgrade, Jacarepédia e botões do painel dev. Sem erros no console.
- A vida e o dano são o primeiro chute. Sem defesa nenhuma, o Rei (antes do ajuste do cetro) e a família derrubaram a casa base (200) em uns 40 s. Vale jogar e ajustar.

## Jaré com sprites e luta nova (v0.43)

- Sprites de `sprites/boss/jare/folha.gif` (atualizada; 4 quadros cada): andando, mordendo, cavando, mordendo das cinzas, agarrando das cinzas, tonto, saindo das cinzas e morto. Também o monte de cinzas com e sem olhos, o buraco por onde ele entra e sai, e fogo pequeno e grande.
- **Túnel mais frequente:** ele entra na terra a cada 3,5 a 5 s (furioso, 2,5 a 3,5 s). Enterrado, deixa fogo pequeno pelo caminho (queima por 3,2 s). A saída tem 10 focos de fogo grande.
- **Fogo que espalha:** cada foco do Jaré acende mais 2 em volta depois de 0,7 s, por até 2 gerações (no máximo 45 focos ao mesmo tempo).
- **Fogo queima a casa:** foco do Jaré em cima da casa tira 6 de vida a cada 0,5 s (um tique por vez, por mais focos que tenha).
- **Caçada** (novo): metade das vezes que entra na terra (60% furioso), em vez do túnel de fogo ele corre por baixo da terra até o jogador (520 px/s, até 2,6 s). Chegando perto, o monte incha e marca um círculo por 0,4 s e abocanha: se o jogador ainda estiver dentro, é agarrado (QTE). Se errar, ele sai da terra.
- **Transições:** ao entrar, ele cava (4 quadros em 0,9 s) e o monte cresce por cima, com som e tremor. Enterrado, a terra ronca e treme. Antes de sair, o monte incha e a tela treme cada vez mais; ao sair, o monte afunda, fica o buraco e toca o "saindo das cinzas".
- **Campo de cinzas** (a cada 9 a 12 s; furioso, 6,5 a 8,5 s): ele some e 4 montes brotam longe do jogador (6 furioso), a uns 450 a 700 px, um de cada vez, crescendo do chão com poeira, som e tremor. Depois se arrastam até ele. **O monte com olhos é sempre o Jaré.** Acertar um monte falso faz ele explodir em cinza e sair um toasted. Os que sobram afundam devagar quando o campo acaba (11 s).
- **Desenterrado:** acertar o monte certo (tiro ou golpe; enterrado ou caçando, só golpe) ou escapar do agarrão faz ele cavar rápido até um dos 4 cantos do mapa (sorteado, longe de onde estava), sair da pilha virado para o meio e ficar tonto por 4,5 s.
- **Mordida das cinzas:** no campo, o monte dele marca um círculo, avança por baixo e morde. Alcance maior: começa a até 580 px, avança a 600 px/s e pega num raio de 230 px.
- **Agarrão:** a mordida pega o jogador com 80% de chance (92% furioso). Se não pegar, atordoa o jogador por 1,1 s. O jogador aparece preso na boca com o sprite do personagem certo (`agarrado.png`: Ricky azul, Tony vermelho, Frank verde). QTE mais tranquilo: **3 golpes com o botão direito** em 3,4 s, um depois do outro (clicar no meio do golpe não conta). Deu certo: o Jaré leva 900 de dano e sai tonto. Não deu: **engolido**, igual ao crocodilo (fim de jogo).
- Testado no navegador: campo de cinzas, monte falso soltando jacaré, monte certo desenterrando, agarrão com 3 golpes e engolido. Depois: montes nascendo longe, saída para o lado, mordida que atordoa, fogo espalhando e as transições. Sem erros no console.
- Rodada 3, testada no navegador: caçada agarrando, fuga até o canto e tonto por 4,5 s, monte falso soltando toasted, alcance da mordida e fogo tirando vida da casa. Sem erros.

## Tony mais forte, Cuca vencível com revólver e elites sem resistência (v0.43)

- **Tony:** voltam os buffs que tinham sido revertidos. Velocidade 0,92 (era 0,86), fôlego 0,85 (era 0,7) e a Besta Interior volta a cada 5 waves (eram 7). O revólver com 27 de dano e o machado mais rápido continuam.
- **Cuca com o Tony:** na 1ª fase ela só leva dano tonta, e para atordoar é preciso golpear durante a magia verde ou quebrar o caldeirão (750) durante qualquer magia. O revólver tirava uns 280 do caldeirão por magia, então o Tony dependia de chegar perto dela a tempo. Agora o revólver acerta o caldeirão com 3,5x: 8 tiros quebram (cerca de 2,5 s, a magia dura 3,2 s).
- **Elites:** saiu a última resistência deles, os +10% de resistência a controle (só valia da Queimada em diante). A resistência a dano já tinha saído na v0.40.
- Testado no navegador: 8 tiros de revólver quebram o caldeirão nas magias roxa e verde; sem erros.

## Rework do Gavial: Gavial Armado, chefão final da Queimada (v0.43)

- **Lugar:** o Gavial agora fecha a Queimada (wave 66) e o Crocodilo Australiano foi para o meio do Místico (wave 77), no lugar dele (`NB_WAVES`). A música de chefão final foi junto com o Gavial.
- **Sprites:** `sprites/boss/gavial/` recortados da folha 377 (`folha.gif`): andar, esquiva, guarda, katana, corte, tonto, morto, rindo com cada personagem na mão (Ricky, Tony, Frank), armas com a mão (uzi, revólver, escopeta) e os 3 tiros redondos. O corpo não tem braço: a arma é desenhada com a mão no peito (`GV_HAND`). As lagoas e os peixes saíram.
- **Vida e velocidade:** 36.000 de vida (era 56.000). Corre a 430 px/s (560 furioso), o mais rápido do jogo.
- **Tiros:** para longe da casa e do jogador, mira com um laser vermelho e dispara na casa. Revólver: 3 tiros precisos de 12. Uzi: 8 tiros rápidos de 4, espalhados. Pode vir com uma arma, duas uzis, dois revólveres ou uma de cada (as mãos se alternam). Os tiros também acertam o jogador e as cercas no caminho.
- **Escopeta:** aos 66% entra no sorteio. Atira cartuchos que abrem em 7 chumbos de 7 perto do alvo (o jogador, se estiver a menos de 520 px; senão a casa). Aos 33% fica furioso: mais rápido, esquiva mais e só usa escopeta (3 cartuchos por rajada).
- **Esquiva:** vê o tiro chegando (240 px, na direção dele) e rola para o lado em 0,3 s, intocável. 80% de chance, a cada 0,8 s (0,55 s furioso). Golpe corpo a corpo não é esquivado.
- **Golpe nos tiros (a mecânica da luta):** o golpe do jogador destrói tiro de uzi e chumbo, **reflete** tiro de revólver e **explode** o cartucho da escopeta (a explosão também machuca os jacarés em volta). O tiro refletido ou os chumbos da explosão voltam teleguiados nele: 900 de dano (1.350 da explosão) e **VULNERÁVEL** por 3 s (2,3 s furioso), levando o dobro.
- **Katana:** se o jogador chega a 190 px, ele prepara (0,28 s), corta na frente (tira 1 coração e empurra, quebra cerca) e corre para longe.
- **Agarrão:** a cada 15 a 19 s marca uma linha até o jogador e dá um bote rápido. Se pegar, segura o jogador na mão e ri da cara dele. Botões descem em 3 trilhas: **A** (amarelo), **W** (azul) e **D** (vermelho); também valem as setas. Aperte a tecla certa quando o botão chega na linha. Acertar 4 de 6 (5 de 8 furioso): escapa e ele fica vulnerável. Errar demais: corte de katana, 1 coração e ele foge.
- Testado no navegador: rajadas com todas as combinações de arma, esquivas (21 de 60 tiros de escopeta), reflexo e explosão deixando ele vulnerável, katana, agarrão escapando e falhando, fases de 66% e 33%, morte e o desenho de cada estado. Sem erros no console.

### Rodada 2: cutscenes, armas, tiros e impacto (v0.43)

- **Cutscene do Jaré:** a câmera fecha onde ele vai sair e o chão treme cada vez mais por 1,6 s, com ronco, baques, brasas subindo e o monte com olhos inchando. Depois ele **explode da terra**: clarão, tela branca, pedras e cinza voando, 4 anéis de choque, 7 focos de fogo em volta (não espalham), rugido e o nome na tela. A luta começa aos 3,9 s; até lá ele é intocável.
- **Cutscene do Gavial:** a câmera fecha, riscos de vento cortam a tela, ele dá um **dash** de fora do mapa (uns 2.400 px/s, com rastro azul), **desliza** com a katana em guarda soltando faísca dos pés e **corta o ar**: risco branco atravessando a tela, clarão e congelada rápida. Depois guarda a katana, saca revólver e uzi girando na mão e ri. A luta começa aos 3 s.
- **Corrida mais suave:** inclina para a frente, balança subindo e descendo, e as mãos (`mao-1/2.png`, folha 378) balançam na corrida. Mão sem arma vira um punho fechado; no bote do agarrão ele vai de soco na frente. Rastro azul na esquiva, no bote, na fuga depois do corte e na cutscene.
- **Armas giram como as do jogador:** cada arma aponta para a casa o tempo todo (ou para o alvo da rajada), virando por cima quando o alvo fica do outro lado. As duas armas ficam na frente do corpo, sempre visíveis. Coice no tiro, quadro de tiro da folha (`*-2.png`) e bomba da escopeta com tchac-tchac e cartucho vermelho caindo. Troca de arma gira as armas na mão.
- **Tiros redondos** (`tiro-azul/amarelo/vermelho.png`): uzi azul, revólver amarelo, escopeta vermelho (cartucho grande pulsando, chumbo pequeno). Todos com brilho e rastro. **Revólver e cartucho têm um anel branco piscando**: são os que dá para rebater. O tiro rebatido volta dourado, maior e com rastro longo. Os tiros ficaram um pouco mais lentos para dar tempo de golpear: revólver 660 (era 820), uzi 850 (era 1.050), cartucho 480 (era 560).
- **Impacto:** clarão na boca do cano, fumaça e cápsula caindo a cada tiro; tremor maior no revólver e na escopeta. Rebater toca um TING metálico, solta faíscas e congela o tempo por um instante (mais forte ao refletir ou explodir). Tiro devolvido acertando: clarão, anéis, congelada e tremor forte. Tiros na casa e nas cercas soltam lascas. Katana com risco branco, faíscas e congelada quando acerta. Troca de fase com clarão e anéis.
- **Sons novos:** revólver e uzi do Gavial, bomba da escopeta, cartucho abrindo, TING do rebate, tiro devolvido, katana saindo da bainha, deslize, deslocamento rápido, acerto e erro no QTE e o tremor do Jaré.
- **QTE do agarrão:** os sprites redondos agora são os tiros. O QTE usa teclas desenhadas (A verde, W vermelha, D amarela) com a letra, piscando branco quando estão na hora. **Acerto:** "PERFEITO!" ou "BOA!", anel e faíscas na cor da tecla, nota musical subindo a cada acerto, gomo verde na barra de fuga, tremor e o Gavial treme. **Erro:** X vermelho, "ERROU!", tela vermelha, painel chacoalhando, buzina grave e ele ri. Combo aparece a partir de 2 acertos. **Escapar:** clarão, anéis, explosão de faíscas e congelada. **Falhar:** corte vermelho na tela.
- **Chefão não mata:** golpe de chefão (qualquer um, inclusive os antigos) com o jogador no último coração não tira o coração; aparece "POR UM FIO!". O jogador só morre por QTE perdido (agarrão do Gavial), veneno da Anaconda ou ser engolido (Crocodilo do Nilo e Jaré).
- Testado no navegador: cutscene do Gavial (dash, deslize, corte e saque das armas) e do Jaré (tremor, erupção e rugido), as duas armas girando para a casa, rajada com tiros redondos, rebate do revólver (630 de dano e tonto), explosão do cartucho (945 e tonto), uzi destruída, QTE com acerto e erro, golpe de chefão com 1 coração (não morre) e QTE perdido com 1 coração (morre). Sem erros no console. Não joguei uma luta inteira na mão.

### Rodada 3: Jaré mais agressivo, Gavial de longe e QTE fatal (v0.43)

- **Jaré, monte só leva golpe:** no campo de cinzas, tiro não acerta mais o monte certo nem os falsos; só golpe corpo a corpo (antes tiro valia no campo).
- **Jaré, menos tonto:** desenterrado por golpe no monte, fica tonto 2,5 s (era 4,5).
- **Jaré, ataques mais rápidos e maiores:** anda a 175 (235 furioso; era 150/205). Mordida: começa a 340 px, pega a 210, preparo 0,3 s (era 300/170/0,4). Túnel: 560 px/s, marca 0,6 s, círculo 170, fogo 65 (era 440/0,8/135/50). Caçada: 650 px/s, preparo 0,3 s, raio 155 (era 520/0,4/125). Mordida das cinzas: começa a 650 px, preparo 0,45 s, avança a 800 px/s e pega num raio de 280 (era 580/0,6/600/230); montes se arrastam a 150 (era 120).
- **Gavial atira de longe:** os pontos de tiro ficam a 760 a 1.050 px da casa (eram 460 a 720) e no mínimo a 620 px da borda dela. O caminho até lá evita passar por cima da casa. Se demorar e acabar perto da casa, ele não atira: procura outro ponto.
- **Bote do agarrão:** mais rápido (1.800 px/s, era 1.100; preparo 0,45 s, era 0,55) e atravessa a casa em vez de travar nela (também na esquiva).
- **Fase 2 (66%), dois olhos:** anda com os dois olhos abertos (`dois-olhos-1..4.png`, folha 379). Tiro refletido que acerta mostra o sprite de acertado (`acertado-1..4.png`, folha 380) por 0,8 s antes do tonto. Ícone da barra: `icone-1.png` (um olho) e `icone-2.png` (dois olhos, a partir da fase 2), das imagens 381 e 382.
- **QTE:** teclas A verde, W vermelha e D amarela. Fase 1: 4 acertos para escapar, 3 erros perde (6 teclas). **Fase 2 em diante: 8 acertos, 6 erros perde** (13 teclas), mais rápido: teclas a cada 0,4 s (0,34 s furioso; era 0,55) e caindo em 0,8 s (era 1,1).
- **Perder o QTE é fatal:** a câmera fecha, ele ri da cara do jogador por 1,4 s com o personagem na mão ("HAHAHA!", tremor), solta o jogador na frente, saca a katana e o **fatia**: risco vermelho na tela, clarão, sangue e congelada. Fim de jogo com o título "FATIADO".
- Testado no navegador: pontos de tiro (14 rajadas, a mais perto a 637 px da casa), bote atravessando a casa e agarrando, QTE da fase 2 (8 de 13, perde com 6 erros), risada e corte até o fim de jogo, sprites novos carregando, monte do Jaré imune a tiro e desenterrando com golpe. Sem erros no console.

### Rodada 4: reflexos, katana, câmera e camadas (v0.43)

- **Reflexo:** cada tiro refletido que acerta tira 900 (1.350 do cartucho) e faz ele sentir dor rápido (sprite de acertado por 0,35 s), perdendo a rajada que estava dando. **No 3º reflexo** ele fica VULNERÁVEL por pouco tempo: 2 s (1,6 s furioso; antes eram 3 s / 2,3 s a cada reflexo). A barra mostra "REFLEXOS 1/3".
- **Katana sem 4 braços:** no golpe ele usa o corpo sem braço e a katana nova (`katana-limpa.png`, imagem 384, com as duas mãos no cabo) girando no peito: erguida atrás da cabeça no preparo, desce para a frente no corte com um arco branco atrás da lâmina. Vale para o corte normal, a cutscene de chegada e o corte que fatia o jogador.
- **Por cima do cenário:** o Gavial é desenhado depois de árvores, mato, objetos e a casa. O jogador continua na frente dele quando está mais abaixo na tela.
- **Câmera em luta de chefão:** enquadra o jogador e o chefão juntos (meio do caminho entre os dois, com metade do avanço da mira) e afasta o zoom até 70% para caber os dois. O jogador nunca sai da tela (margem de 170 px). Vale para os chefões novos (Jaré, Gavial, Australiano, Caiman Rei, Bebezinho, Purussauro); fica de fora durante cutscenes e na morte.
- Testado no navegador: dois reflexos dão dor e o 3º atordoa 2 s; katana no preparo e no golpe; Gavial por cima das árvores; zoom afastando com o chefão longe. Sem erros no console.

## O Incêndio Final: músicas, fogo e eventos (v0.43)
O patch v0.43 passa a se chamar **O Incêndio Final**. Ele só traz os 2 chefões da Queimada (Jaré e Gavial Armado).
- **4 chefões fora deste patch:** Australiano, Caiman Rei, Bebezinho e Purussauro ficam na lista `NB_OFF`. O código continua lá, mas as waves deles voltam para os chefões antigos (Açu / Nilo / Cuca / Anaconda, como antes da v0.43). Saíram também da Jacarepédia (as linhas estão comentadas) e do botão de bossfight do painel dev na horda. No treino ainda dá para chamar todos.
- **Músicas da Queimada** (`musica/`):
  - De dia: `burned-patrol.mp3` e `hot-air-croc.mp3`.
  - De noite: `fire-in-the-swamp.mp3` e `summer-evening.mp3`.
  - Elas revezam igual às da Cheia (`cycle3`).
  - Jaré e Gavial lutam ao som de `burned-chief.mp3`.
- **Queimada mais leve:** constante `QUEIMA_EASY`. A horda tem 10% menos jacarés e no máximo 7 blades por wave. Os inimigos têm 12% menos vida, mordem 15% mais fraco e andam 5% mais devagar.
- **Chefões da Queimada mais duros:** Jaré e Gavial têm resistência própria `res: 0.55` (era 0,7 para todos), o que dá uns 27% a mais de vida efetiva.
- **Fogo novo:** 2 chamas recortadas da imagem 385, `sprites/cenario/fogo-p-1..4.png` (pequena) e `fogo-g-1..4.png` (grande), com 4 quadros cada.
  - As árvores pegando fogo misturam as duas chamas.
  - Têm brilho alaranjado por trás e soltam faíscas que sobem (mais à noite).
  - À noite cada árvore em chamas abre a escuridão em volta (~290 px) e pinta tudo de laranja (~330 px), piscando como fogo de verdade.
  - De noite a Queimada acende árvores com mais frequência (a cada 2 a 4 s) e por mais tempo.
- **5 eventos novos na Cheia:**
  - **NINHADA:** crocs-mãe soltam 2 filhotes rápidos ao morrer.
  - **SANGUESSUGAS:** cada mordida na casa cura quem mordeu (3x o dano).
  - **TEMPESTADE:** chove a wave toda e cai um raio a cada 1,6 a 3 s, em você, na casa ou nos jacarés.
  - **LODO VIVO:** quem fica 2 s sem levar dano se cura 7% da vida por segundo.
  - **MARÉ ALTA:** crocs submersos, quase invisíveis (só as ondinhas) até chegarem perto da clareira; aparecem rapidinho quando levam tiro.
- **5 eventos novos na Queimada:**
  - **FÊNIX:** toasteds renascem uma vez com metade da vida.
  - **CHUVA DE BRASAS:** bolas de fogo caem com marca no chão. Miram você, os jacarés ou a clareira e queimam quem estiver embaixo (a casa também).
  - **COMBUSTÃO:** explodem ao morrer. Ferem você e a casa se estiverem perto.
  - **FÚRIA DO FOGO:** abaixo de 50% de vida ficam 60% mais rápidos e mordem 30% mais forte.
  - **COURO DE CARVÃO:** uma casca de 60% da vida segura o dano. O golpe quebra a casca 3x mais rápido e o jacaré fica escuro até ela quebrar.
- Cada evento novo tem um tom de tela próprio.
- Testado no navegador:
  - O fogo e a luz da queimada à noite, e a chuva de brasas na tela.
  - As 10 mecânicas: renascer, filhotes, explosão ferindo o jogador, casca quebrando no golpe, fúria, cura do lodo, cura da sanguessuga, transparência da maré alta e brasas caindo.
  - `nbBossFor` só devolve Jaré e Gavial.
  - Sem erros no console. O localStorage foi restaurado.

## Brasa Apagada: correções e ajustes (dentro da v0.43)

- **FPS dos eventos:** o Couro de Carvão escurecia cada jacaré com `ctx.filter`, que é muito lento com muitos inimigos (caía para 3 FPS). Agora ele usa a mesma sobreposição com `tintOf` do `e.hot`. A Maré Alta ficou só com a transparência.
- **Maldição da munição:** o Bill só jogava a caixa quando a luta começava, uns 10 s depois. Agora `updateBillSupply` também roda no intervalo e a maldição zera a espera (`supply.cool`).
- **Curar casa com a vida cheia:** a vida da casa ficava fracionada (263,99 de 264) e o serviço continuava liberado. Agora só libera com pelo menos 1 de vida faltando.
- **Grama verde na Queimada:** a chave do cache de quadros dos tufos juntava o id da imagem com a inclinação sem separador (`k1`+`12` = `k11`+`2`). Um tufo da Queimada podia pegar o quadro verde guardado de outro cenário. A chave agora tem separador.
- **Queimada:** um inimigo novo a cada 3 waves (3, 6, 9 e 12 que o jogador vê).
- **Elite da Cheia (crusher):** volta a receber 8% menos dano (`BOSS_RES.cheiaElite`). Os outros elites continuam sem resistência extra.
- **Lâmina:** sem o giro ao segurar o botão com recarga baixa (`spinMode` desligado). Segurar o botão só repete o golpe. O Redemoinho continua.
- **Range:** sem fraqueza a golpe (fraqueza: CORTE AS BALAS). O golpe corta as balas inimigas no arco (`cutEnemyShots`), cada uma vira duas metades.
  - Cada bala cortada ganha um risco diagonal branco (`gslash` no `nbFx`), um clarão pequeno, uma congelada de 0,045 s e um tremor leve.
  - Som próprio (`sfx.bulletCut`): chiado da lâmina, TING agudo (mais agudo com mais balas) e um estalo.
- **Loja:**
  - Ao abrir, vai direto para a aba com item novo (fora as relíquias, que mudam toda visita) e o Bill diz o que chegou.
  - O item novo ganha moldura dourada pulsando.
  - A aba mostra quantos itens novos tem ("3 NOVOS!").
- Testado no navegador:
  - 34 jacarés com casca: 2,4 ms por quadro.
  - Corte de bala, caixa do Bill no intervalo, curar casa com a vida fracionada, estreias da Queimada e a loja com item novo.
  - O localStorage foi restaurado.

## Paliçada: cerca nova e castores carpinteiros (dentro da v0.43)

- **Cerca com textura nova** (`sprites/cenario/cerca-nova/`): o mesmo formato de antes, só a textura mudou.
  - Mesma quantidade de cercas (16 no nível 1), uma peça por célula.
  - O trilho continua esticado até a cerca da direita.
  - Peças: `lados` na fileira e `lisa` na coluna.
  - Estilos: madeira nos níveis 1 a 3 e `pregos` nos níveis 4 e 5. O muro de pedra foi tirado.
  - Melhorar a cerca agora enche a vida de todas, inclusive das que ficaram fora do anel novo.
- **Nível 5 da cerca:** 720 dentes (antes 470) e 240 de vida por cerca (antes 200). O item da loja avisa "PREGOS NA CERCA" no nível 4. O ícone da loja é o de sempre.
- Patch notes: tudo isso entrou na lista da 0.43 (sem patch novo; `GAME_VERSION` continua 0.43).
- **Upgrades de fim de jogo (`LATE_UP`):**

  | Upgrade | % por nível | Preço |
  |---|---|---|
  | Bala de Prata | 5% (era 8%) | 140 + 70/nível (era 90 + 45) |
  | Aço de Forja | 6% (era 10%) | 140 + 70/nível (era 90 + 45) |
  | Ponta Perfurante | 8% (era 12%) | 180 + 110/nível (era 120 + 70) |

- **Ícones novos** (`sprites/itens/`): `bala-prata.png`, `ponta-perfurante.png`, `aco-forja.png`, `castor-capacete.png` (Carpinteiro) e `tabuas.png` (Parede Dupla).
- **Carpinteiro:** um castor (`sprites/itens/castor.png`) por nível, até 3.
  - Os castores chegam no começo da wave.
  - Com a casa ferida, cada um vai para um posto em volta dela e cura 1,5% da vida por segundo.
  - Com a casa cheia, consertam a cerca mais ferida.
  - Cada castor tem um limite de 10% da vida da casa por wave.
  - Mostram o "+N" curado e soltam serragem. Quando a wave acaba, eles somem.
- Testado no navegador:
  - Cerca nos níveis 1 a 5 no formato antigo, com a textura nova.
  - Castores curando a casa.
  - Ícones na loja.
  - Sem erros novos no console. O localStorage foi restaurado.

## v0.44 A Jacarélandia

Patch novo, todo sobre a cidade dos jacarés. Os detalhes de cada parte estão nas seções logo abaixo.

- O menu virou a Jacarélandia: os 3 jacarés na fogueira, e JOGAR abre a escolha de personagem no tronco.
- A cidade é andável: casa, Jacarépedia no livro, quadro de missões, Velho Bill com a carroça, lampiões e luz nos cantos escuros.
- Metaprogressão individual salva no banco (`supabase/progresso.sql`). A primeira partida vai direto para casa, e depois a cidade cresce com o que você faz:
  - as compras na carroça aparecem na cidade (filhote, primo Antony, castores);
  - a mesa tem 18 conquistas;
  - a caixa do crânio libera o Boss Run, que tem uma tela própria de vitória.
- Uma cutscene curta mostra cada coisa nova uma vez só, com o Bill comentando.
- No fim de jogo, os botões viraram JACARÉLANDIA e MENU PRINCIPAL.

## Jacarélandia: botão Jogar e escolha de personagem na fogueira (v0.44)

- **Botão Jogar:** toca um SFX de impacto (`sfx.impact`: puxada de ar + estrondo grave com cauda). A música do menu corta na hora.
  - Transição nova (`kind: 'jland'`, `drawJland`): duas placas batem no meio da tela, um clarão e a tela treme.
  - Aparece **JACARÉLANDIA** grande no preto. Depois as placas abrem já no cenário novo.
- **Escolha de personagem refeita** (substitui os cartões lado a lado):
  - Cenário próprio, não é a clareira da casa: mata do pântano à noite, com a textura do chão do jogo (sem as manchas das árvores), árvores e moitas do jogo nas bordas, vaga-lumes e um laguinho em pixel art com vitórias-régias. Atrás fica a cabana, sem as placas de metal (variação 0 da casa).
  - Fica no lugar do mundo enquanto se escolhe (`drawCampWorld`, chão montado uma vez e guardado como imagem). Os três ficam centralizados em volta da fogueira, com um leve zoom out.
  - Sprites novos `sprites/jogador/sentados.gif` (quadros em `sentados-1.png` sentado e `sentados-2.png` em pé). Quem está em foco levanta com um pulinho, e os outros ficam sentados e no escuro. Ricky à esquerda, Frank atrás da fogueira e Tony à direita.
  - Sempre começa no Frank Jaré.
  - Retrato bem grande à direita (cerca de 70% da altura da tela, limitado a 55% da largura, para não cobrir os jacarés em telas 4:3).
  - O nome fica embaixo do retrato, colado na faixa, estilizado (inclinado, contorno grosso, degradê na cor do personagem, traço fino embaixo).
  - Arma, melee e poder ficam numa coluna à esquerda, de cima para baixo, com ícones e nomes grandes.
  - Faixa preta embaixo. Banners discretos, todos iguais, com um close no rosto do sprite. As setinhas ◀ ▶, ← → ou A/D trocam o foco.
  - Clicar num banner ou num jacaré foca nele. Clicar de novo, COMEÇAR ou ENTER começa: a tela escurece e entra a abertura normal.
  - **ESC ou TAB** voltam ao menu com um fade simples (`campBack`).
    - Antes o jogo prendia o mouse nessa tela; o ESC soltava, pausava sem tela de pausa e travava, e o TAB abria o inventário.
    - Agora o mouse fica solto, o P não pausa e o HUD fica escondido.
- **Música:** `musica/the-longest-night.mp3` (The Longest Night). Toca só na Jacarélandia e some ao começar.
- **Desempenho:** nada de `ctx.filter` (só ele custava centenas de ms por quadro). Os sprites escurecidos e a sombra do retrato ficam em cache como `<img>` (`bakeOf`, `campDim`; o nome `darkOf` já existia no jogo), porque desenhar um canvas ou ImageBitmap a cada quadro custava ~25 ms aqui. Na medição, a tela custa cerca de metade de um quadro normal de jogo.
- Testado no navegador em 1600x900, 1920x892 e 1024x768: transição, trocas de foco (levanta e senta), ESC e TAB voltando ao menu, P sem pausar, ENTER começando com a arma certa. A cena custa menos que um quadro normal de jogo. Sem erros novos no console.

## Balanço geral (dentro da v0.43)

Medido com o bot de simulação (27 partidas com escopeta, uzi e revólveres e as três armas brancas; o jogador do bot fica imortal para medir só a pressão na casa, e os chefões são pulados porque o bot não sabe lutar com eles) e com o ranking real (só leitura).

- **O que os dados mostraram:**
  - Todas as partidas do bot que passavam do Pântano morriam nas waves 23 a 26, logo no começo da Cheia. A virada de cenário triplicava a vida total de cada wave: o Croc tinha 110 de vida contra 50 do básico, e a Cheia ainda somava +12% de jacarés e +15% de vida.
  - No ranking, uma das 13 partidas terminou na wave 25, no começo da Cheia. Outras quatro terminaram nos chefões Açu e Cuca, mas os chefões ficaram como estavam, exceto a Cuca, que ganhou vida por estar fácil.
  - Quem jogava sem levar dano até a wave 9 recebia 2 elites de uma vez na wave 10, a estreia deles (reforço da dificuldade adaptativa). A casa caía numa wave só.
  - A bala do Range era a 2ª maior fonte de dano na casa no Pântano.
- **Mudanças:**

  | O quê | Antes | Agora |
  |---|---|---|
  | Croc (Cheia): vida / velocidade / mordida | 110 / 86 / 8 | 85 / 80 / 7 |
  | Cheia: horda / vida extra | +12% / +15% | normal / +8% |
  | Jacaré Açu (1º chefão) | 11000 de vida | 11000 (sem mudança) |
  | Cuca (fim do Pântano) | 9000 de vida | 10000 (estava fácil) |
  | Bala do Range na casa | 6 | 5 (agora dá para cortar as balas no golpe) |
  | Cercado nível 5 | 720 dentes | 600 |
  | Elite na estreia (wave 10) | até 3 com a adaptativa | 1; o reforço adaptativo vale a partir da wave 16 |

- O Croc e a Cheia ficaram no meio-termo (85 de vida e +8%), para a Cheia continuar exigente.
- Com números um pouco mais leves (Croc com 75 de vida e Cheia com +5%), as partidas do bot que chegavam à Cheia iam de 3 a 8 waves mais longe. O Shielded passou a ser o maior matador lá, mas o bot só atira de frente e um jogador consegue pegar ele por trás.
- **O que não mudou:** Queimada (já aliviada na 0.43), economia de dentes e cartas. O bot morre com centenas de dentes sobrando, mas ele não compra como um jogador, então esse número não diz muito.
- Patch notes: entrou um item "Balanço geral" na 0.43 (sem patch novo; `GAME_VERSION` continua 0.43).
- Testado no navegador: os valores novos carregam, o Açu nasce com 11000 e a Cuca com 10000, a sintaxe está ok e o localStorage não foi tocado.

## Jacarélandia andável: o mapa da cidade (v0.44)

- Depois de escolher o jacaré (ENTER, ESCOLHER ou clicar de novo nele), ele levanta do tronco e você anda com ele pelo cenário da Jacarélandia (WASD ou setas, Shift anda mais rápido). O tronco dele fica vazio e os outros dois continuam sentados na fogueira.
  - O jogador é o sprite de verdade do jogo (`drawPlayer`), desenhado nos px do cenário. A câmera segue o jacaré e para nas bordas do chão.
  - Trilhas de terra da fogueira até cada ponto, árvores em volta das bordas, moitas, vaga-lumes e colisão com fogueira, troncos, cabana, lago, árvores, cerca, carroça e os sprites dos pontos (`hubSolids`, `hubCollide`). Só entra no quadro o que aparece na tela.
- **Pontos de interesse:** ao chegar perto, o ponto ganha um **contorno branco** (sem aviso "aperte E"); E ou clique interage.
  - **Casa:** um pouco mais afastada da fogueira. Embaixo da porta, um texto sutil "entre em casa para começar". Entrar escurece e começa a partida.
  - **Quadro de missões:** à esquerda da fogueira (sprite `sprites/cenario/jacarelandia/pontos.gif`, quadro da direita). Abre uma modal de quadro rústico (tábuas, pregos, bilhete com tachinha) dizendo que não há missões no momento. ESC, E ou clique fecha.
  - **Velho Bill:** à direita, com a carroça e um lampião, agora em 70% do tamanho (na escala dos jacarés). CONVERSAR mostra uma fala por vez; se você se afastar, ele para de falar.
  - **Jacarepédia:** estante com o livro aberto (mesmo gif, quadro da esquerda) no canto de cima à direita, fora da primeira vista. Abre a Jacarepédia por cima do cenário; ESC fecha.
  - **Campo de treino:** ao lado da Jacarepédia, no canto de cima à direita. Só enfeite: cerca baixa, chão batido mais claro e dois espantalhos.
- O gif dos pontos tem 2 quadros (normal e com contorno); a casa e a carroça usam um contorno branco gerado do próprio sprite.
- **Ajustes (rodada 3):**
  - Sair da aba ou da janela na Jacarélandia não pausa mais (antes pausava sem tela de pausa e travava controles e música, como um ESC).
  - Bill e carroça voltaram ao tamanho do jogo.
  - O jacaré anda virado para cima, para baixo e para os lados como no jogo (a abertura em espera forçava o sprite de lado, o que também deixava as pernas erradas).
  - Mãozinhas novas (`sprites/jogador/maos.gif`, uma por jacaré) na altura do peito, balançando com a passada: de lado uma na frente e outra atrás (mais escura); de frente e de costas uma de cada lado.
  - Sem a legenda de controles embaixo: ao chegar perto de um ponto aparece um "E" pequeno e discreto em cima dele, junto com o contorno branco.
  - 7 poças rasas espalhadas pelo chão: dá para entrar nelas como nas do jogo (mais devagar, o jacaré afunda um pouco, espirra água e faz ondinhas, com os sons de água).
- **Ajustes (rodada 4):**
  - Movimento igual ao do jogo: mesma velocidade, SHIFT corre a 1,6x com poeirinha nos pés (na cidade a corrida não gasta fôlego).
  - O jacaré olha para onde o mouse está (lado, cima ou baixo), como na partida, independente da direção em que anda.
  - Mãozinhas mais baixas, na altura das mãos do jogo (barriga), em vez do peito.
- ESC andando volta para a escolha do jacaré; ESC na escolha volta ao menu. TAB não abre nada aqui.
- Testado no navegador (1600x900): contorno em cada ponto, quadro de missões abrindo e fechando, conversa com o Bill, Jacarepédia, porta começando a abertura e ESC voltando para a escolha e o menu. Sem erros no console.

## Metaprogressão individual: a Jacarélandia cresce com você (v0.44)

Cada jogador tem o próprio progresso: o que já desbloqueou na Jacarélandia, os chefões que encontrou e as conquistas. Fica salvo no navegador (`gs_meta`) e no banco, pelo mesmo token secreto do ranking (funciona sem apelido).

- **Banco:** `supabase/progresso.sql` cria a tabela `progress` (trancada, RLS sem políticas) e as funções `save_progress` e `get_progress`.
  - O banco só soma: flags novas entram e os números só sobem; nada é apagado.
  - Cole o arquivo no Supabase > SQL Editor > Run. Enquanto ele não roda, o jogo funciona só com o salvamento local (as chamadas falham em silêncio).
  - A abertura carrega o progresso junto com o ranking e a Jacarépedia.
- **Primeira partida:** a Jacarélandia ainda não é andável. O botão vira **JOGAR** e o jacaré vai direto para casa.
- **Depois da primeira partida (game over):** a cidade abre para andar, com a Jacarépedia (livro), o Velho Bill, o quadro de missões e a mesa de conquistas.
- **Depois da primeira compra na carroça do Bill:**
  - O filhote de Açu aparece dormindo do lado esquerdo da cabana.
  - O primo Antony aparece deitado, cochilando, no canto inferior direito, com a arma no chão.
  - Três castores dão a volta devagar em algumas árvores e param de vez em quando.
- **Caixa com crânio de jacaré (Boss Run):** aparece no canto superior direito, embaixo do campo de treino, depois de chegar em qualquer chefão numa partida.
  - Ao abrir, mostra os 6 chefões (Açu, Cuca, Nilo, Anaconda, Jaré e Gavial). Os ainda não encontrados ficam em silhueta, com "???".
  - Clicar num chefão encontrado começa a luta: direto na noite antes dele, no cenário dele, com uma build pronta (as cartas que a partida teria dado até ali, mais as SUPER dos chefões anteriores), casa cheia e munição cheia.
  - Venceu: aparece a tela de vitória (veja a rodada 4) e o botão volta para a Jacarélandia, na frente da caixa. Perdeu: game over normal. Boss Run não entra no ranking.
- **Mesa de conquistas** (ao lado do quadro de missões): um modal só, com as 18 conquistas e barra de progresso nas que contam.
  - As 18: Primeira Noite, Caçador (100 abates), Exterminador (1.000), Lenda do Pântano (5.000), Sobrevivente (wave 10), Veterano (25), Imortal (50), Freguês do Bill, Dentuço (300 dentes de uma vez), Rei Destronado (Açu), Quebra-Feitiço (Cuca), Caçador do Nilo, Nó Desatado (Anaconda), Cinza nas Cinzas (Jaré), Bico Quebrado (Gavial), Trio do Pântano (jogar com os 3), Enciclopédia (20 bichos na Jacarépedia) e Revanche (vencer no Boss Run).
  - Conquista nova mostra um aviso "CONQUISTA DESBLOQUEADA" no alto da tela, no jogo e na cidade.
- **Ajustes (rodada 2):**
  - Filhote, Antony e castores só aparecem se você comprou cada um na carroça do Bill (antes bastava qualquer compra).
  - Fim de jogo: os botões agora são **JACARÉLANDIA** e **MENU PRINCIPAL**. JACARÉLANDIA volta andando pela cidade com o mesmo jacaré; não dá mais para recomeçar direto. Na pausa, RECOMEÇAR virou JACARÉLANDIA (desiste da partida e volta para a cidade).
  - **Cutscene do que é novo:** ao chegar na Jacarélandia, cada coisa liberada aparece uma vez só, uma de cada vez, com faixas de cinema, a câmera indo até ela, uma nuvem de poeira e o comentário do Velho Bill numa legenda embaixo. Clique ou E avança, ESC pula tudo.
    - O Bill chega andando com a carroça. Depois vêm Jacarépedia, quadro de missões, mesa, filhote, Antony, castores e a caixa do crânio.
    - O que já foi mostrado fica salvo (flags `v_...` no progresso e no banco).
  - O Bill tem falas novas sobre o filhote, o Antony, os castores e a caixa, conforme eles aparecem.
  - **Primo Antony** agora fica em pé encostado numa árvore do canto inferior direito, com as mãozinhas do jogador recoloridas. A escopeta fica apoiada no tronco. Dá para conversar com ele (E), com 6 falas.
  - **Lampiões** (`sprites/cenario/jacarelandia/lampiao.png`): um ao lado do Antony e dois perto do livro e da caixa do crânio, cada um com luz própria.
  - Quadro de missões e mesa de conquistas foram para o lado esquerdo da casa. O quadro inteiro é sólido, não dá mais para atravessar. O filhote foi para o lugar antigo do quadro.
  - Aviso de conquista discreto, no estilo do "cauda coletada": caixinha escura com borda dourada embaixo à esquerda.
  - **Bug do chão azul:** o chão da cidade copiava um canto do mapa do menu, e alguns cenários têm água ali, o que virava manchas azuis espelhadas em volta da fogueira. Agora ele usa o canto mais seco do mapa e troca o azul que sobrar por grama.
- **Ajustes (rodada 3):**
  - O escuro da noite agora tem "buracos" de luz: em volta de cada lampião, em todo o canto do livro, do campo e da caixa do crânio, e no canto do primo Antony. Essas áreas ficaram bem mais claras e fáceis de entender.
  - A mesa de conquistas voltou para o lugar antigo, embaixo do quadro de missões. O quadro continua ao lado esquerdo da casa, e o filhote foi para perto da mesa, sem ficar em cima de nada.
- **Ajustes (rodada 4):**
  - A escopeta encostada na árvore do Antony não tem mais as mãos desenhadas nela.
  - As mãos do Antony são sempre as do Billy recoloridas (ele é o Billy com outra cor). Antes elas mudavam de cor quando você trocava de personagem.
  - Tony Croc: na cidade, as mãos descem até a cintura. No jogo continuam altas, junto da arma.
  - **Tela de vitória do Boss Run:** ao matar o chefão, a luta continua por 2 s e a tela escurece. Aparece uma tela própria com "CHEFÃO DERROTADO", o chefão animado com raios girando atrás, o nome dele, o tempo, os abates e as vitórias no Boss Run. O botão **VOLTAR PARA A JACARÉLANDIA** (clique, E ou ENTER) escurece a tela de novo, e a cidade clareia na frente da caixa do crânio. Antes a volta era automática depois de 6 s.
  - Idle simples: os jacarés sentados na fogueira respiram, com cabeça e tronco descendo 1 px, cada um no seu ritmo. O Velho Bill parado na cidade também respira.
  - O Velho Bill e a carroça ficaram um pouco menores na cidade (88%).
  - A mesa de conquistas foi um pouco para a direita.
- **Ajustes (rodada 5):**
  - **Pernas de frente e de costas** (`sprites/jogador/pernas-frente-costas.gif`): olhando para cima ou para baixo, os três jacarés usam pernas próprias, na partida e na cidade. Parado ficam as duas pernas juntas; andando, os dois passos alternam a cada pisada. Antes, Billy e Tony usavam as pernas de lado nessas direções. O encaixe é por personagem e direção (`LEGS_UD.x`): o corpo do Billy de frente fica 1 px mais à esquerda, e as pernas acompanham para não ficarem tortas.
  - **Câmera da cidade segue o mouse**, com o mesmo avanço e a mesma suavidade da partida. Fica parada com o quadro, a Jacarépedia ou uma cutscene abertos.
  - **Sair da partida pede confirmação:** na pausa, JACARÉLANDIA e MENU PRINCIPAL (ou R e Q) abrem um "TEM CERTEZA?" avisando que a partida atual é perdida. SIM, SAIR (ou ENTER) confirma; NÃO (ou ESC) volta para a pausa.
  - **Transição na volta:** a tela escurece e clareia, tanto para a Jacarélandia quanto para o menu principal. Vale para a pausa e para os botões do fim de jogo, e nada responde a cliques durante a transição.
  - **Voltar para a Jacarélandia cai na escolha de personagem** (os 3 na fogueira), com o jacaré da última partida em foco. Antes você já voltava andando pela cidade. A vitória no Boss Run continua voltando andando, na frente da caixa do crânio.
  - **Chão da cidade só com grama:** antes ele copiava um pedaço do mapa do menu, que é sorteado. Na Cheia vinha a textura de água clara no meio da grama. Agora o chão é montado só com os tiles de grama clara e escura do pântano, misturados por ruído como no mapa, mais manchas de capim do brejo (o tile listrado) no lugar onde o mapa teria água. A única água é o laguinho e as poças desenhados de propósito.
  - **Movimento igual ao da partida:** cada jacaré anda na velocidade dele (o Tony é um pouco mais lento) e a corrida com Shift gasta fôlego. A barrinha aparece embaixo do jacaré e, se o fôlego acabar, ele só volta a correr depois de recuperar.
- **Testado no navegador:** primeira partida indo direto para casa, mesa e modal de conquistas, caixa do crânio e modal do Boss Run, Boss Run do Nilo (wave 33, Cheia, build pronta) e do Açu com vitória voltando para a cidade e a conquista Revanche, filhote, Antony e castores. Sem erros no console (fora o 404 das funções do banco que ainda não existem).

## Ajustes da v0.43 (rodada final)

- **Patch notes da 0.43 resumidos:** 9 linhas curtas no lugar das 17 que havia.
- **Caixa de munição do Bill em todas as lutas com chefão:** antes só a luta do Açu e a da Cuca chamavam o Bill. Agora a chamada fica no laço das waves e vale para qualquer chefão vivo (Açu, Cuca, Nilo, anaconda, Jaré, Gavial…), via `bossFightOn()`. Com uma arma nova como arma principal, a caixa vem com 35% da reserva dela (antes vinha vazia).
- **Munição da Uzi:** a caixa de 9 mm só voa até você na metade da distância das outras (`AMMO_PULL_K`).
- **Conserto da cerca:** a loja e o serviço do Bill cobram o mesmo valor. A loja somava +20% e a alta do cenário ao conserto.
- **Filhote de Açu:** mordida 25 → 40, a cada 1,3 → 1,0 s, velocidade 200 → 230, e +50% de mordida por cenário.
- **Balestra:** dano 18/26/36 → 26/38/52, tiro a cada 1,6/1,25/0,95 → 1,35/1,05/0,8 s, e +40% de dano por cenário.
- **Chefões mais resistentes (+20%):** Crocodilo do Nilo 11000 → 13200, anaconda 1500/1100 → 1800/1320 por segmento, Jaré 42000 → 50000 e Gavial 36000 → 43000.
- **Jacarepédia:**
  - saiu do menu principal (botão e tecla J); continua no livro da Jacarélandia.
  - Abrir não trava mais. Antes, a abertura trocava de cenário 6 vezes para fotografar os habitats (~1,6 s parado). Agora as fotos são tiradas na tela de carregamento, uma por quadro.
- **Músicas mais altas:** a loudness de cada faixa foi medida, e chefões, Cheia e Queimada ganharam ganho (`MUSIC.gain`), por exemplo Açu ×2, Cuca ×2,1 e Fogday ×1,8.
- **Apresentação dos inimigos ("UMA NOVA AMEAÇA SURGE"):** o retrato agora é desenhado pelo próprio jogo, como na Jacarepédia. Os da Queimada aparecem com braços, lança-chamas, katana e pernas no lugar.
- **Fogo nas cercas:** a cerca queimando mostra chamas (fogo.gif) além das faíscas.
- **AMEAÇA escondida:** saíram o número no topo e o aviso "AMEAÇA SUBIU/CAIU". A mecânica continua (`SHOW_THREAT = false`).
- Testado no navegador:
  - a caixa do Bill cai nas lutas com o Nilo, a anaconda e a Cuca;
  - o conserto custa o mesmo na loja e no serviço;
  - a Jacarepédia abre em 0 ms;
  - os retratos dos 8 inimigos foram conferidos;
  - a cerca queimando mostra as chamas.

## Pernas de frente/costas e mão do Ricky (dentro da v0.43)

- **Pernas (`sprites/jogador/pernas-frente-costas.gif`):** pernas de frente e de costas dos 3 jacarés, com um quadro parado e dois passos.
  - No Ricky, os sprites eram iguais aos do jogo.
  - No Frank e no Tony, o primeiro passo estava cortado em 9 px e perdia o contorno preto da direita. Agora os sprites têm 10 px, como no GIF, no mesmo encaixe (`LEGS_UD`).
  - Parado, o jogo usa o quadro em pé; andando, alterna os dois passos.
- **Mão do Ricky no tamanho padrão:** as armas e os golpes dele continuam em 3/4 (`GUN_SCALE_CHAR`), mas agora a mão é separada do sprite e desenhada em tamanho cheio, em volta do próprio centro (`handParts`). A separação pega a mão verde dos sprites das armas e a azul da katana, junto com o contorno.
- Testado no navegador:
  - Uzi para os dois lados, antes e depois;
  - katana;
  - pernas do Frank e do Tony paradas e nos dois passos;
  - sem erros no console.

## Variedade de partida (dentro da v0.43)

Cada partida agora começa diferente em quatro pontos.

- **Bônus inicial sorteado:** antes da wave 1 aparecem 3 bônus sorteados de uma lista de 15 (`START_BONUS`), e o jogador escolhe 1. Não dá para trocar a carta. Os 3 bônus antigos (`START_BUFFS`) não eram usados em lugar nenhum.
  - Diretos: Mira Firme, Braço Forte, Bolso Cheio (60 dentes), Besta no Telhado, Cercado Pronto, Campo Minado (nível 2), Pólvora Quente, Munição Gelada, Ponta Envenenada e Treinado (habilidade recarrega mais rápido).
  - Com troca: Casa Reforçada (+40% de vida, Bill +20%), Freguês do Bill (Bill -25%, dentes -20%), Dentes em Dobro (+50% de dentes, jacarés +12% de vida) e Vida Loka (150 dentes, casa -25%).
  - Sorte de Principiante: a primeira tela de cartas vem só com épicas.
- **Condição do pântano:** uma por partida, sorteada no começo (`RUN_CONDS`). Ela aparece no anúncio da wave 1 e embaixo do painel da wave.
  - Lua Cheia: mais elites, +25% de dentes.
  - Neblina: névoa fechada em volta do jogador, +20% de dentes.
  - Seca: nunca chove, e quem está queimando leva +25% de dano.
  - Temporada de Chuvas: chove desde a wave 2 e 2,5x mais, +15% de dentes.
  - Ninhada: +20% de jacarés e +20% de dentes.
  - Feira do Bill: loja 20% mais barata.
  - Casca Grossa: jacarés com +15% de vida e +30% de dentes.
- **Mapa variando:** o 1º cenário já sorteava paleta e disposição. Agora a Cheia, a Queimada, o Místico e o Assombrado também mudam a cada partida.
  - A posição das lagoas e das árvores é sorteada.
  - O número de lagoas varia entre 70% e 130%.
  - Da Queimada em diante, às vezes vem a clareira aberta.
  - Os temas do painel dev continuam fixos.
- **Rotação de chefões:** cada par pode trocar de lugar, com 40% de chance (`BOSS_SWAPS`). Cada chefão continua aparecendo uma vez por partida.
  - Pares: Açu ↔ Crocodilo do Nilo (waves 11 e 33), Cuca ↔ Anaconda (22 e 44), Jaré ↔ Gavial (55 e 66).
  - O chefão que fecha o cenário continua sendo de noite.
  - O Boss Run usa sempre a ordem original.
- A ordem de estreia dos inimigos de cada cenário já era sorteada (`rollDebuts`) e não mudou.
- Testes por URL: `?condicao=neblina` força uma condição, e `?trocachefe` troca todos os pares.
- Testado no navegador:
  - tela de bônus, com ícones de carta e da loja;
  - os bônus aplicados sem erro;
  - anúncio da wave 1 com a condição;
  - neblina;
  - mapas sorteados nos cenários 2 a 5;
  - os 6 chefões trocados nascendo na wave certa (de dia ou de noite);
  - sem erros no console.

## Avisos, bônus inicial e loja (dentro da v0.43)

- **Evolução liberada:** saiu a faixa grande no alto da tela e o som de ameaça. Agora é um aviso pequeno embaixo à esquerda, com o ícone da carta e um som leve.
- **Relíquia ganha:** usa o mesmo layout da conquista (`drawSideToast`): ícone e nome, embaixo à esquerda. Os layouts antigos ficaram guardados como `drawRelicToastOld` e `drawEvoToastOld`.
- **Presente:** sem o aviso grande no meio da tela. Só o nome do item sobe em cima do jogador.
- **Setas dos inimigos fora da tela:** só aparecem depois que o anúncio grande da wave sai.
- **Bônus inicial:**
  - Agora aparece logo depois de escolher o personagem, antes da abertura em que o jacaré sai de casa.
  - Tem layout próprio, com todas as cartas na mesma cor dourada: moldura dupla com cantos em losango, medalhão redondo com o ícone e faixa com o nome.
  - Nos bônus com troca, o custo aparece separado, em vermelho.
  - O título mostra a condição do pântano da partida.
- **Loja:** os itens novos (com o selo NOVO!) sobem para o topo da aba ao abrir a loja (`shop.fresh`). Assim não ficam escondidos embaixo do scroll.
- **Armas compráveis removidas:** nenhum personagem compra armas novas na loja. Rifle, besta, tommy, magnum, granada, alien e minigun saíram (`CHARS[].guns` vazio, `charGunOk`). Cada um só melhora a própria arma. O bônus Arsenal do Primo também saiu.
- Testado no navegador:
  - bônus antes da abertura, com a abertura seguindo depois da escolha;
  - cartas com e sem custo;
  - avisos de relíquia e evolução;
  - presente sem o aviso grande;
  - itens novos no topo;
  - aba de armas só com a arma do personagem;
  - sem erros no console.

## Itens, ritmo da partida e loja (dentro da v0.43)

### Relíquias: 90 no total (eram 42)
Cada relíquia sai **uma vez só por partida**, venha de onde vier: loja, chefão, presente ou pacto. A pool é bem maior do que dá para juntar numa partida, então cada partida monta um conjunto diferente.

- **Tiro, 20 relíquias (o Bill vende, de 60 a 140 dentes):**
  - Olho de Coruja: o tiro faz curva até o jacaré.
  - Chumbo Rachado: o tiro racha em 2 ao acertar.
  - Bumerangue de Osso: o tiro volta para você.
  - Fio de Cobre: solta um raio em corrente.
  - Bala de Borracha: o tiro pula para o próximo jacaré.
  - Cano Torto: zigue-zague.
  - Espelho Traseiro: um tiro para trás.
  - Pólvora Lenta: o dano cresce com a distância.
  - Boca de Sino: mais forte de perto.
  - Chumbada de Pesca: tiro pesado.
  - Agulha de Costura: atravessa mais jacarés.
  - Espoleta de Tempo: explode no fim do alcance.
  - Ímã de Ferradura: puxa os jacarés para a linha do tiro.
  - Bala Cativa: uma bala gira em volta de você.
  - Lasca de Ipê: lascas quando o jacaré morre.
  - Pavio no Chumbo: rastro de fogo.
  - Geada no Cano: rastro que deixa lento.
  - Seiva Ácida: respingo de veneno.
  - Estrela Cadente: crítico explode.
  - Primeira Bala: o primeiro disparo depois de recarregar dá 3x.
  - Todas **combinam sozinhas**. Um tiro pode fazer curva, rachar, pular e voltar ao mesmo tempo. Os pedaços que saem de um tiro não geram novos pedaços.
- **Jogo, 12 relíquias (o Bill vende, de 50 a 130 dentes):**
  - Botina de Caça: velocidade a cada abate.
  - Tocaia: bônus parado.
  - Cartucheira do Avô: onda ao recarregar.
  - Último Suspiro: último disparo do pente mais forte.
  - Sacola de Caçador: a cada 25 abates, recarrega metade do pente.
  - Faca no Cano: o golpe devolve munição.
  - Lâmina de Vento: o golpe solta uma onda cortante.
  - Espinhos de Mandacaru: a casa mordida solta espinhos.
  - Fumeiro: abates perto da casa curam.
  - Anzol de Pesca: dentes de longe.
  - Cartaz de Procurado: um jacaré marcado por wave.
  - Sineta de Vaca: a cada 20 abates, todos os jacarés ficam lentos.
- **Chefão, 8 relíquias (só caem de chefão, mais fortes):**
  - Coração do Açu, Olho da Cuca, Escama da Anaconda, Dente do Nilo, Chifre do Rei, Tambor de Guerra, Couro de Chefão e Sombra do Caçador.
- **Malditas, 8 relíquias (só no pacto do diabo, muito fortes e com uma desvantagem para sempre):**
  - Dente Podre, Moeda do Diabo, Canhão de Vidro, Chifre de Bode, Lua de Sangue, Estômago Vazio, Véu da Bruxa e Sal Grosso.
- **Ícones:** as 48 novas usam a folha `sprites/interface/icones-reliquias-3.png` (7 x 7 quadros de 16 px), embutida no `index.html` (`RELIC_SHEET3_ICO`).

### Fontes de itens
- **Loja do Bill:** mostra 3 relíquias por visita, e pelo menos 2 são de comportamento.
- **Chefão:** derrotar um chefão dá 1 item de chefão garantido. O nome aparece no anúncio.
- **Presente:** em 5% das vezes traz uma relíquia fraca (até 55 dentes) em vez do efeito.
- **Pacto do diabo:** nova carta da noite na cabana. Ela troca 15% da vida máxima da casa ou metade dos dentes por um item maldito.
- **Primeiro achado:** no fim da wave 1 você escolhe 1 entre 3 relíquias de tiro. Assim a cara da partida aparece cedo. A tela usa o mesmo layout dourado do bônus inicial.

### Ritmo das cartas
- A escolha de cartas vem a cada 2 waves.
- Nas waves 5, 10, 15... a escolha é sempre **épica**. Depois do chefão continuam vindo as SUPER.
- Uma escolha épica ganha na caçada não se perde se a wave seguinte não tiver cartas.
- Os valores ficam em `CARD_EVERY` e `EPIC_EVERY`.

### Tags e elementos
- **Mais cartas por nível:** cada nível de tag pede mais cartas, 3/5/8/12 (era 2/4/7/11).
- **Só uma tag dominada:** só uma tag por partida chega ao 4º bônus. A primeira que chegar vira a tag dominada. As outras param no 3º bônus, e o HUD mostra a 4ª bolinha em vermelho escuro.
- **Depois de dominar:** as cartas da tag dominada passam a valer metade.
- **Elementos travados no começo:** as cartas de fogo, gelo, veneno e explosão só aparecem depois da primeira tag (qualquer uma).
- **Um elemento por partida:** o primeiro elemento que você pegar fica sendo o elemento da partida. Vale carta, relíquia ou bônus inicial. Depois disso, as cartas e relíquias dos outros elementos não aparecem mais.

### Loja
- Abas na ordem ARMAS / DEFESA / PARCEIROS / RELÍQUIAS. Parceiros reúne o Primo Antony, o Filhote de Açu e os castores do Carpinteiro.
- A arma e o golpe ficam em cima em Armas. A casa (placas) e a cerca ficam em cima em Defesa.
- A fogueira saiu da loja.
- Os itens novos voltaram para a posição normal e entram com uma animação: crescem e brilham.
- **Minas:** ficaram mais caras (30 a 155) e mais fortes (dano 380, raio 175).
- **Armadilhas:** ficaram mais caras (25 a 145) e mais fortes (prendem 3,5 s e tiram 70).

### Testado no navegador
- todas as 48 relíquias ligadas juntas numa luta, sem erro;
- primeiro achado;
- ritmo das cartas;
- loja com 4 abas;
- pacto do diabo;
- item de chefão;
- presente com relíquia;
- tag dominada;
- trava e exclusividade de elemento.
- **Ainda não testado:** o equilíbrio de dificuldade com menos cartas, que precisa de partidas de verdade.

### Ajustes depois do teste (dentro da v0.43)
- **Loja:**
  - as abas mostram só o nome, sem número, e a loja não tem mais a faixa de dicas de teclas no pé (as teclas 1-4 continuam trocando de aba);
  - a loja mostra 3 relíquias por visita.
- **Nerfs:**
  - **Espoleta Premium:** passou de +3 para +2 projéteis por nível, e agora tem no máximo 3 cartas (+6 projéteis).
  - **Pântano Místico:**
    - hordas 18% menores;
    - multiplicador de hordas de 1,45 para 1,3;
    - vida composta de 3% para 2,2% por wave;
    - Caiman com 200 de vida e mordida 18 (antes 230 e 25);
    - Big Caiman com 620 de vida e mordida 22 (antes 700 e 28).
- **Presente:** a chance de relíquia caiu para 5%, e vem só relíquia fraca (até 55 dentes).
- **Apresentação de inimigo:** só para bichos que ainda não estão na Jacarépedia. Vale para o inimigo novo da wave, os básicos da wave 1 e o primeiro elite.
- **Jacarépedia:** pode ser aberta pela pausa, no botão JACARÉPEDIA.
- **Castores:** sem nada para consertar, se escondem atrás da casa e o telhado cobre os dois.
- **Chefões da Cheia em diante:** resistem conforme a força da build.
  - A força de tiro conta o dano x a cadência. A força de golpe conta o dano do golpe.
  - Cada relíquia soma +2% na força.
  - O dano recebido pelo chefão vira dano / (1 + 0,45 x (força - 1)), e pelo menos 40% sempre passa.
  - Exemplo: com o dobro da força base, o chefão leva cerca de 69% do dano.
  - Os números ficam em `BOSS_STAT`.
- **Sprites das relíquias:** as 48 relíquias novas ganharam ícones desenhados, que substituem a pixel art provisória.
- **Sacola de Caçador (nerf):** antes enchia o pente a cada 12 abates. Agora, a cada 25 abates, recarrega metade do pente.
- **Correção: a besta atordoa o Açu.**
  - O golpe final do combo e o pisão da besta agora deixam o Açu tonto. Antes eles pulavam todos os chefões.
  - O Açu fica 70% do tempo que os jacarés comuns ficam. Com o golpe final são uns 0,6 s, e com o pisão uns 1,1 s.
  - Enquanto está tonto, ele para e não ataca, e aparecem estrelinhas na cabeça. Se estava segurando o jogador, solta.
  - Depois disso ele fica 2,5 s sem poder ser atordoado de novo, para não travar. Os números ficam em `ACU_STUN`.

### Inventário novo (TAB)
- **Abrir:** o TAB abre uma janela de inventário no meio da tela e pausa o jogo. O mouse fica livre.
- **Fechar:** TAB, ESC ou o botão "TAB / ESC".
- **Cabeçalho:** as armas, o golpe e a wave atual.
- **Atributos:** todos os status em blocos de duas colunas, com ícone. Os que a build melhorou aparecem em dourado.
- **Tags:** cada tag com o ícone, a contagem e as 4 bolinhas. O cabeçalho mostra qual é a tag dominada.
  - Passar o mouse mostra os 4 bônus: ✓ para os ligados, › para o próximo e ✕ para o 4º bônus travado.
  - Mostra também quanto falta para o próximo bônus, ou o aviso de tag dominada.
- **Cartas:** todas as cartas da build, com o nível. Passar o mouse mostra o nome, o nível, a descrição e as tags.
- **Relíquias:** todas as relíquias.
  - Passar o mouse mostra o ícone ampliado, o nome e a origem (LOJA DO BILL, CHEFÃO ou MALDITA).
  - Mostra também o tipo (TIRO ou JOGO), o preço, a frase e o efeito. A parte boa aparece em verde e a desvantagem das malditas em vermelho.
- O tamanho dos ícones se ajusta para caber tudo na tela.
- O antigo painel lateral do TAB e a lista de bônus embaixo das tags saíram.

### Inventário de caderno, Jacarépedia nova e conquistas difíceis
- **Inventário redesenhado:** moldura de madeira com três folhas de papel no estilo da Jacarépedia.
  - **Personagem:** o sprite do personagem em jogo, grande e respirando, com nome, frase, equipamento (com hover), wave, abates, dentes, vida da casa e número de relíquias.
  - **Atributos:** uma linha por status, com um ícone simples próprio (não o da carta). Os melhorados aparecem em verde com ▲.
  - **Tags, cartas e relíquias:** como antes, com os mesmos hovers.
  - Abre crescendo do meio com um pulinho e um som de bolsa (couro e fivela). Fecha com outro som.
- **Abas no inventário:** INVENTÁRIO [I] e JACAREPÉDIA [J]. A aba da Jacarépedia mostra "NOVO!" quando há registro novo. Dá para trocar clicando ou pelas teclas I e J.
- **Música:** a música para no inventário e na pausa (ESC), e continua do mesmo ponto ao voltar. Mexer no volume na pausa ainda toca um trecho.
- **A pausa não tem mais o botão da Jacarépedia.** Ela agora fica só no inventário (e na cidade).
- **Jacarépedia:**
  - Inimigos e chefões aparecem parados (sem animação), nas miniaturas e na foto grande.
  - Relíquias aparecem só como o ícone, maior, sem selo nem foto. As que faltam ficam com o ícone escurecido.
  - Os fundos dos cenários agora são imagens fixas em `sprites/jacarepedia/cenario-0..4.png`. O jogo não tira mais prints ao carregar, o que acabava com as travadas e com o resto de rolagem do mouse que aparecia num dos cenários.
  - O enquadramento usa o contorno real de cada bicho, então os chefões aparecem de corpo inteiro e centralizados, sem zoom no rosto.
  - **Aba ALIADOS:** Primo Antony, filhote e curativo de última hora, com preço, níveis, função e anotação.
  - **Aba RELÍQUIAS:** as 90 relíquias, com origem, preço, tipo ou tag, frase e efeito.
  - Itens entram na Jacarépedia ao serem obtidos numa partida. Os que faltam aparecem como sombra.
  - Teclas 1 a 4 escolhem a aba, e Q/E passam para a anterior ou a próxima.
- **6 conquistas difíceis** (total de 24, painel em 4 colunas):
  - SENHOR DO PÂNTANO: chegar na wave 80.
  - PRAGA DOS JACARÉS: derrotar 20.000 jacarés.
  - BOCA DE OURO: ter 1.000 dentes de uma vez.
  - PORTA FECHADA: vencer um chefão sem a casa levar dano na wave dele.
  - ALMA VENDIDA: ter 3 relíquias malditas numa partida.
  - MUSEU DO BILL: ter 20 relíquias numa partida.
- **Bônus inicial:** cada bônus ganhou um sprite próprio (mira, punho, bolsa de dentes, casa, moeda de desconto, dentes em dobro, dado, raio, fogo, gelo, veneno e trevo). A linha "vale a partida toda" saiu; fica só a condição do pântano.
- **Música:** a partida só começa a tocar depois que você escolhe o bônus inicial.
- **Escolha de relíquia (fim da wave 1):** o título agora é "ESCOLHA UMA RELÍQUIA", sem subtítulo, e as cartas têm layout próprio (roxo, com a relíquia grande numa vitrine quadrada), diferente do bônus inicial (dourado, com medalhão).
- **Sprites de relíquia:** Coroa do Açu, Osso de Elite, Ampulheta e Âncora Velha, que ainda usavam pixel art provisória, ganharam sprites desenhados. A Pedra de Gelo ganhou um ícone novo (cubo de gelo). A folha fica em `sprites/interface/icones-reliquias-4.png` e os recortes vão embutidos em `RELIC_ICO4`, com prioridade sobre os outros ícones.

## v0.45 O Baú do Bill
Relíquias novas, inventário e uma Jacarépedia completa.
- 48 relíquias novas (90 no total), todas com sprite, que vêm da loja do Bill, dos chefões, dos presentes e dos pactos.
- Escolha de relíquia no fim da wave 1 e bônus inicial com sprites próprios. A música só começa depois da escolha.
- Inventário novo no TAB: personagem, atributos, tags, cartas e relíquias, com a Jacarépedia numa aba ao lado.
- Jacarépedia com abas de Aliados e Relíquias, preenchidas ao obter cada item, cenários fixos (sem travadas) e chefões de corpo inteiro.
- 6 conquistas difíceis (24 no total).
- Da Cheia em diante, os chefões resistem mais quanto mais forte estiver a sua build.
- Balanço: loja com 3 relíquias, presentes com 5% de chance de relíquia, e Espoleta Premium, Pântano Místico e Sacola de Caçador mais fracos.
- Apresentação só para inimigos novos, castores escondidos atrás da casa e música parada na pausa e no inventário.
- Correção: a besta agora atordoa o Açu.

## Inimigos do Pântano Assombrado (depois da v0.45)
O último cenário (Pântano Assombrado, waves 89 em diante) ganhou os seus próprios jacarés. Antes ele repetia os do Místico.
- Sprites: 49 quadros recortados dos GIFs e montados por script, embutidos em base64 (`HA_SRC`) como os dos outros inimigos.
- Correção: na primeira versão os sprites eram carregados por arquivo. Abrindo o jogo direto do arquivo (`file://`), o canvas ficava bloqueado ("tainted"): a Jacarépedia travava e o painel dev parava de funcionar. Agora estão embutidos, e a Jacarépedia e o painel dev não quebram mais se um canvas ficar bloqueado.
- Trocas (`HAUNT_SWAP`): básico → **Megagator**, tank → **Slime Fatty**, range → **Ghost**, rusher → **Skeleton**, healer → **Necromancer**, elite → **Robot Gator**. Como nos outros cenários, cada novo estreia a cada 2 waves em ordem sorteada (`HAUNT_AT`/`HAUNT_INTRO`), e o elite a partir da 8ª.
- **Megagator** (básico, 260 de vida): base do crusher. O braço levanta por cima da cabeça e desce esmagando na frente do peito, sem o braço de trás nesses quadros, como no crusher. Morre tonto e cai deitado.
- **Slime Fatty** (tank, 380): usa a IA do roller (rola até a casa, vira linha de frente e estoura se for ignorado). Quando morre, ou estoura, solta de 1 a 3 **Slimys**.
- **Slimy** (220, velocidade 42): não tem ficha própria na Jacarépedia; aparece na foto do Slime Fatty, junto com ele (`com` na entrada). Pequeno, lento e resistente. Cada mordida envenena a casa por 4 s (3 de dano por segundo, cresce com as waves), com bolhas verdes e o aviso "CASA ENVENENADA!".
- **Ghost** (170, mecânica nova): alterna entre etéreo e sólido. Etéreo fica transparente, anda mais rápido e os tiros atravessam. Sólido fica mais lento e apanha. Passa por cima das cercas e, para morder a casa, precisa aparecer. A faca pega sempre (dano em dobro). Ao morrer, some em fumaça.
- **Skeleton** (rusher, 60): corre muito e desmonta fácil.
- **Necromancer** (230): base do super lizard. Flutua meditando com as 4 runas girando em volta e o círculo tracejado no chão no lugar da sombra, levanta o braço quando conjura e, ao morrer, cai deitado. Ronda a casa de longe e abre um círculo de runas no chão, de onde saem 2 esqueletos. Ele mantém no máximo 4 esqueletos seus, e o mapa no máximo 10.
- **Robot Gator** (elite, 1400): fica bem longe da casa, para, carrega um brilho vermelho no canhão do peito e solta rajadas de 3 lasers (14 cada), que saem do canhão. A pose de cabeça solta com fios é a morte dele. Os lasers passam por cima das cercas e das outras defesas.
- Jacarépedia: os 6 novos entram em "Jacarés" (habitat Assombrado). Com o slimy dentro da ficha do Slime Fatty, são 30 e cabem na grade de 6x5 de sempre.
- Dentes, painel de dev (+1 de cada) e a lista de elites também foram atualizados.
- Testado no navegador, sem erros: cada mecânica isolada (fantasma 9/9 tiros atravessando no modo etéreo, slime fatty soltando 1, 2 e 3 slimys, veneno na casa, invocação, rajada de laser) e as estreias das waves 90/92/94/96. O save foi restaurado no fim.

## Purussaurus, o colosso (depois da v0.45)
O último chefão do Pântano Assombrado (wave 110) agora tem sprite próprio e uma luta nova. Antes ele ficava desligado e voltava o chefão antigo.
- **O colosso**: ele fica numa lateral do mapa, na esquerda ou na direita, e o corpo dele está fora do mapa.
  - Só aparecem a cabeça (bem grande) e as duas patas, uma acima e outra abaixo dela, cobrindo a lateral de cima a baixo.
  - Ele nunca aparece inteiro na tela, e ninguém entra na cabeça nem nas patas.
  - Fica longe da casa: a parte de trás da cabeça e das patas sai para fora da tela.
  - Ele fica por cima de todo o cenário: lápides, pedras e árvores nunca cobrem ele. A vegetação continua dos dois lados do mapa.
  - Chegar perto demais da cabeça ou de uma pata faz ele empurrar o jogador para trás (sem dano, só um tranco).
  - As patas se movem sozinhas na patada, sem a linha de braço, e a mordida também não tem mais o tubo do pescoço.
  - As animações de inspirar e rugir estavam trocadas: agora o inspirar usa os quadros com as linhas entrando na boca.
  - O corpo nunca é mostrado.
- **Só a cabeça leva dano.** Atirar na boca enquanto ele inspira dá 3x. Depois da mordida a cabeça fica tonta no chão por 2,4 s e leva 1,6x.
- **Patada**: a pata estica até o círculo vermelho (no jogador ou na casa) e esmaga. Derruba cercas, faz um tremor que atordoa e fica presa 1 s no chão.
- **Mordida**: a faixa no chão mostra para onde vai. A cabeça avança até você ou até a casa.
- **Inspirar + rugido**: puxa o jogador para a boca (a esquiva escapa); chegar perto demais é mordida. Depois vem o rugido, com uma onda que atordoa.
- **Troca de lado**: depois de 3 ou 4 golpes ele afunda na borda. Então vem uma de duas coisas:
  - **a cauda**: ela entra sozinha pelo outro lado, numa faixa na altura do jogador (marcada no chão), e varre até a metade da arena;
  - ou ele volta direto do outro lado.
- **Furioso (metade da vida)**: brilho vermelho, golpes mais seguidos, patada dupla, duas caudas seguidas e chuva de ossos.
- **Chegada em cinema**: aparecem barras pretas, a câmera vai para a borda dele e a terra treme cada vez mais, com bichos fugindo e árvores balançando. Uma pata bate, depois a outra, e a cabeça sobe devagar. Então ele dá o rugido: clarão, onda de choque, zoom e o ar saindo da boca. O nome dele entra logo depois.
- **Morte em cinema**: a música para e a tela congela num clarão. Ele agoniza rugindo, com explosões grandes e seguidas pela cabeça e pelas patas, que se debatem. Ergue a cabeça bem alto e desaba no chão: tremor enorme e um estouro final por toda a cabeça. Solta o último suspiro de olhos fechados e **fica caído ali**, sem sair da tela.
- **Vitória**: depois da cutscene, a partida acaba com a tela **VITÓRIA!** em dourado, ao som de uma fanfarra curta. A tela mostra abates, waves, tempo, "VOCÊ DERROTOU" com o Purussaurus, cartas e relíquias, o ranking e os botões de sempre. No Boss Run continua a tela de vitória do Boss Run.
- **Câmera**: afastar o zoom (nas cutscenes, na luta ou em telas largas) nunca mostra a parte de fora do mapa. A NEBLINA (que fica em volta do jogador) some durante as cutscenes dele, para não embaçar a tela.
- **Contra-ataque com a faca (janela curta)**: uma estrelinha discreta pisca no ponto certo (na boca, na pata ou na cauda). Acertar a faca nele cancela o golpe:
  - **mordida**: a faca na boca nos últimos 0,24 s antes do bote ou durante o bote. Cancela a mordida, dá 2,5% da vida dele e deixa a cabeça tonta 3,2 s;
  - **patada**: a faca embaixo da pata nos últimos 0,2 s antes dela cair. A pata volta sem esmagar ninguém, nem a casa;
  - **cauda**: a faca na faixa nos últimos 0,24 s antes da pancada ("CAUDA PREGADA!"). A pancada não acontece;
  - **inspirar**: muito tiro na boca (3% da vida dele) faz ele engasgar e ficar tonto;
  - na fúria as janelas ficam 25% menores.
- **3 QTEs** (o jogador fica preso e ele espera; não dá para atirar, golpear nem esquivar):
  - **Na boca** (a mordida ou o puxão te pega): alterne A e D rápido para encher a barra, que desce cada vez mais rápido. **Falhou: DEVORADO, morte na hora.** Escapou: a cabeça fica tonta 2,6 s;
  - **Preso na pata** (a patada te acerta): 4 teclas (W, A ou D) na ordem, cada uma com o seu tempo (0,6 s; 0,45 s na fúria). Tecla errada ou atrasada conta um erro (X vermelho). **No 3º erro: ESMAGADO, morte na hora.** Escapou: a pata volta e ele fica tonto;
  - **Segure a cauda** (a cauda te acerta): aperte ESPAÇO quando o ponteiro passar no verde. Acertou: 3% da vida dele. Errou: perde 2 corações e fica atordoado (não mata).
- **Mais dano na casa**: patada 55 (era 30), mordida 110 (era 60) e cauda 60 (era 25). Ele também mira mais na casa: 55% das patadas e 50% das mordidas.
- Na morte, os dentes e o presente caem na frente da cabeça.
- As peças foram recortadas do GIF (cabeça parada, piscando, rugindo, inspirando e mordendo, mais as patas e a cauda em 4 quadros) e embutidas em base64, como os inimigos do Assombrado.
- A ficha dele voltou para a Jacarépedia (Chefões, 7 de 10), e o retrato aparece no banner e na barra de vida.
- **Jacarépedia: close no rosto dos chefões.** Na aba Chefões, a foto e os selos mostram só o rosto de cada um: Açu, Cuca, Nilo, Anaconda, Jaré, Gavial e Purussaurus. As outras abas e os retratos fora da Jacarépedia continuam com o corpo inteiro.
- Testado no navegador, sem erros:
  - chegada pela wave 110 e troca de lado (direita, esquerda, direita);
  - a cauda acertando o jogador e a casa;
  - fúria com patada dupla, bloqueio da cabeça e dano 1x / 3x / 1,6x;
  - vitória e o close de todos os chefões;
  - os 3 QTEs (escapando e falhando: DEVORADO, ESMAGADO, 2 corações) e o contra-ataque na mordida (com a faca de verdade), na pata, na cauda e o engasgo;
  - sem tiro durante o QTE, a pata só esmagando no 3º erro, o empurrão perto da cabeça e as cutscenes de chegada e de morte até a vitória;
  - numa tela larga (1900×880), a vista nunca passa dos limites do mapa; o corpo fica caído e a tela VITÓRIA! toca a fanfarra uma vez;
  - o save foi restaurado.

## Bebezinho e os Manos com sprites (depois da v0.45)

- O chefão Bebezinho voltou para o rogue (saiu do `NB_OFF`) e para a Jacarépedia, com sprites recortados do GIF (`BB_SRC`).
- Nomes: **Bebezinho** (base Rusher), **Gordin** (base Roller), **Magrin** (base Ranged, com a thompson) e **Fortin** (base Crusher).
- As peças soltas do GIF são as pernas do Bebezinho, do Magrin e do Fortin e os braços do Fortin. Elas foram montadas em tiras prontas (`bSuckP/W`, `bFlyP/W`, `cShootP/W`, `lIdleP/W`: P parado, W andando com o passo das pernas). No agarrão, o Fortin usa só a pose de ataque (sem braços extras).
- **Cutscene de entrada** (barras de cinema): a câmera vai em cada um quando ele chega (o bebê desce e chora, o Gordin rola, o Magrin dá uma rajada pro alto, o Fortin cai do céu) e mostra um cartão grande com o nome e o papel. No fim, a câmera abre no grupo e vem o banner. As árvores ficam transparentes também durante a cutscene.
- **Luta em turnos**: só um mano ataca por vez, na ordem Gordin → Magrin → Fortin → Bebezinho. Antes de atacar, o da vez treme com uma seta colorida e mostra o nome e o que vai fazer. Entre os ataques há 1,5 s de pausa (0,9 s quando algum mano já voltou como fantasma).
- Fora da vez: o Gordin e o Fortin ficam de guarda perto do bebê. O Magrin anda em volta da casa o tempo todo.
- **Gordin**: rola 3 vezes na direção do player, com faixa vermelha avisando, e fica parado onde a última rolada terminou (não volta ao lugar). Atropelou o player: arremessa bem longe (~600 px, para na parede da casa) e atordoa 2,1 s. Atropelou um irmão: tira 8% da vida dele, empurra e atordoa 1,8 s ("FOI MAL, MANO!"); se era a vez do irmão, ela acaba.
- **Magrin** (peças do GIF: idle, pernas, morto, dano, arma):
  - Idle parado com o olho aberto, piscando de vez em quando; as pernas dão o passo quando ele anda.
  - Levou tiro: faz a pose de dano por um instante, e tomar tiro durante a mira atrasa o disparo (no máximo 1,2 s).
  - Morreu: fica deitado no chão (pose de morto) e a lápide aparece 1,2 s depois.
  - A thompson gira na mão e **foca o player**. Na vez dele, firma, mira o player com laser (trava um instante antes) e solta 3 rajadas de 3 balas.
  - Bala que acerta o player: **atordoa** (1,3 s), a arma vira para a casa e o Magrin solta uma rajada de 6 balas nela (essas não atordoam de novo). Errou o player: as balas seguem e podem acertar a casa.
- **Fortin** (peças do GIF dele: idle piscando, pernas, braços parados, modelo de posição, braços do agarrão, morte):
  - Idle com o olho sempre vermelho, piscando só de vez em quando; pernas andando; braços parados na mesma posição do modelo (os dois por cima do corpo).
  - Fora da vez dele, segue o Bebezinho. Na vez, persegue contornando a casa (não empaca mais na parede) e tenta 2 investidas (pisca vermelho antes). No bote abre os braços (arco + C); no agarrão só o laço com os dois braços em volta do player.
  - Pegou: o player aparece com o sprite de agarrado entre os braços dele (braço de trás atrás do player, o da frente por cima) e começa o QTE de cliques (painel da anaconda, um pouco mais fácil que antes). Soltou: ele perde 12% e fica tonto. Falhou: -2 corações e atordoado.
  - Morreu: animação de morte no chão e a lápide aparece 1,2 s depois.
  - Se apanhar fora da vez, é o próximo, mas nunca duas vezes seguidas.
- **Bebezinho**: voa rápido em volta da casa e pelo cenário (muda de sentido a cada 3–6 s). Não toma dano enquanto tiver mano ou lápide. Na vez dele, revive um mano de uma lápide (ajoelhado rezando) ou chora. Tiro nele enche o choro; cheio, ele chora (atordoa e dá manha aos manos) e o Fortin vem na hora atrás do player ("MEXEU COM O BEBÊ!"). Sem ninguém, foge e passa a tomar dano.
- **Sinergia entre os manos** (o player preso ou atropelado vira chance de bater na casa):
  - Fortin agarrou o player: o Magrin ou o Gordin (quem estiver vivo; se os dois, sorteado) ataca a casa. O Magrin mira a casa com laser e solta 6 balas; o Gordin rola direto nela (dano de rolada ×1,6).
  - Gordin atropelou o player e a rolada não vai pegar a casa: o Fortin ou o Magrin ataca a casa. O Fortin corre até a parede e dá uma porrada ("PORRADA!", 70 de dano).
  - Bala do Magrin atordoou o player: o próprio Magrin atira na casa (como antes).
- **Tiros do Magrin rebatíveis**: são amarelos com anel branco, iguais aos do revólver do Gavial Armado. Golpe de faca neles: "REFLETIU!", a bala volta teleguiada no Magrin e tira 4% da vida dele.
- **Choro estridente**: o Bebezinho tem um SFX próprio de choro (três soluços agudos com vibrato), na cutscene e sempre que chora.
- **Fase 2** (vida da família abaixo de 50%): banner "OS MANOS SE JUNTARAM!" e os manos passam a atacar em dupla ("DUPLA!"), sempre dois e nunca os três, revezando os pares. A sinergia continua valendo.
- **Bebezinho com sprites novos** (GIF dele: idle, pernas, manha/choro, rezando, desesperado correndo, morto, chupeta):
  - Anda no chão com as pernas do GIF (parado: chupando a chupeta; andando: pernas alternando). Na cutscene desce do céu e pousa.
  - Chorando usa a pose de manha; a chupeta sai voando girando e some. Revivendo um mano: ajoelhado rezando. Morto: deitado, sumindo aos poucos.
  - Sempre prioriza reviver: assim que aparece uma lápide, larga tudo (menos o choro) e vai rezar nela, sem esperar a vez.
  - Sozinho no fim da luta: corre desesperado (pose própria, com pernas) e a chupeta fica girando em volta dele. Se a chupeta encostar na casa, tira 8 de dano (no máximo a cada 0,5 s).
- **SFX dos manos**: grunhido grave do Fortin (começo da vez, agarrão, porrada na casa), risadinha "he-he-he" do Magrin (quando atordoa o player e quando vai na casa), impacto pesado do Gordin (fim de cada rolada, atropelo do player e de irmão).
- Cutscene: os cartões mostram só o nome (sem subtítulo), inclusive o do Bebezinho.
- Gordin não fica mais grudado na casa: a rolada só bate na casa se estiver indo na direção dela, e depois de bater ele quica 150 px para trás.
- **Jacarepédia**: Gordin, Magrin e Fortin ganham ficha própria na aba de chefões (vida, velocidade, dano, fraqueza e anotações). Cada um só entra quando é derrotado (vê-lo na tela não conta). A aba de chefões passou para 15 lugares (5 x 3) e a família aparece de corpo inteiro na foto. O texto do Bebezinho foi atualizado com as mecânicas novas.
- Árvores na frente da família ficam transparentes. O retrato de morte mostra o mano que destruiu a casa com o sprite novo (bala do Magrin agora mostra o Magrin).
- Testado: cutscene, turnos, Magrin em volta da casa, QTE, revive, tela de morte com o Fortin, sem erros.

## Loja do Bill variável: defesas e parceiros novos (depois da v0.45)

- **Vitrine por partida**: no começo de cada run o Bill sorteia o que vai vender. Ficam sempre as Placas de Metal e o Para-raio. Da barreira entram 2 entre Cercado, Arame Farpado, Trincheira e Estacas; do chão, 2 entre Minas, Armadilhas, Vespeiro, Lamaçal e Caldeirão de Óleo; da torre, 1 entre Besta no Telhado, Torreta Potente, Morteiro e Holofote; dos parceiros, 4 entre Primo Antony, Castores, Barata Joey, Tatu-Bola, Garça, Capivara e Macaco-Prego. A ordem em que as defesas vão liberando também muda. Nem toda run tem o cercado. *(regras mudaram; veja "Vitrine nova do Bill e parceiros novos" abaixo)*
- **Arame Farpado** (55/130/240): anel de arame no fim da terra. Não segura ninguém, mas quem passa fica lento e leva 14/22/34 de dano por segundo. Nível 1 cobre só os 4 lados e o nível 2 fecha o anel. Só tiro inimigo e explosão arrebentam os pedaços. No máximo vira CONSERTAR.
- **Trincheira** (50/115/210): 4 valas retas longe da casa (norte, sul, leste e oeste; as diagonais ficam abertas), com os sacos de areia do sprite do lado de fora.
  - Ao entrar o personagem afunda no buraco (as pernas somem na vala), toca um SFX de baque + acorde e aparecem setinhas douradas e um ícone de buff no HUD, sem texto.
  - Dentro da vala: +15/25/35% de dano e +20/35/50% de recarga.
  - Durante a wave (sem chefão), sair exige esquiva ou ficar ~0,3 s forçando o passo (escalando). Entre waves é livre.
  - O buraco usa o sprite de terra, levemente escurecido (montado em 9 partes no tamanho de cada vala) e o personagem fica sempre por cima dos sacos de areia.
  - Jacaré não fica lento: ele trava ~0,45 s para pular a vala.
- **Torreta Potente** (70/110/170/240/330/450, 6 níveis): minigun num tripé (sprite). A cada wave ela é colocada num lado sorteado da casa, longe o bastante para o telhado não esconder. Mira sozinha no jacaré mais perto, para qualquer lado, e dispara rajadas de 4 a 8 tiros (30 a 66 de dano cada). A cada 2 níveis a arma evolui e o sprite muda (3 armas).
- **Colmeia** (antigo Vespeiro; 40/85/140): 2 a 4 colmeias (sprite de colmeia no poste) em volta da casa. Quem passa perto fica lento e leva ferroada.
- **Baratas** (parceiro, 6 níveis: 45/70/110/150/210 e o upgrade final de 480), com sprites próprios (de lado e de frente):
  - nível 1: **Joey**, que só busca as caixas de munição e traz até você;
  - nível 3: chega o **Eddie**, que às vezes (7%) revira um jacaré morto, acha um kit médico e leva até a casa;
  - nível 5: chega o **Hal**, que busca os presentes;
  - níveis 2 e 4 deixam as baratas mais rápidas;
  - upgrade final: +5% de munição, +5% de cura nos kits e +5% de chance de relíquia nos presentes que elas trazem.
  - As baratas contornam a casa pelas quinas em vez de travar na parede.
  - Em jogo as baratas usam só o sprite de lado (parada fica num quadro fixo); o sprite de frente aparece só no ícone da loja.
  - Na Jacarepédia (aliados) cada barata tem a sua ficha (Joey, Eddie e Hal) com o sprite do jogo; Eddie entra no nível 3 e Hal no 5. A aba de aliados agora tem 12 lugares (4 x 3).
- **Arame Farpado com sprite**: o anel no fim da terra usa os 8 rolos de concertina (cada trecho pega o rolo da mesma direção). O trecho danificado vai ficando transparente e treme ao levar tiro.
  - Na loja o card muda conforme a próxima compra: BARATA JOEY (coleta munição), BARATA EDDIE (coleta kits médicos), BARATA HAL (coleta presentes), cada uma com o ícone de frente; o UPGRADE FINAL fica dourado como o das armas e mostra as três.
- **Dev panel**: a aba DEFESA lista todas as defesas (as novas incluídas) e uma seção PARCEIROS, com botões para pôr cada uma no máximo, "todas", "tirar defesas" e "tirar parceiros". Botões das que estão ativas ficam amarelos.
  - Consertos: minas, armadilhas, fogueiras e castores não funcionavam no campo de treino; as defesas novas que exigiam wave em andamento agora valem no treino; "tirar defesas" agora remove também cerca, Antony, castores, parede dupla e as novas.
- **Poças com sprite** (pequena e grande, animadas): o veneno usa a roxa, o fogo a laranja, o Lamaçal a de lama, o Slime Fatty deixa uma de slime ao estourar e jacaré congelado ganha uma de gelo embaixo.
- **Tatu-Bola** (parceiro, 65/135/230): rola em volta da casa sem parar, atropelando e empurrando quem estiver no caminho. *(removido depois; veja abaixo)*
- **Estacas** (45/105/190): espinhos (sprite) em volta da casa, inclinados para fora nos lados. Quem encosta leva 35/55/80 de dano e é jogado para trás. Cada uma aguenta 3/5/7 pancadas e é reposta a cada wave.
- **Lamaçal** (35/75/130): 3, 5 ou 6 poças de lama (um pouco menores) em volta da casa onde o jacaré anda devagar. A poça fica parada e só borbulha quando tem jacaré andando em cima. No nível 3, às vezes ele atola e fica parado 1 s.
- **Caldeirão de Óleo** (55/120/210): dois caldeirões no telhado. Jacaré colado na parede leva um banho de óleo fervendo, com 60/90/130 de dano em área, e pega fogo. *(removido depois; veja abaixo)*
- **Morteiro** (75/160/280): atrás da casa, atira uma granada em arco no maior grupo de jacarés (70/110/160 em área). Não acerta quem está colado na casa. Não arrebenta o arame.
- **Holofote** (60/130/230): lanterna (sprite) fixa no telhado, girando e varrendo o pântano. Quem a luz pega fica cego (parado) por 0,6 s e leva dano por segundo. No nível 3 a luz queima.
- **Defesas sem sobrepor**: no começo de cada wave as defesas do chão (torreta, espinhos, lama, colmeias, fogueiras, minas e armadilhas, nessa ordem) procuram um lugar livre mais longe da casa, sem encostar umas nas outras, nas valas, na cerca, no arame ou no telhado. Podem sair um pouco da areia. Comprar uma barreira nova reorganiza o resto na hora.
  - Com Cercado, as valas da Trincheira ficam por dentro da cerca.
  - O Velho Bill escolhe a vaga com menos defesas: à direita ou à esquerda da casa, mais perto ou mais longe, mais acima ou mais abaixo. Chega e vai embora pelo lado onde estacionou.
- **Garça** (parceiro, 55/120/210): voa em volta da casa e mergulha no jacaré mais perto dela, de preferência nos atiradores e nos filhotes. *(removido depois; veja abaixo)*
- **Capivara** (parceiro, 6 níveis): veja "Capivara e morteiro com sprites" logo abaixo.
- **Macaco-Prego** (parceiro, 50/110/195): fica no telhado jogando coco nos jacarés, que levam dano e ficam tontos. *(removido depois; veja abaixo)*
- Baratas, Tatu-Bola, Garça, Capivara e Macaco-Prego entram na aba de aliados da Jacarepédia quando comprados.

## Capivara e morteiro com sprites (depois da v0.45)

- Sprites novos em `sprites/defesas/`: `morteiro.png` e `capivara.gif` (2 quadros). Vão embutidos em base64 no jogo (`MORT_IMG`, `CAPI_IMG`), como os outros, para funcionar abrindo pelo arquivo.
- **Morteiro:** o tubo azul na base de madeira fica no lugar do desenho antigo, atrás da casa. No tiro ele dá um coice (achata um pouco), e a granada e a fumaça saem da boca do tubo. O ícone da loja usa o mesmo sprite.
- **Capivara, rework (6 níveis: 50/75/110/150/200/260):** a cada 2 níveis ela cresce e muda de sprite.
  - **Bebê Capi** (níveis 1 e 2), **Capivara** (3 e 4) e **Vovô Capi** (5 e 6).
  - Na loja, o card mostra o nome e a cabeça (as cabeças do lado esquerdo do GIF) da capivara da próxima compra. O botão diz CRESCER quando a compra troca de estágio.
  - No começo de cada wave ela sorteia um lado, anda até lá (sprite andando, 2 passos) e senta (sprite sentada), olhando para fora da casa.
  - Jacaré que chega perto dela **fica parado** na frente, olhando para ela (não é lentidão), soltando uns coraçõezinhos.
  - Depois de um tempo ele ignora a capivara de vez e segue andando.
  - Por nível: alcance de 120 a 225 px, até 3/4/5/6/8/10 jacarés parados ao mesmo tempo, por 2,5/3,2/3,8/4,5/5,2/6,5 s.
  - Chefões não param.
  - **Saiu:** a cura da casa e a lentidão em volta dela.
- Jacarépedia (aliados) com o texto novo.
- Testado no navegador:
  - a capivara anda até o ponto sorteado e senta;
  - num grupo de 6 jacarés, 5 pararam (o limite do nível 3) e seguiram depois do tempo;
  - jacaré sozinho fica totalmente parado (num grupo, os de trás ainda empurram um pouco os da frente);
  - os 3 estágios andando e sentados, os ícones da loja e o morteiro atirando;
  - sem erros no console.

## Vitrine nova do Bill e parceiros novos (depois da v0.45)

- **Vitrine por run** (`ROSTER_POOLS`, `rollRoster`):
  - **Barreira, 1 por run:** Cercado, Arame Farpado, Trincheira ou Estacas.
  - **Defesas simples, 2 por run:** entre Minas, Armadilhas, Colmeia, Lamaçal, Besta no Telhado, Torreta Potente, Morteiro e Holofote.
  - **Parceiro, 1 por run:** Primo Antony, Baratas, Capivara, Sapo-Boi, Tartaruga-Mordedora ou Tio Tinga.
  - Sempre: Placas de Metal, Para-raio e o Filhote de Açu (pela cauda).
  - **Castores (Carpinteiro) e Parede Dupla** saíram do sorteio: aparecem em toda run, do 2º cenário em diante.
  - Ordem de liberação na aba Defesa: placas, barreira e 1ª simples na 1ª visita; para-raio na 2ª; 2ª simples na 3ª.
- **Removidos:** Caldeirão de Óleo, Garça, Macaco-Prego e Tatu-Bola (loja, código, Jacarépedia e painel dev).
- **Parceiros novos** (os sprites ainda são pixel art provisória desenhada no código):
  - **Sapo-Boi** (55/120/210):
    - fica num canto da casa e, a cada 9 s, pula para outro canto;
    - lambida no jacaré mais perto a cada 2,6/2,0/1,5 s: 30/50/75 de dano e veneno;
    - o jacaré lambido fica ZONZO e anda cambaleando para longe da casa por 1,4/1,9/2,4 s;
    - no nível 3, ENGOLE inteiros os pequenos ("GULP!"): rushers de todos os cenários, esqueletos e slimys.
  - **Tartaruga-Mordedora** (60/130/220):
    - anda devagar até o jacaré mais perto de morder a casa e trava a boca nele ("NÃO SOLTA!");
    - ele fica preso no lugar por 3/4/5,5 s levando 18/30/45 de dano por segundo (elites ficam metade do tempo);
    - depois ela solta e procura o próximo. Sem ninguém por perto, volta para o lado da casa.
  - **Tio Tinga** (60/140/230): jacaretinga aposentado de chapéu de palha.
    - A cada 14/11/8 s sai de trás da casa até o maior grupo de jacarés e grita "PSIU! FESTA NO BREJO!".
    - Até 3/5/7 jacarés vão atrás dele em fila, sem morder nada, para longe da casa, por 4/5/6 s.
    - No fim ele volta correndo, e os enganados ficam tontos 0,9 s ("ENGANADO!").
  - Os três têm ficha na aba Aliados da Jacarépedia e botões na aba DEFESA > PARCEIROS do painel dev.
- Testado no navegador:
  - sorteio da vitrine (6 sorteios conferidos);
  - sapo lambendo, deixando zonzo e engolindo rusher;
  - tartaruga prendendo por 4 s e soltando;
  - Tio Tinga levando 5 jacarés para longe e voltando;
  - loja com os ícones novos;
  - sem erros no console.

## Sapos, Mordedora e Tio Tinga com sprites (depois da v0.45)

Os três parceiros novos ganharam sprites (`sprites/defesas/sapos.gif`, `mordedora.gif` e `tio-tinga.gif`, embutidos em base64) e passaram a ter 6 níveis.

- **Sapos** (50/80/115/155/200/260): a cada 2 níveis vem um sapo novo, e cada um faz o que o anterior fazia.
  - **Sapo Cururu** (níveis 1 e 2): lambida simples (dano e um tranquinho).
  - **Rã Ponta-de-Flecha** (níveis 3 e 4): a lambida envenena.
  - **Sapo-Boi** (níveis 5 e 6): engole os filhotes inteiros ("GULP!"): os da ninhada e os pequenos de cada cenário (rusher, dasher, blade, icecaster, esqueleto e slimy). Ele prefere mirar nos filhotes e abre a boca na lambida.
  - Ficam sentados num canto da casa e pulam para outro canto de tempos em tempos, com a animação de pulo do GIF. A língua é o sprite do GIF esticado até o alvo.
  - Na loja, o card mostra a cabeça e o nome do sapo da próxima compra, e o botão diz TROCAR DE SAPO quando muda o estágio.
  - Saiu o "zonzo, anda pra longe" da versão anterior.
- **Mordedora** (60/90/130/170/220/280): os upgrades só aumentam a mordida (35 a 165) e a velocidade (80 a 150).
  - Caça o jacaré mais perto da casa. Quem fica a menos de 170 px dela **foge desesperado** (corre mais rápido, para longe dela, suando, com um "!!").
  - Chegando a 170 px, ela dá um bote rápido e morde ("NHAC!").
  - Sprites: parada, andando (2 passos) e mordendo.
  - Não prende mais ninguém.
- **Tio Tinga** (60/90/130/170/220/290; leva de 2 a 8 jacarés, por 3,5 a 6,5 s, a cada 15 a 7 s):
  - Nível 3 põe o chapéu de palha, e nível 5 acende o cachimbo, no sprite e no ícone da loja.
  - Andando, usa o corpo e as pernas do GIF; parado, o sprite em pé.
  - A **festa** é bem chamativa:
    - globo de festa girando em cima dele, com 6 feixes coloridos varrendo o chão;
    - luzes coloridas no chão embaixo de cada um;
    - confete e notas ♪;
    - o Tio vai dançando, virando de um lado para o outro e quicando;
    - os jacarés da fila vão dando pulinhos (`e.partyZ`) e correm para alcançar a festa.
- **Lentidão da lama** é marrom: os jacarés ficam com um tom marrom e pingam lama (`e.mudT`). Antes usava o azul do gelo.
- **Lentidão do arame** não tem cor: o jacaré só treme e pisca quando leva o dano (`e.wireT`).
  - Lama e arame não contam mais como "lento" para as sinergias de gelo.
- Testado no navegador:
  - sapo-boi engolindo filhote e rushers e envenenando o grandão;
  - jacarés fugindo da mordedora e as mordidas;
  - festa do Tio Tinga com 6 jacarés;
  - os 3 estágios de cada um e os ícones da loja;
  - lama marrom e arame sem cor;
  - sem erros no console.

## Ajustes dos parceiros, loja dourada e Jacarépedia

- **Loja sem `undefined`/`NaN`**: no nível máximo o card mostra o texto do último upgrade (sem a seta "antes → depois") com o selo **★ NÍVEL MÁXIMO ★** em dourado.
- **Upgrade final sempre dourado**: armas, baratas e qualquer defesa ou parceiro com 2 níveis ou mais. O último quadradinho é dourado e o ícone ganha um palco dourado. O botão do último nível vira **UPGRADE FINAL**.
- **Textos curtos**: arame, trincheira, torreta, colmeia, estacas, lamaçal, morteiro, holofote, capivara, sapos, Mordedora, Tio Tinga e baratas agora mostram só o número que importa e o que muda no nível.
- **Parceiros contornam a casa** (`partnerMove`): andam por fora do desenho da casa e viram nas quinas, nunca por cima dela. Nenhum lugar de descanso fica escondido atrás da casa.
  - Capivara, Mordedora e Tio Tinga moram na frente.
  - Os sapos usam as 4 quinas por fora e só pulam para o canto vizinho.
  - A capivara anda um pouco mais rápido (90).
- **Tio Tinga** tem o tamanho do Antony (sc 4). A festa virou **boteco**:
  - saem o globo de discoteca, as luzes coloridas e o confete;
  - entram um brilho quente de lampião, canecos de chope com brinde de vez em quando e um "SAÚDE!" ou ♪ ocasional;
  - a turma balança de leve em vez de pular.
- **Mordedora** é mais rápida desde o nível 1 (120 → 190) e enxerga mais longe (650). Ela escolhe um jacaré e o persegue por até 9 s, mesmo que ele fuja até 1100 de distância da casa.
- **Primo Antony**: 6 níveis (30, 60, 95, 135, 180, 240). Recarga cai de 0,85 s para 0,45 s e os tiros por rajada são 1, 1, 2, 2, 3, 3. Ganha o capacete no nível 3 e o colete no nível 6 (máximo).
- **Jacarépedia**: a aba Aliados agora tem 16 lugares. Cada parceiro novo tem a própria ficha, com o sprite do jogo:
  - Bebê Capi, Capivara e Vovô Capi;
  - Sapo Cururu, Rã Ponta-de-Flecha e Sapo-Boi;
  - Mordedora e Tio Tinga.
  - Cada estágio aparece quando o item chega ao nível 1, 3 ou 5.

## Gavial roxo, bossfight sem parceiros e parceiros na Jacarélandia

- **Gavial Armado agora é roxo.** A folha nova (`sprites/boss/gavial/folha.gif`) tem o mesmo layout da antiga, então os sprites embutidos foram repintados com o mapa de cores tirado dela:
  - 4 cores do corpo passam de azul para roxo; olhos, armas e efeitos ficam iguais;
  - a lâmina da katana continua azul-clara (igual à `katana-limpa-original.png` enviada);
  - ícones da barra de vida trocados pelos novos (fase 1 e fase 2);
  - textos e rastros dele ("HAHAHA!", "VEM CÁ!", título, rastro da esquiva e moldura do agarrão) ficaram roxos; o tiro da uzi continua azul;
  - os PNGs azuis antigos foram guardados em `sprites/boss/antigo/gavial-azul/`.
- **Parceiros fogem em qualquer bossfight** (`partnerFleeBoss`), não só do Açu:
  - capivara, sapos, Mordedora, Tio Tinga, baratas e castores gritam "!!" e correm suando para o mesmo canto do Antony e do filhote;
  - quando o chefão cai, cada um volta para o seu lugar;
  - a festa do Tio Tinga acaba na hora em que o chefão chega;
  - o Antony agora diz "CHEFÃO! Tô fora, primo!".
- **Chefões esmagam as defesas** (`bossWreck`). Por onde o chefão passa:
  - cerca e arame quebram em 2 pancadas;
  - estacas, colmeias e armadilhas somem na hora (com "CRAC!", "PLOFT!" e "CLANC!");
  - as poças de lama se espalham e somem.
- **Jacarélandia:** os parceiros novos aparecem depois de comprados na carroça do Bill, cada um com a cutscene e o comentário do Bill:
  - Joey, Eddie e Hal dão voltas na carroça;
  - a capivara e a filhote ficam de molho na beira do lago;
  - o sapo fica numa poça, com uma mosca rondando;
  - a Mordedora toma sol na poça de baixo;
  - o Tio Tinga tem um boteco com barril e caneco.
  - Só conta compra feita a partir desta versão (o save antigo não marcava esses parceiros).

## Trincheira de verdade, Bill afastado e cheat das cutscenes

- **Trincheira bloqueia 50% dos tiros**: tiro de jacaré que passa pelos sacos de areia tem metade de chance de parar ali ("BLOQUEOU!", poeira e som de madeira). O card da loja avisa.
- **Só se entra pelo lado de dentro**: os sacos de areia são parede para quem está do lado de fora. Quem vem de fora ou pela ponta da vala para nos sacos, mesmo esquivando. Do lado da casa a entrada é livre, como antes.
- **Buraco com cara de chão cavado**: o sprite repetido deu lugar a um buraco gerado em pixel art:
  - borda torta e cantos arredondados;
  - parede de terra no fundo e chão escuro com pedrinhas;
  - terra revirada em volta da beirada.
- **Mais longe da casa**: a vala de cima subiu 56 px (era a mais colada no telhado) e a de baixo desceu 12 px. As laterais já ficavam na beira da clareira de areia e não dava para afastar mais.
- **Velho Bill sem sobrepor as defesas**:
  - escolhe entre mais lugares (acima e abaixo da vala lateral) e evita vala, sacos de areia, arame e os lugares dos parceiros;
  - minas, armadilhas, colmeias e estacas pesam menos, porque são pequenas;
  - ele nunca estaciona fora da clareira se houver outra opção, e fica a 60–230 px da parede.
- **Cheat `cutscene`** (temporário, como o `bichos`): digitar em qualquer tela libera todos os parceiros na Jacarélandia até recarregar a página, sem salvar nada. Ele repete uma vez as cutscenes dos parceiros: filhote, Antony, castores, baratas, capivara, sapo, Mordedora e Tio Tinga. Na Jacarélandia elas começam na hora; fora dela, na próxima vez que entrar.

## Trincheira com 6 níveis

- A trincheira agora tem **6 níveis**, e os sacos de areia mudam a cada 2 (`sprites/defesas/trincheira-niveis.png`, 3 conjuntos de topo, base, esquerda e direita):
  - níveis 1–2: saco claro (o de antes);
  - níveis 3–4: saco de tijolo, mais alto;
  - níveis 5–6: muralha escura.
- **Preços**: 50, 80, 120, 165, 220, 290.
- **Na vala, por nível**: +15/20/25/30/35/45% de dano e +20/27/35/42/50/60% de recarga.
- **Tiros bloqueados**: 50% nos níveis 1–2, 60% nos níveis 3–4 e 70% nos níveis 5–6. A hitbox e o bloqueio acompanham o tamanho dos sacos de cada estágio.
- **Loja**: o botão diz **REFORÇAR** quando o próximo nível troca os sacos, e o efeito mostra "SACOS NOVOS". O ícone mostra o saco do estágio atual.

## Boss Run renovado, Bill fixo e chefões em destaque

- **Dicas de botões:** só aparecem na primeira partida com cada personagem (flag `tip_<personagem>` na metaprogressão). No Boss Run nunca aparecem.
- **Trincheira fora do jogo:** saiu do sorteio de barreiras (`ROSTER_POOLS.bar`), da lista de defesas e da loja (`show: () => false`). O código continua guardado.
- **Carroça do Bill:** sempre no mesmo lugar, no canto de cima à direita da casa, em cima da areia (`BILL_FIX`). A escolha antiga ficou em `billPickSpot0`.
- **Ícones:**
  - Placas de Metal ganharam ícone novo (barras de metal, 32x32).
  - Castores aparecem na Jacarépedia (os dois, costas com costas).
  - A carta do Pacto do Diabo não vira mais a Luva de Couro depois da escolha: guarda a relíquia em `pact.devilLast`.
- **Gavial armado:** a mão de trás agora é roxa, como o resto dele.
- **Ranking:** voltar rápido para a Jacarélandia ou para o menu não deixa mais o ranking abrir por cima. Cada partida nova invalida o carregamento anterior (`lbGen`).
- **Boss Run:**
  - Agora tem 8 chefões: Bebezinho e os Manos (wave 99) e Purussaurus (wave 110) entraram. A grade passou para 4x2.
  - Cada chefão aparece com o retrato da barra de vida, o nome e o subtítulo. Quem ainda não foi encontrado aparece em silhueta.
  - Clicar num chefão abre a confirmação "A SUA BUILD VAI SER ALEATÓRIA · tem certeza?" (SIM, LUTAR / VOLTAR, ENTER / ESC).
  - Introdução própria antes da luta: mostra o retrato do chefão, os ícones das cartas sorteadas (com o nível) e as relíquias. O mundo espera o clique.
  - Relíquias da build: de 1 (Açu) até 5 (Purussaurus), sorteadas só entre as que o jogador já achou (Jacarépedia). As malditas não entram.
- **Chefões em destaque:**
  - Sempre desenhados por cima do cenário (árvores, objetos). O jogador fica na frente quando está abaixo deles. A anaconda continua se enrolando normal.
  - Contorno brilhante na cor de cada chefão.
  - Luz própria: recortam a escuridão em volta, de dia e de noite, com um brilho colorido.

## Loja em etapas, O Bill Indica, vender relíquias, fiado, contratos e o Contrabandista

- **Ícone das Placas de Metal** maior (escala 3), parecido com o do cercado.
- **Abas que destravam aos poucos** (`MERCH`, `shopTabs()`):
  - 1ª visita: só ARMAS e DEFESA.
  - A partir da 2ª visita: PARCEIROS e VENDER. O Bill avisa uma vez.
  - No treino continua tudo no Bill, com relíquias.
- **O BILL INDICA** (`billPick()`):
  - Um item ou serviço por vez, recalculado a cada compra.
  - Prioridade: curar a casa se estiver abaixo de 60%, depois Placas de Metal, depois subir a arma inicial, depois a primeira barreira, depois o primeiro parceiro, e por fim o mais barato.
  - Ao abrir a loja, o Bill fala qual levaria e já abre na aba do item.
  - O selo dourado aparece como fita embaixo do ícone na lista e em cima do card.
- **Lista ordenada:** o que dá para comprar fica em cima, o que é caro demais no meio (apagado) e o que já foi comprado ou está bloqueado embaixo.
- **VENDER** (aba do Bill e do Contrabandista):
  - Cada relíquia que você tem vira uma linha com "+N" dentes.
  - O Bill paga 40% do preço (60% nas malditas). O Contrabandista paga 55% (90% nas malditas).
  - Vender uma maldita tira a desvantagem junto.
  - A Cauda Longa (feita pelo Bill) foi para a aba ARMAS.
- **FIADO** (serviço, a partir da 2ª visita): adianta `20 + 8 × visita` dentes. Na próxima visita o Bill cobra 1,5x do que der; enquanto houver dívida, não tem fiado novo.
- **CONTRATO DO BILL** (serviço, a partir da 2ª visita):
  - Um por visita, vale até o Bill voltar, e ele paga na chegada.
  - Tipos: matar N jacarés (calibrado pela média da partida), matar N no golpe, matar N elites (a partir da wave 12) e terminar toda wave com a casa acima de 50%.
  - Barra no canto de cima à esquerda, com "CONTRATO CUMPRIDO!" ou "CONTRATO PERDIDO".
- **O CONTRABANDISTA** (`sprites/contrabandista/folha.png`, 4 quadros de 32x32):
  - Aparece numa nuvem de fumaça a cada 2 visitas do Bill (2ª, 4ª, 6ª...), no canto de cima à esquerda da casa, com lampião azul à noite.
  - Vende as relíquias (4 por visita, a trancada volta na próxima vez que ele vier) e também compra.
  - Na loja, retrato com o casaco aberto e falas próprias. Vai embora junto com o Bill.

## Contrabandista: cutscene, casaco e loja própria (e o travamento da venda)

- **Travamento ao vender:** o botão VENDER do card procurava a relíquia só na lista de itens da loja, não achava e quebrava o jogo. Agora procura também nas relíquias à venda.
- **Folha do sprite** refeita a partir dos 2 quadros do GIF: em cima, casaco fechado (2 quadros); embaixo, casaco aberto (2 quadros).
- **Casaco:** só abre com o jogador perto, ou com a loja dele aberta. Abre e fecha com uma estufada rápida e som de pano; ao abrir, as relíquias tilintam.
- **Chegada:**
  - Ele vem andando de fininho da mata pela esquerda até o canto de cima à esquerda da casa, com passinhos abafados.
  - Na primeira vez da partida é uma cutscene: faixas de cinema, câmera nele, som de chegada (zumbido grave, vento e quatro notas descendo) e a fala "psst... ei, garoto...". Clique ou E/ENTER/ESPAÇO pula.
  - Nas outras vezes ele só chega andando, com o som e um aviso.
- **Loja própria:**
  - Tecido escuro com costura azul tracejada no lugar da madeira, e etiquetas azuladas nos itens.
  - Fundo azul-escuro com o brilho do lampião, balão de fala azulado e aba ativa azul.
  - No alto da coluna, um varal com as relíquias da visita balançando.

## Contrabandista: animações certas e botão no painel dev

- **Folha nova** (`sprites/contrabandista/folha.gif` → `folha.png`, 128x64): 4 colunas (parado, andando, abrindo, aberto) com 2 quadros cada (linhas).
  - **Parado:** alterna os 2 quadros devagar.
  - **Andando:** troca de quadro conforme anda, na chegada.
  - **Abrindo:** toca quando o jogador chega perto (~0,3 s), e ao contrário quando ele se afasta.
  - **Aberto:** em loop enquanto o jogador está perto e no retrato da loja.
- **Painel dev** (aba JOGO, seção VELHO BILL): botão "chamar o Contrabandista".
  - Ele chega na hora, sempre com a cutscene; clicar de novo manda ele embora.
  - Funciona também no treino e sem o Bill, e sorteia relíquias se não houver.

## Sem sobreposição, sem fiado, e relíquias e eventos que conversam entre si

- **Sobreposição:** o Contrabandista (com o casaco aberto, que é largo) e o Bill agora são sólidos.
  - O jogador desliza em volta deles em vez de entrar no sprite.
  - Enquanto o Contrabandista chega andando, ele não bloqueia ninguém.
- **Fiado removido** dos serviços do Bill.
- **Relíquias novas** (loja do Bill e do Contrabandista):
  - **APITO DE CAÇA** (85): parceiros +30% de dano (Antony, Sapo, Mordedora, Filhote de Açu).
  - **COLEIRA DE DENTES** (70): +3 dentes por wave para cada parceiro que você tem.
  - **LATA DE GRAXA** (85): defesas +25% de dano e cercas com +25% de vida.
  - **CAIXA DE FERRAMENTAS** (75): no começo de cada wave, cercas e arame recuperam 30% da vida.
  - **BALANÇA TORTA** (65): relíquias vendem por +50% e o Contrabandista cobra 15% menos.
  - **ESPELHO DE BOLSO** (110): +2% de dano em tudo para cada relíquia que você tem (até +30%).
  - **ALMANAQUE** (70): eventos acontecem com o dobro de frequência e rendem +50% de dentes.
- **Eventos novos** (todos os cenários; só aparecem quando fazem sentido):
  - **NOITE DE FESTA** (precisa de parceiro): parceiros com o dobro de dano, jacarés em bando e mais rápidos.
  - **FERRUGEM** (precisa de defesa): defesas com metade do dano, jacarés com -25% de vida.
  - **PRAGA DE CUPIM** (precisa de cerca ou arame): cupins roem cercas e arame a wave toda (até 15% da vida), e vêm menos jacarés.
  - **NOITE DO CONTRABANDO** (a partir da wave 10 do cenário): abata 20 jacarés e ganhe uma relíquia; sem relíquia disponível, ganha 60 dentes.
  - **BRILHO DAS RELÍQUIAS** (precisa de 3 relíquias): +3% de dano por relíquia nesta wave, jacarés com +25% de vida.
- Os efeitos se somam: Apito + Festa dá 2,6x de dano nos parceiros; Graxa ameniza a Ferrugem; Espelho + Brilho fica bem forte com muitas relíquias.

## Interface mais limpa: fonte pixel própria, cartas novas e uma coisa por vez na tela

- **Fonte Gator Pixel** (`fontes/gator-pixel.ttf`, gerada por `fontes/gerar-fonte.py`): fonte em pixel art própria, 5x7, com minúsculas, acentos do português e cedilha.
  - Vai embutida no `index.html`.
  - Os tamanhos são sempre múltiplos de 8, para os pixels ficarem nítidos.
  - Usada no HUD, nas cartas, nos títulos das telas de escolha, na gaveta do Bill e nas dicas da Jacarélandia.
- **HUD:** os painéis perderam a caixa com moldura. Agora são uma sombra escura escalonada em pixel; um traço de cor embaixo só aparece quando importa (sem munição, golpe pronto).
- **Cartas** (bônus inicial, relíquia e upgrades):
  - Moldura em pixel com sombra dura e uma fileira de dentes de jacaré no topo; sem brilho, gradiente nem fitas.
  - O ícone fica numa janelinha escura.
  - O título é maior que a descrição e quebra em 2 linhas se precisar.
  - As cartas de upgrade levam uma etiqueta pendurada no topo (ÉPICO · ESCOPETA, SUPER...), e o custo aparece como "▼ CUSTO".
  - Saiu o "clique ou tecla N" de todas as escolhas (bônus, relíquia e cartas da noite), e a linha do pântano da partida saiu do bônus inicial.
- **Escolha de personagem:**
  - Sem o botão ESCOLHER, a dica ENTER, o "ESC voltar" e o nome embaixo do retrato.
  - Clicar de novo no retrato em foco (ou ENTER) começa; uma dica à direita da faixa explica isso.
- **Jacarélandia:** saiu o "entre em casa para começar". No canto inferior direito, um objetivo em pixel: "entre na cabana para começar a partida", que vira "aperte E para entrar" perto da porta.
- **Visita do Bill:** sem o banner grande "ENTRE EM CASA".
  - A gaveta roxa diz "falar com o Bill" ou "entrar em casa", conforme o momento, e dá um pulinho quando você tenta sair antes.
  - Fica acima da linha do HUD de baixo.
- **Uma coisa por vez:** com cartas, pacto da noite, inventário ou pausa abertos, o HUD sai de cena. Pausar no meio de uma escolha esconde as cartas e deixa só o menu, com o fundo mais escuro.

## Ajuste das cartas e da Jacarélandia

- **Cartas de upgrade:**
  - Voltaram os tamanhos de antes: ícone grande (até 40% da altura) e título em 16 px. Se o título não couber, quebra em 2 linhas para baixo.
  - Saiu a fileira de dentes (triângulos) do topo de todas as cartas.
- **Bônus inicial e relíquia:** o layout antigo voltou (medalhão redondo ou vitrine quadrada, faixa com o nome, descrição e custo), só que mais simples.
  - Moldura em pixel, sem brilho, gradiente, losangos nos cantos ou pontas de fita.
  - Continuam sem "clique ou tecla N" e sem a linha do pântano.
- **Jacarélandia:**
  - Saiu a dica "clique em X de novo para jogar" da tela de escolha; clicar de novo no retrato em foco continua começando.
  - Andando, o aviso no canto inferior direito é só "entre na cabana", em roxo, sem fundo nem ícone, e não muda perto da porta.

## Cartas de upgrade de volta ao tamanho antigo, faixas de cinema e saída do Contrabandista

- **Cartas de upgrade:**
  - Voltaram os parâmetros de antes: ícone, título e descrição nos tamanhos antigos, agora na fonte pixel. A moldura tem cantos escalonados em pixel.
  - Voltaram o brilho e a faixa de luz passando nas cartas épicas, super e de evolução.
  - Saiu o texto da tag ("+1 CHUMBO"). No canto de cima à direita fica o ícone da tag, que pisca na cor dela quando a carta liga um bônus.
  - A etiqueta do topo (◆ ÉPICO · ESCOPETA ◆) se centraliza no espaço que sobra ao lado do ícone.
- **Faixas de cinema:** mais altas (11% da tela), pretas, e o HUD some enquanto elas estão na tela (Bill, Contrabandista, chefões).
- **Jacarélandia:** "entre na cabana" passou para o canto inferior esquerdo.
- **Visita do Bill:** saiu a gaveta "falar com o Bill"; a gaveta roxa só aparece depois da loja, com "entrar em casa".
- **Contrabandista:** no fim da visita, sai correndo para a esquerda, virado, com passinhos e poeira, e some na mata.

## Ícones novos das tags, dica no hover e loja sem avisos

- **Ícones das tags** trocados pela folha nova (`sprites/interface/icones-tags.png`, 5 x 2 de 16 px, na ordem chumbo, lâmina, fortaleza, ganância, veneno, fogo, gelo, explosão, rajada, precisão). Valem em todo lugar que mostra tag.
- **Cartas de upgrade:**
  - O ícone da tag no canto de cima à direita ficou sem fundo.
  - Passar o mouse nele abre uma caixinha com o nome da tag, o nível agora → com a carta, e o próximo bônus a ligar.
- **O BILL INDICA:** virou um selo pequeno e discreto ("★ BILL INDICA" em fonte pixel numa plaquinha escura), sem pulsar nem girar.
- **Na hora da loja, nada por cima:**
  - A gaveta "entrar em casa" saiu.
  - Os avisos grandes (banners) não aparecem durante a visita do Bill e do Contrabandista. A tecla E e o balão de fala continuam.

## Anúncios grandes com faixas pretas e batida de volta

- **Faixas de cinema:**
  - Os anúncios grandes (DEFENDA SUA CASA, WAVE X, nomes dos chefões) ganharam faixas pretas sólidas, que descem rápido e cobrem o HUD.
  - O HUD some enquanto o anúncio está na tela.
  - O anúncio agora é desenhado depois do HUD (antes era desenhado no meio dele, e as faixas semitransparentes deixavam o HUD aparecer).
- **Título:** mesma fonte, tamanho e cores de antes. Entra enorme e bate no lugar, e agora a tela treme no instante da batida.

## Zoom da câmera

- **Voltar ao menu:** o zoom volta ao padrão sempre que troca de modo (menu, Jacarélandia, partida nova). O menu não fica mais ampliado.
- **Roda do mouse bloqueada** com inventário, Jacarépedia, história, opções, pacto, escolha de personagem, quadro da Jacarélandia, abertura, viagem para dentro de casa ou anúncio grande na tela. Continua bloqueada na loja, nas cartas, na pausa e nas cutscenes, como antes.

## Aba CONTRATOS no Bill, sem VENDER, e acertos de HUD

- **Loja do Bill:**
  - A aba VENDER saiu do Bill. O Contrabandista continua comprando relíquias.
  - No lugar dela entrou a aba **CONTRATOS**, destacada com moldura verde que pisca enquanto você não tem contrato.
  - A cada visita (a partir da 2ª), o Bill oferece 3 contratos de tipos diferentes: CAÇADA (mate X jacarés), NA FACA (mate X no golpe), CABEÇA GRANDE (mate X elites), CASA EM PÉ (casa acima de 50% em toda wave).
  - Você aceita um por vez: depois de aceitar, ele fica como ACEITO e os outros como OCUPADO. O pagamento continua na volta do Bill.
  - O contrato saiu da lista de serviços.
- **O BILL INDICA:** selo na fonte pixel em tamanho nativo, sem escala, nítido. Na lista ele fica colado à esquerda do item e não é mais cortado.
- **Cartas:** a etiqueta (◆ ÉPICO · ESCOPETA ◆) voltou a ficar no meio da carta. Ela encolhe se for encostar no ícone da tag.
- **Setas de onde vêm os jacarés:** a de baixo agora fica acima do ícone do poder, e as setas são desenhadas por baixo do HUD.

## Contratos de verdade, Açu brilhando só na fase 2

- **Aba CONTRATOS com layout próprio:**
  - Três papéis de contrato lado a lado, ocupando a lista e o painel. Cada papel tem o cabeçalho do Bill, o nome do contrato, o objetivo, a frase do Bill e a recompensa.
  - O botão ACEITAR funciona, e clicar no papel também aceita.
  - O contrato aceito ganha o carimbo vermelho ASSINADO. Os outros escurecem e mostram UM POR VEZ.
  - A descrição não fala mais "eu pago X dentes quando chegar"; a recompensa aparece só no rodapé do papel.
  - O aceitar não funcionava antes porque o botão só procurava itens da loja e de venda.
- **26 tipos de contrato**, com o nome dos inimigos do cenário atual (Jacaré/Croc/Toasted/Caiman/Megagator e assim por diante):
  - Caçada, Na Faca, Cabeça Grande (elites), Limpeza, Couro Duro, Atiradores, Pernas Longas e Sem Remédio (um para cada tipo de inimigo).
  - Churrasco (queimando), Veneno na Água, Geladinho (lentos ou congelados).
  - Chumbo Grosso, Ratatá e Duelo (por arma).
  - Na Porta (perto da casa), Olho de Lince (longe de você), Chuva de Dentes (5 abates em 2 s).
  - Faca no Couro e Corta Essa (tanques e atiradores no golpe).
  - Casa em Pé, Casa Nova (acima de 80%), Porta Fechada (wave sem mordida na casa).
  - Cofrinho (junte dentes), Mostra o Poder, Só na Bala (wave sem golpe), Noite Cheia (abates numa wave só).
  - Os de fogo, veneno e gelo só aparecem se você tiver a tag. Os de arma só aparecem se você tiver a arma, e o de elites a partir da wave 12.
- **Contrato cumprido:** toca um brilho agudo (arpejo e cintilar) e aparece no alto da tela o aviso **CONTRATO CONCLUÍDO!**, com o nome do contrato. Se houver cartas ou loja abertas, o aviso espera elas fecharem.
- **Jacaré Açu:** o contorno e a aura vermelha só aparecem na fase 2 (furioso). O brilho branco de acerto continua nas duas fases.
- **O BILL INDICA:** desenhado em pixel inteiro mesmo enquanto a loja desliza ao abrir.

## Contratos que abrem, carimbo de assinatura e ícones dos parceiros

- **Aba CONTRATOS mais simples:**
  - Em cima ficam 3 papeizinhos com só o nome e a recompensa.
  - Clicar num deles abre o contrato grande embaixo, crescendo a partir do papelzinho, com o objetivo, a frase do Bill, a recompensa e a linha de assinatura. Clicar de novo no mesmo papelzinho fecha.
  - Sem contrato aberto, a área mostra "CLIQUE NUM CONTRATO PARA LER".
  - Clicar no papelzinho nunca aceita, nem com dois cliques. Só o botão **ASSINAR** do contrato aberto aceita, e ele só libera 0,25 s depois de abrir.
  - Em tela baixa (menos de 400 px de papel), o contrato aberto fica compacto e a frase do Bill some se não couber.
  - A barra de rolagem da lista não aparece mais no meio da aba.
- **Assinatura com impacto:**
  - A caneta risca a assinatura na linha (0,42 s), com som de rabisco.
  - O carimbo ASSINADO cai do alto e bate no papel (0,56 s): clarão, respingos de tinta, o painel da loja treme e toca uma batida grave com fanfarra curta.
  - Logo depois aparece a faixa **CONTRATO ASSINADO!** com brilhos em volta, por cerca de 2 s.
  - O papelzinho do contrato aceito ganha um carimbinho no canto; os outros escurecem.
- **Jacarépedia:** a aba RELÍQUIAS tinha 90 lugares (10 x 9) e o jogo já tem 97 relíquias, então as 7 mais novas ficavam de fora. Agora o número de linhas acompanha a quantidade de relíquias (10 x 10).
- **Ícones dos parceiros na loja** (`sprites/defesas/`):
  - `icone-tio-tinga.png`: 3 quadros de 32 px; o chapéu aparece no nível 2 e o cachimbo no nível 4.
  - `icone-antony.png`: 3 quadros de 32 px; o capacete aparece no nível 3 e o colete no nível 6.
  - `icone-mordedora.png`: a cara da tartaruga-mordedora.
- Testado no navegador: dois cliques no papelzinho não aceitam, ASSINAR aceita, a sequência caneta → carimbo → faixa aparece, os 3 ícones aparecem nos estágios certos e a Jacarépedia mostra 97 de 97 lugares.

## Aba CONTRATOS no layout da loja

- A aba CONTRATOS agora usa o mesmo layout das outras abas da loja:
  - Os 3 contratos ficam na área da lista, lado a lado (da esquerda para a direita), cada um com o nome, o selo e a recompensa.
  - O contrato escolhido aparece aberto no painel da direita, onde fica o item expandido nas outras abas. Ele cresce a partir do papel clicado.
  - Sempre tem um contrato aberto, como nas outras abas: o seu contrato aceito ou, se você não tiver nenhum, o primeiro.
- Clicar num papel só escolhe qual abrir. Aceitar continua sendo só pelo botão ASSINAR do painel.
- O painel monta de baixo para cima (botão, assinatura, recompensa) e o texto de cima não invade essa parte. Em tela baixa tudo fica mais junto, e a frase do Bill some se não couber.
- O contrato aceito ganha o carimbo ASSINADO no lugar do selo do papel.
- A faixa CONTRATO ASSINADO! aparece no meio da loja.
- Testado no navegador em 1500x850 e 1024x640.

## Contratos desligados por enquanto

- Os contratos saíram do jogo temporariamente: o Bill não oferece contratos, a aba CONTRATOS não aparece e nenhum contrato fica ativo na partida.
- O código continua lá. Para religar, troque `CT_ON = false` por `true` (logo antes de `rollContracts`).
- Testado no navegador: na 3ª visita do Bill as abas são só ARMAS, DEFESA e PARCEIROS.

## Jacarélandia: boteco do Tio Tinga, contrabandista e bichos no lugar

- **Boteco do Tio Tinga** (sprites em `sprites/cenario/jacarelandia/boteco.png`: 9 bebidas, barril e as 2 peças do balcão):
  - O balcão é montado com as duas peças em L e fica em forma de コ, aberto para a esquerda. Os braços foram esticados repetindo uma coluna e uma linha do meio, e o resultado está em `balcao.png` (41 x 64 px).
  - O barril fica na entrada de trás, à esquerda, e fecha a passagem.
  - O Tio fica no meio, na mesma posição de antes, olhando para a direita. Ele não segura mais caneco: fica parado respirando (cabeça e tronco sobem 1 px) e solta uma fumacinha do cachimbo.
  - As bebidas só aparecem em cima do balcão, em 11 lugares possíveis. A cada visita, cada lugar tem 50% de chance de ganhar uma das 9 bebidas sorteadas. Então elas podem repetir ou nem aparecer.
  - Com o Tio na cidade, o boteco fica bem iluminado: abre um buraco grande no escuro e ganha uma luz clara.
  - A mesa de conquistas foi um pouco para a direita (de -458,74 para -410,84) para não encostar no balcão.
- **Falas** (aperte E perto; cada personagem tem uma fila de falas embaralhada a cada visita, sem repetir até acabar):
  - Tio Tinga: 30 histórias do pântano e mais uma fala para cada coisa que existe na cidade naquele momento. São 8 fixas (fogueira, cabana, laguinho, poças, lampiões, espantalhos, as bebidas e o barril) e as outras dependem do que você já liberou: Bill, livro, quadro, mesa, caixa do crânio, filhote, Antony, castores, baratas, capivaras, sapo, mordedora e contrabandista.
  - Primo Antony: 14 falas novas, uma para cada ponto novo (só aparecem quando aquilo está na cidade).
  - Velho Bill: 7 falas novas (filhote na fogueira, baratas atrás dele, sapo, mordedora, as garrafas e o barril do Tio, contrabandista).
- **Contrabandista na Jacarélandia**: depois de ele aparecer em alguma partida (flag `contra`), tem 35% de chance de estar numa clareira da mata, à esquerda e acima da cabana. Ele tem uma luz azul fraca, abre o casaco quando você chega perto e tem 5 falas. Por enquanto não vende nada. O cheat `cutscene` também chama ele.
- **Bichos no lugar**:
  - A mordedora fica dentro da poça de baixo, à esquerda. Só o casco e a cabeça ficam fora da água, balançando de leve, com a marola em volta.
  - O filhote de açu dorme ao lado da fogueira (-78,96), então aparece até na tela de escolha.
  - A capivara filhote fica mais longe da mãe.
  - As baratas estão um pouco menores (78%) e rodam numa roda pequena atrás do Bill.
- Testado no navegador com o cheat: o balcão aparece com as bebidas e na profundidade certa, o Tio respira, a fala, o "E" e o balão funcionam, as luzes acendem, a mordedora fica na poça e o filhote, as baratas e o contrabandista aparecem no lugar. Sem erros no console, e o save foi restaurado no fim.

## Jacarélandia: ajustes do boteco, capivaras e Joey

- **Tio Tinga**: o idle agora usa o sprite novo, `sprites/defesas/tio-tinga-idle.gif` (2 quadros de 26 x 32, já com chapéu e cachimbo). No jogo ele fica espelhado, olhando para a direita, e aparece como a tira `tio-tinga-idle.png`. A velocidade é a mesma da respiração anterior: a troca de quadro segue `sin(clock * 2,2) > 0,2`. A fumacinha que eu tinha desenhado saiu, porque o sprite já tem o cachimbo.
- **Capivaras**: agora ficam na poça da direita, que cresceu de 64x25 para 100x34. As duas ficam de molho, cortadas na linha d'água e com marola, e a filhote fica um pouco mais longe da mãe. As falas do Bill e do Tio foram ajustadas para falar da poça.
  - Cutscene: as capivaras apareciam, mas a câmera chega devagar e a área do lago antigo era escura. Testei de novo: na poça nova elas aparecem com a nuvem de poeira.
- **Só o Joey** fica na Jacarélandia, rodando atrás do Bill. As 5 falas que citavam as baratas agora falam só dele (cutscene e Bill, Antony e Tio).
- **Lampião no boteco**: tem um lampião no canto da frente, à direita do balcão. Ele ilumina e justifica a luz do boteco, e também bloqueia a passagem.
- **Mesa de conquistas**: agora fica na frente da cabana, à esquerda da porta, junto do quadro de missões e longe do boteco (-300,-96).
- Testado no navegador: as capivaras aparecem na poça andando e na cutscene, o Tio respira com o sprite novo, o lampião e a mesa estão no lugar, só o Joey aparece e não houve erros. O save foi restaurado.

## Correção: jogo travava conversando com o contrabandista

- Causa: a fila de falas do contrabandista era a própria lista `HUB_CONTRA`, e cada conversa tirava uma frase dela. Na 6ª conversa a lista ficava vazia, o balão recebia um texto `undefined` e o jogo parava. Isso não tinha a ver com o jacaré estar de costas. O Tio e o Antony não tinham o problema, porque as filas deles já eram cópias.
- Correção: a fila agora usa uma cópia da lista, e `hubNpcSay` não abre balão se não tiver fala.
- Testado no navegador: 20 conversas seguidas com o contrabandista, o Tio e o Antony, sem erro. O contrabandista repete as 5 falas, e o Tio e o Antony não repetem nenhuma nessas 20.

## Boteco: provar uma bebida no barril

- Chegando por trás do barril (do lado esquerdo) aparece o **E**. Apertando, abre uma conversa interativa com o Tio Tinga:
  - Ficam as faixas de cinema, a câmera para entre o jacaré e o Tio e o jogador não anda.
  - O Tio vira para o jacaré com um pulinho e pergunta: "ei frank (ricky / tony), quer provar uma bebida?".
  - Escolhas, cada uma com o ícone da bebida: **Suco de laranja, Hidromel, Vinho, Café, Água** e **Não, obrigado**. Dá para escolher com o mouse, com as teclas 1-6 ou com WASD/setas + E. ESC sai.
  - Depois da escolha, o Tio anuncia a bebida, ela voa em arco do balcão até o jacaré, e o jacaré vira o copo com três goladas.
  - Aí ele pergunta "e aí, o que achou?" e abre mais uma escolha: **Delicioso!**, **Esquisito...** ou **Desce outra!**. "Delicioso" tem uma resposta diferente para cada bebida. "Desce outra" aumenta o efeito em 60% da duração.
- **Efeitos** (só na Jacarélandia; o tempo começa a contar quando a conversa acaba; aparece o nome do efeito em cima do jacaré e "passou..." no fim):

| Bebida | Duração | Efeito |
|---|---|---|
| Suco de laranja | 12 s | ENERGIA DE LARANJA: 30% mais rápido, fôlego sempre cheio, faíscas laranjas subindo |
| Hidromel | 14 s | ZONZO: o jacaré escorrega sozinho para os lados e balança, soluça ("hic!") com um pulinho, câmera balançando de leve e tela dourada |
| Vinho | 14 s | TUDO GIRANDO: 20% mais lento, deriva e balanço mais fortes, soluços e "z", câmera balançando bastante e tela roxa |
| Café | 10 s | ACELERADO: 60% mais rápido, fôlego sempre cheio, o jacaré treme, solta vapor e "!!" e a tela pulsa |
| Água | 4 s | REFRESCADO: espirra água, pinga, deixa o fôlego cheio e troca qualquer outro efeito por ele (mata o porre) |

- Sons novos: `sfx.gulp` (três goladas) e `sfx.hic` (soluço).
- Uma visita nova zera a conversa e o efeito.
- Testado no navegador: o E aparece atrás do barril, a conversa abre com o Tio virado para o jacaré e a bebida voa. As 18 combinações (6 escolhas x 3 respostas) rodaram quadro a quadro sem erro, e o efeito do vinho aparece na tela. O save foi restaurado.

## Boteco: acertos do barril e da bebida

- **Borda do mapa**: o balanço da câmera do vinho e do hidromel era somado depois do limite do mapa. Perto das bordas, isso mostrava a faixa escura de fora. Agora o balanço entra antes do limite, então a câmera balança só até onde o mapa vai.
- **Contorno branco no barril**: quando dá para interagir (você atrás dele, com o E aparecendo), o barril ganha o mesmo contorno branco da cabana e dos outros pontos.
- **Mão segurando a bebida**: na hora do gole, o copo fica na mão do jacaré (a mãozinha da cidade, na cor de cada personagem), virando até a boca. A mão da frente sai do lugar normal enquanto segura o copo.
- Testado no navegador: o contorno aparece atrás do barril e a taça fica na mão durante o gole. Com o vinho encostado na borda esquerda, a câmera parou exatamente no limite durante 13 s de balanço. O save foi restaurado.

## Câmera de volta, carroça de caudas e a arma do primo Antony

- **Câmera travada (correção)**: na rodada anterior, um comentário colado na linha da câmera anulou a atualização vertical, e a câmera não descia mais. Voltou ao normal. O balanço do vinho e do hidromel voltou a ser como antes (por cima da câmera); a única diferença é que o resultado final é limitado à borda do mapa, então a faixa de fora não aparece.
- **Bill e carroça separados**:
  - Para conversar com o Bill, é preciso chegar perto dele.
  - Chegando na **carroça**, o E abre a modal **CARROÇA DO BILL**: itens que valem para todas as partidas, pagos com **caudas de jacaré**. A moeda aparece com o sprite da cauda do Açu.
  - A carteira tem dois contadores, `caudasG` (ganhas) e `caudasU` (gastas), e o saldo é a diferença. Os dois só crescem, porque o progresso salvo no servidor sempre fica com o maior valor; um saldo que diminuísse voltaria na sincronização. Os itens comprados viram a flag `cb_<id>`.
  - **Ainda não tem como ganhar caudas**: a carteira começa em 0. Os itens são provisórios:

| Item | Preço | Efeito |
|---|---|---|
| Dente da Sorte | 2 caudas | começa a partida com 15 dentes |
| Bota de Couro | 3 caudas | +15% de fôlego |
| Tábuas Extras | 4 caudas | a cabana tem +10% de vida |
| Pinga do Tio | 3 caudas | o primo Antony tem +25% de vida |

- **A arma do primo Antony**:
  - A arma encostada na árvore ganha contorno branco quando você chega perto, uma vez por visita.
  - Apertando E, o primo vira para você (com um pulinho) e pergunta: "ei primo, o que acha das minhas habilidades com a escopeta?". O nome muda conforme a arma.
  - Respostas: **Tá mandando bem!** (ele fica com a arma), **Dá pra melhorar...** (troca para a próxima: escopeta > uzi > revólveres > rifle > lança-chamas, e depois volta para a escopeta) e **Volta pra escopeta.** Com a escopeta na mão, essa última vira **Nunca reparei.** e ele não troca.
  - A troca é na hora: a arma da árvore muda com uma nuvem de poeira e fica salva no navegador (`gatorAntonyGun`). Vale para as próximas partidas mesmo que você feche a página.
  - Na partida, o Antony usa a arma escolhida (sprite e som próprios):

| Arma | Ritmo | Dano por tiro | Alcance | Detalhe |
|---|---|---|---|---|
| Escopeta | igual antes | igual antes | 600 | chumbos pelo nível |
| Uzi | 3,3x mais rápida | 42% | 560 | uma bala com espalhamento |
| Revólveres | 1,8x mais rápido | 80% | 640 | atravessa 2 |
| Rifle | 1,7x mais lento | 280% | 880 | atravessa 3 |
| Lança-chamas | contínuo | o fogo do jogo | 330 | queima como o do jogador |

  - A fala do Antony sobre a arma na árvore agora usa a arma atual ("minha uzi tá ali na árvore...", "meus revólveres tão...").
- Testado no navegador:
  - A câmera desce de novo, e com vinho na borda esquerda o balanço parou no limite.
  - O Bill, a carroça e a arma respondem separados. A conversa do Antony trocou a escopeta pela uzi na árvore.
  - A carroça abre com os 4 itens. Com 5 caudas de teste (sem enviar ao servidor), a compra descontou, recusou quando faltou e o Dente da Sorte deu 15 dentes.
  - O Antony atirou com as 5 armas sem erro.
  - O save foi restaurado.

## Carroça no estilo da loja e arma do Antony sem spoiler

- **Modal da carroça**: agora tem o mesmo jeitão da loja do Bill na partida:
  - painel de madeira, título e botão **SAIR [E]**;
  - as caudas do jogador ao lado do SAIR, com o sprite da cauda do Açu;
  - à esquerda, o retrato do Bill com um balão de fala (ele comenta o item quando você passa o mouse e reage à compra);
  - os itens em linhas: ícone num quadrado escuro, nome, descrição em verde e o preço em caudas embaixo à direita, ou **COMPRADO**.
  - Ícones: dente (Dente da Sorte), uma bota de couro desenhada em pixel (Bota de Couro), a cabana (Tábuas Extras) e o primo (Pinga do Tio).
  - Clicar num item compra, e clicar em SAIR ou fora do painel fecha. ESC ou E também fecham.
- **Contorno branco**: agora aparece na **carroça** quando você chega perto dela. Perto do Bill não aparece contorno, e o E só conversa com ele.
- **Arma do Antony**:
  - Fica do **outro lado da árvore** (à direita do tronco), um pouco maior e desenhada na frente do tronco, para dar para ver melhor.
  - **Sem spoiler**: a conversa não diz mais qual arma ele vai trazer ("na próxima vez que me chamar eu apareço com uma surpresa!"). A arma da árvore continua a mesma.
  - A arma escolhida fica guardada em segredo (`gatorAntonyNext`) e só passa a valer quando o primo **for comprado na partida**. Aí ela vira a arma atual (`gatorAntonyGun`) e aparece na árvore na próxima visita. Comprar upgrades dele com ele já em campo não troca a arma no meio da partida.
  - "Tá mandando bem!" cancela uma troca combinada antes.
- Testado no navegador:
  - Contorno na carroça, e nenhum perto do Bill.
  - A modal com os 4 itens: compra de teste marcou COMPRADO.
  - Arma visível do lado direito, com contorno.
  - Depois de "Dá pra melhorar...", a árvore continuou com a escopeta, e a uzi entrou só quando o Antony foi comprado.
  - O save foi restaurado.

## Quadro de missões, Caçador de Recompensas e resposta do Antony gravada

- **Primo Antony**:
  - A resposta sobre a arma fica gravada no navegador (`gatorAntonyAsked`). Ele não pergunta de novo, nem saindo da Jacarélandia, nem fechando a página.
  - Ele só volta a pedir opinião depois de ser comprado numa partida, quando aparece com a arma nova.
- **Quadro de missões** (sprite novo `sprites/cenario/jacarelandia/quadro-missoes.gif`, recortado em `quadro-missoes.png`):
  - Com missão no quadro, o sprite muda para o quadro cheio de papéis.
  - Enquanto tem papel que você ainda não leu, o quadro pisca entre os 2 quadros do gif e uma **exclamação** amarela flutua em cima dele. Ao abrir o quadro, ela some.
  - O "E" de interagir sobe para não ficar em cima da exclamação.
- **Quando aparece missão**: não é sempre. Uma missão nova pode ser pregada quando você:
  - chega numa **área nova** (`z_1`, `z_2`...);
  - encontra um **chefão novo** (`b_*`);
  - ganha uma **conquista** (`a_*`).
  - Detalhes:
    - O quadro aceita no máximo 3 missões abertas.
    - O jogo prefere a missão ligada ao que acabou de acontecer (chefão novo → missão de chefão).
    - Quem já jogou uma partida ganha a primeira missão ao entrar na Jacarélandia.
- **Modal MISSÕES**: até 3 papéis pregados, brancos ou pardos (com o papelzinho do sprite), cada um com:
  - quem pediu: Velho Bill, Primo Antony, Tio Tinga, O Caçador, Xerife do Brejo ou Zé da Balsa;
  - o nome, o objetivo e uma fala;
  - a dificuldade (1 a 3 caveiras) e a recompensa em caudas;
  - por que a missão apareceu;
  - o selo NOVA!;
  - o estado: CLIQUE PARA PEGAR, MISSÃO ATIVA ou CUMPRIDA · ESPERANDO O CAÇADOR.
  - Clicar num papel pega a missão: uma por vez, e ela fica salva.
  - No rodapé: missões registradas e caudas.
- **Na partida**:
  - A missão ativa aparece no canto de cima à esquerda, com a barra de progresso.
  - Precisa ser cumprida **numa partida só**: o progresso zera a cada partida.
  - Algumas regras fazem perder a missão naquela partida (comprar, usar o golpe, o Antony cair...).
  - Quando você cumpre, aparece "MISSÃO CUMPRIDA!".
  - Se ninguém escolheu missão, a partida começa com a primeira do quadro.
- **Caçador de Recompensas**: na próxima vez que o Velho Bill chegar, o Caçador aparece numa nuvem de fumaça do lado da carroça.
  - Visual: um jacaré de casaco marrom, chapéu preto e rifle nas costas.
  - Ele **registra** todas as missões cumpridas e paga as **caudas** ("MISSÃO REGISTRADA! +N caudas para a carroça").
  - Ele vai embora junto com o Bill.
  - Se você cumprir e a partida acabar antes, ele aparece no primeiro Bill da partida seguinte.
- **27 missões** (as recompensas somam 107 caudas):

| Liberação | Missões |
|---|---|
| desde o começo | Mil Cabeças (600 jacarés), Faca no Dente (120 no golpe), Mão de Vaca (wave 12 sem comprar), Só na Bala (wave 15 sem golpe), Cofre Cheio (400 dentes), Noite Cheia (80 numa wave), Casa de Pedra (8 waves seguidas acima de 90%), Enxurrada (8 em 3 s, 5 vezes), Olho de Águia (100 de longe), Porta Trancada (5 waves sem mordida), Truque Velho (poder 40 vezes) |
| área nova | Águas Profundas, Noite sem Fim (wave 30), Caça Grande (30 grandões), Colecionador (10 relíquias), Velha de Guerra (wave 15 só com escopeta e golpe) |
| chefões | Rei sem Coroa (Açu sem mordida na casa), Na Raça (chefão sem poder), Dois de uma Vez, Sozinho no Pântano (chefão sem o Antony), Quebra-Feitiço (Cuca sem comprar nada) |
| conquistas | Mil e Uma Noites (1.500), Dentuço de Ouro (800 dentes), Maratona (wave 40), Freguês Fiel (25 compras), Primo Protegido (wave 20 com o Antony de pé), Churrasco (150 pegando fogo) |

- **Como o progresso fica salvo**: em flags do progresso, que o servidor junta por união e por isso nunca se perdem:
  - `mo_` = oferecida, `ms_` = lida, `md_` = cumprida, `mr_` = registrada e paga.
  - A missão ativa fica em `gatorMissAtiva` e o motivo de cada uma em `gatorMissWhy`.
  - As caudas pagas entram em `caudasG`, a carteira da carroça.
- **Para criar missão nova**, basta um item em `MISSIONS`:
  - `gate` diz quando ela pode aparecer;
  - os rastreios disponíveis são `kill`, `killRaw`, `wave` e `on.{teeth, skill, buy, melee, antDie}`;
  - `need` é a meta e `prog` o valor mostrado na barra.
- Testado no navegador:
  - O quadro trocou de sprite, com contorno e exclamação, e a exclamação sumiu ao abrir.
  - O modal mostrou 3 missões.
  - Pegar a missão "Mil Cabeças" valeu na partida. 600 abates de teste cumpriram a missão e o Bill chegou com o Caçador, que registrou e pagou 3 caudas.
  - O Antony não perguntou de novo na visita seguinte.
  - Sem erros no console. O save foi restaurado.

## Missões mais difíceis, do Caçador, e aba MISSÕES no inventário

- **Quadro**:
  - O 2º quadro do gif é a versão com contorno branco. Agora ele só aparece quando você chega perto, como nos outros pontos. O quadro não pisca mais.
  - A exclamação continua até você ler os papéis novos.
- **Missões só por marcos**: o quadro não ganha missão quando você entra na Jacarélandia nem quando o Caçador paga. Só área nova, chefão novo ou conquista.
- **Contador corrigido**: a barra das missões de wave ("termine a wave 25...") só anda no fim de cada wave. Antes, pegar um dente durante a wave 8 já contava 8.
- **Quem pede é sempre o Caçador de Recompensas**: os papéis dizem "PEDIDO PELO CAÇADOR DE RECOMPENSAS", e as falas são dele. A cor do papel (branco ou pardo) alterna.
- **HUD discreto**: na partida, só um texto pequeno e meio transparente no canto: "MISSÃO SÓ NA BALA ATIVA" (ou PERDIDA / CUMPRIDA). Os detalhes ficam no inventário.
- **Inventário (TAB), aba nova MISSÕES (tecla M)**:
  - à esquerda, a missão ativa: objetivo, fala, dificuldade, recompensa e a barra de progresso desta partida;
  - à direita, as missões do quadro com o estado de cada uma, as registradas (com as caudas ganhas) e as caudas na carteira.
  - A aba ganha o selo NOVO! quando tem papel não lido.
- **30 missões, bem mais difíceis** (todas dentro de uma partida só; as recompensas somam 211 caudas):

| Liberação | Missão | Objetivo | Caudas |
|---|---|---|---|
| começo | Mil e Quinhentas | 1.500 jacarés | 5 |
| começo | Faca no Dente | 300 jacarés no golpe | 6 |
| começo | Mão de Vaca | wave 20 sem comprar nada do Bill | 6 |
| começo | Só na Bala | wave 25 sem usar o golpe | 6 |
| começo | Cofre Cheio | 1.000 dentes de uma vez | 5 |
| começo | Noite Cheia | 150 jacarés numa wave só | 6 |
| começo | Casa de Pedra | 15 waves seguidas com a casa acima de 90% | 7 |
| começo | Enxurrada | 12 jacarés em 3 segundos, 8 vezes | 6 |
| começo | Olho de Águia | 300 jacarés bem longe de você | 5 |
| começo | Porta Trancada | 12 waves seguidas sem mordida na casa | 7 |
| começo | Sem Truque | wave 20 sem usar o poder | 6 |
| começo | Bolso Furado | wave 20 sem nunca passar de 100 dentes | 7 |
| começo | Relâmpago | wave 15 em menos de 12 minutos | 6 |
| área nova | Águas Profundas | chegar no 2º cenário sem a casa terminar nenhuma wave abaixo de 80% | 7 |
| área nova | Noite sem Fim | wave 45 | 8 |
| área nova | Caça Grande | 80 elites e tanques | 6 |
| área nova | Colecionador | 15 relíquias | 6 |
| área nova | Velha de Guerra | wave 25 matando só com a escopeta e o golpe | 8 |
| chefão (Açu) | Rei sem Coroa | Açu sem mordida na casa e sem usar o poder | 8 |
| chefão | Na Raça | chefão sem poder e sem o Antony em campo | 7 |
| chefão derrotado | Três Cabeças | 3 chefões numa partida | 9 |
| chefão | Cabana Intocada | do começo até o 1º chefão sem nenhuma mordida na casa | 9 |
| chefão (Cuca) | Quebra-Feitiço | Cuca sem comprar nada do Bill | 10 |
| conquista Exterminador | Três Mil Couros | 3.000 jacarés | 9 |
| conquista Dentuço | Dentuço de Ouro | 2.000 dentes de uma vez | 8 |
| conquista Veterano | Maratona | wave 60 | 10 |
| conquista Freguês do Bill | Mochila Leve | wave 30 com no máximo 5 compras | 8 |
| Antony comprado | Lobo Solitário | wave 25 sem comprar nenhum aliado | 8 |
| Antony comprado | Primo Protegido | wave 35 com o Antony de pé, sem cair | 7 |
| conquista Caçador | Churrasco | 400 jacarés pegando fogo | 6 |

- Missões antigas que saíram do catálogo (Truque Velho, Dois de uma Vez, Sozinho no Pântano, Freguês Fiel) somem do quadro sozinhas. As que já foram registradas continuam pagas.
- Testado no navegador:
  - Quadro sem contorno de longe e com contorno de perto, sem piscar.
  - Entrar na Jacarélandia não criou missão.
  - Durante a wave 8 o contador ficou em 7 e só subiu no fim da wave.
  - Usar o golpe perdeu "Só na Bala".
  - A aba MISSÕES do inventário abriu com a ativa, o quadro e as registradas, e o texto discreto do HUD foi desenhado.
  - Sem erros no console. O save foi restaurado.

## Missões: fila de marcos e sem escolha automática

- **Fila de marcos**: quando o quadro já tem 3 missões abertas, o marco novo (área, chefão ou conquista) não se perde mais. Ele entra numa **fila** (`gatorMissFila`, no navegador).
  - **O Caçador paga**: as vagas abertas recebem na hora os marcos da fila, do mais antigo para o mais novo. A missão continua preferindo o assunto do marco (por exemplo, Cuca vira "Quebra-Feitiço").
  - **Fim de partida**: se o quadro tem vaga, **um** marco da fila vira missão.
  - Entrar na Jacarélandia continua não criando missão nenhuma.
  - **Jogador veterano**: na primeira vez que a fila é usada, todos os marcos que o save já tinha entram nela. Assim quem já passou por tudo também recebe serviço, aos poucos.
  - Quando não sobra missão para pregar, a fila é esvaziada.
- **Sem escolha automática**: a partida só leva a missão que **você pegou no quadro**. Sem escolha, não tem missão (nem no HUD).
  - Depois de cumprida, ela deixa de ser a ativa e você escolhe outra.
  - Clicar de novo no papel ativo **larga** a missão (o botão mostra "CLIQUE PARA LARGAR").
  - Sem missão ativa, o quadro avisa "nenhuma missão ativa: clique num papel para pegar".
- Testado no navegador:
  - Com o quadro cheio, Cuca e área nova foram para a fila. O Caçador pagou e a vaga recebeu "Quebra-Feitiço" na hora.
  - Duas partidas começaram sem missão ativa.
  - Pegar e clicar de novo largou a missão.
  - Sem erros no console. O armazenamento do navegador de teste foi restaurado.

## Ritmo das waves definido: 100 waves, 20 Bills e 10 chefões

A partida segue uma regra fixa:

- **Os chefões não contam como wave.** A tela vai da wave 1 à 100.
- **Velho Bill** depois de toda wave múltipla de 5: 20 visitas na partida.
- **Chefão** depois das waves múltiplas de 10, logo depois do Bill: wave 10, Bill, chefão, wave 11.
- **Contrabandista** vem junto com o Bill em visitas alternadas: as das waves 10, 20 … 100, sempre de noite.
- **Caçador de Recompensas** só vem quando há missão cumprida esperando pagamento.

Ordem dos 10 chefões, agora fixa (a troca sorteada entre pares foi desligada; ainda dá para testar com `?trocachefe`):

| # | Depois da wave | Chefão | Cenário |
|---|---|---|---|
| 1 | 10 | Jacaré Açu | Pântano |
| 2 | 20 | A Cuca | Pântano |
| 3 | 30 | Crocodilo do Nilo | Cheia |
| 4 | 40 | Anaconda | Cheia |
| 5 | 50 | Jaré | Queimada |
| 6 | 60 | Gavial Armado | Queimada |
| 7 | 70 | Caiman Rei (voltou para o jogo) | Místico |
| 8 | 80 | Bebezinho e os Manos (antes era o 9º) | Místico |
| 9 | 90 | **Chefe X** (ainda não definido: por enquanto volta o Jacaré Açu) | Assombrado |
| 10 | 100 | Purussaurus | Assombrado |

- O Caiman Rei e o Bebezinho entraram no Boss Run. A grade do Boss Run passou para 5 x 2, com vaga para os 10.
- Na Jacarepédia, o Caiman Rei voltou e o Bebezinho e os Manos agora aparecem no Místico.
- O Crocodilo Australiano continua guardado no código (só no treino do painel dev).

**Painel dev:** o campo de wave agora usa a wave da tela (1 a 100). Antes ele usava a numeração interna, que conta os chefões, e por isso lançava o jogador waves antes do esperado. A dica embaixo mostra o cenário e o que vem depois (Bill, ou Bill e qual chefão). Os botões de cenário mostram 1, 21, 41, 61 e 81.

- Testado no navegador:
  - A sequência deu 20 visitas do Bill, os 10 chefões na ordem acima e o contrabandista só nas visitas de noite.
  - No painel, a wave 50 começou na wave 50 da tela.
  - Começando antes dos chefões 7, 8, 9 e 10 nasceram Caiman Rei (Místico), Bebezinho e os Manos (Místico), Jacaré Açu (Assombrado) e Purussaurus (Assombrado).
  - Boss Run com 9 cartas em 5 x 2 e Jacarepédia desenharam sem erro. Sem erros no console. O armazenamento do navegador de teste foi restaurado.

## v0.46 Pântano Expandido: Parte 1

Cem waves, chefões novos e uma Jacarélandia cheia de vida.

- A jornada agora tem 100 waves e 10 chefões: o Bill chega a cada 5 waves e, a cada 10, um chefão vem logo depois dele.
- Chefões novos: Caiman Rei, Bebezinho e os Manos e o colosso Purussaurus. O Gavial Armado ficou roxo.
- Inimigos novos no Pântano Assombrado.
- Loja do Bill renovada: vitrine nova, estoque que muda a cada visita, defesas e parceiros novos.
- Parceiros com sprites: capivara com morteiro, sapos, Mordedora e Tio Tinga. Trincheira com 6 níveis.
- O Contrabandista aparece nas visitas noturnas do Bill com relíquias por baixo do pano.
- Jacarélandia: boteco do Tio Tinga com bebidas no barril, parceiros pela cidade e a arma do primo Antony na árvore.
- Quadro de missões: o Caçador de Recompensas pede desafios difíceis e paga em caudas. Aba MISSÕES no inventário.
- Boss Run renovado, com os chefões novos.
- Interface mais limpa: fonte pixel própria, cartas e ícones novos, anúncios de cinema e zoom da câmera.
- Relíquias e eventos que combinam entre si.
- Correções: travamento ao falar com o contrabandista e câmera da cidade.

## Rei Caiman refeito: sprites, monolitos, fases e as duas cutscenes

O Rei Caiman (chefão 7, Pântano Místico) ganhou sprites de verdade e uma luta nova. Os GIFs ficam em `sprites/boss/rei-caiman/` (`rei-caiman-sheet.gif` e `bebe-caiman-sheet.gif`), junto com as tiras montadas em PNG.

- **Sprites montados**: no GIF o corpo do rei é parado e o cajado, os braços e as pernas animam separados. Eles foram montados em tiras de 60 x 44: rei de capa e coroa, só de coroa e sem nada, cada um com parado, invocando e batendo; o rei apavorado com as mãos para cima; as pernas (andando); coroa, capa e cajado soltos; a gota de desespero; e os 3 monolitos (cada um com runas diferentes).
- **Cutscene de entrada**: um bebê caiman chega devagar e todo fofo (corações rosa, "PAPAI REI?"), o rei ergue o cajado e esmaga ele com uma paulada ("PLAFT!"). Depois ri, o nome aparece e os 3 monolitos sobem do chão.
- **Monolitos**: enquanto houver um de pé, só eles levam dano (9000 de vida cada). A barra soma a vida dos monolitos com a do rei (24000), dando 51000. Cada monolito quebrado muda a fase, derruba uma peça do rei (ela quica e fica no chão) e o rei fica com a **gota de desespero** e foge do jogador por 3,2 s, mais rápido.
- **Fase 1** (3 monolitos): invoca 3 a 4 **bebês caiman** (inimigo novo, só desta luta: pequeno, 60 de vida, corre para a casa). De tempos em tempos vai até um invocado e mata com o cajado, por maldade (no máximo 2 por paulada). Quebrou um monolito: **cai a capa**.
- **Fase 2** (2): invoca caimans. Continua batendo em alguns. Se o jogador passar 11 s sem causar dano (nem no rei, nem num monolito), vai até a casa e dá uma paulada nela. Quebrou: **cai a coroa**.
- **Fase 3** (1): invoca big caimans. Bate menos neles (40% de chance), e o big caiman que apanha **revida uma vez**: corre até o rei e morde (2,5% da vida dele, fura o escudo). Bate na casa a cada 10 a 13 s e também depois de 6 s sem dano. Quebrou: **cai o cajado**.
- **Sem monolitos**: sem cajado ele não invoca mais. Corre desesperado com a gota na cabeça, fugindo do jogador e da casa, e tropeça a cada 6 a 9 s (fica 1,7 s caído). Só agora leva dano.
- A paulada também machuca o jogador perto da ponta do cajado e quebra cerca.
- **Cutscene final**: os caimans invocados que sobraram (e mais alguns que chegam da mata, até 9) cercam o rei e batem nele até ele cair ("POW!", "VINGANÇA!", "SOCORROOO!", "K.O.!"). Eles comemoram e vão embora. O rei fica caído no chão.
- Nome trocado para **REI CAIMAN** (barra, anúncio e Jacarépedia). Barra: "REI CAIMAN · 3 MONOLITOS", "DESESPERADO!" e "CAÍDO!".
- A ordem dos chefões não mudou: o Rei Caiman continua sendo o 7º (depois da wave 70), e o Bebezinho e os Manos fecham o Místico.
- Testado no navegador:
  - No treino: a cutscene de entrada, as 3 fases, as peças caindo, a revanche do big caiman (2 mordidas, 1200 de dano no rei), a corrida com tropeço e a cutscene final até o fim.
  - No roguelike: o rei nasce na wave 77 e, depois da morte, a partida segue para as cartas.
  - Sem erros no console. O armazenamento do navegador de teste foi restaurado.

## Rei Caiman: ajustes depois do primeiro teste

- **Braços e cajado:** a montagem segue o print de referência. As peças de cajado e braço ficam 70 px à direita do corpo no spritesheet, e a tira passou de 60 para 76 px de largura para caber tudo.
- **Filtro amarelado:** fora do roguelike, o anúncio grande do chefão nunca terminava, e o clarão creme do começo dele ficava preso na tela. Agora o tempo do anúncio corre em qualquer modo.
- **Janela de dano:** cada monolito quebrado deixa o rei vulnerável por 6 s, mas ele perde no máximo 12% da vida nessa janela (`NB.rei.vuln`). Ele brilha em vermelho e a barra mostra `VULNERÁVEL!`. A janela fecha antes se o limite for atingido.
- **Bebês caiman maiores:** a escala subiu de 3 para 4.
- **Invocados saem da mata:** nascem na borda do mapa como inimigos normais (`spawnEdgeEnemy`) e não mais em volta do rei. O limite de cada fase conta só o tipo daquela fase.
- **Sem frases durante a luta:** só as cutscenes têm falas.
- **Sem tropeço:** sem monolitos, ele só corre desesperado.
- **Cutscene inicial nova:** o bebê sai da mata e o rei vem andando atrás dele. O bebê para, vira para o rei e pergunta "PAPAI REI?". Então leva a paulada. A pose fofa do GIF olhava para o lado oposto, por isso foi espelhada.
- Testado no navegador:
  - No treino: a cutscene nova, a ordem bebê → rei → virada → paulada, a janela de dano com o limite, o anúncio terminando, as 3 fases (bebês, caimans e big caimans vindos da mata), a corrida sem tropeço e a cutscene final.
  - No roguelike: wave 77.
  - Sem erros no console e com o armazenamento restaurado.

## Rei Caiman: braços, pernas, monolitos e cutscenes (segunda rodada)

- **Braços:** cada peça de cajado se encaixa pelo ombro. O da frente fica em (19,22) e o de trás em (27,23), nas coordenadas do corpo medidas no print de referência.
  - Parado e invocando: os dois braços aparecem. O de trás é desenhado por cima do corpo, como no print.
  - Batendo: cada quadro tem o próprio encaixe, então os braços saem sempre do ombro, e o braço de trás separado não entra.
- **Pernas:** são desenhadas depois do corpo e saem por baixo da capa, na frente dela.
  - Bebê caiman: as pernas ficam embaixo da barriga, na frente do corpo.
- **Monolitos:** a barra do chefão mostra só a vida do rei (24000), e atirar num monolito não mexe nela. Cada monolito tem a própria barrinha. Na Jacarépedia, a vida passou a 24000.
- **Janela de dano:** quando um monolito quebra, o elo dourado e o escudo somem durante a janela de 6 s.
- **Fuga:** o destino de fuga é escolhido longe do jogador e também longe das bordas, sem passar por cima do jogador. Se ele ficar parado ou perto de uma borda, procura mais longe. No teste, ele saiu do canto com o jogador indo atrás.
- **Cutscene inicial:** começa mais perto da clareira, e o bebê e o rei ficam por cima das árvores.
- **Cutscene final, mais brutal:**
  - A surra fica mais forte com o tempo: mais sangue, o chão vai ficando vermelho, há golpes fortes com tranco e "PIEDADE...!".
  - Depois que ele cai, ainda pisam nele.
  - Por fim, três caimans arrastam o corpo para a mata do lado mais perto, deixando um rastro de sangue. O rei não fica mais caído na clareira.
  - A roda de caimans fica atrás e dos lados dele, para a surra aparecer.
- Testado no navegador:
  - Treino: o intro, os quadros da paulada, a barra parada ao bater no monolito, a janela de dano com o limite, a fuga do canto e a cutscene final até o fim.
  - Roguelike: wave 77, seguindo para as cartas.
  - Sem erros no console e com o armazenamento restaurado.

## Rei Caiman: relíquia, retratos, escudo de 1/3 e a manada (terceira rodada)

- **Retratos:** `port1`, `port2` e `port3` (com capa e coroa, só coroa, sem nada) são os desenhos do usuário, de 44×38.
  - O ícone da barra troca conforme ele perde as peças.
  - O anúncio e o retrato geral usam o `port1`.
- **Escudo:** ao quebrar um monolito, o rei fica vulnerável sem limite de tempo até perder 1/3 da vida (8000). Aí o escudo volta, com um brilho dourado nos monolitos. Quebrar outro monolito abre uma janela nova de 1/3. A barra mostra só a vida do rei.
- **Capa:** some numa nuvem vermelha assim que cai no chão.
- **Cajado e coroa:**
  - Dá para pegar só um dos dois por luta, com o botão direito, como o chapéu. Qualquer personagem pega.
  - A peça brilha, ganha um contorno branco e mostra a dica do mouse quando o jogador está perto. Quando ele pega uma, a outra some.
  - Fica guardada em `run.reiLoot` e é vendida no Bill, no mesmo lugar da venda da cauda: "VENDER COROA/CAJADO DO REI", por 160 dentes mais 5 por visita.
  - Ao vender, a peça sai do inventário.
- **Cutscene final:**
  - Ninguém arrasta mais o rei.
  - A manada de 16 caimans chega da mata (4 big caimans, 5 caimans e 7 bebês, contando os que já estavam vivos) e pula em cima dele, montando uma pilha: os grandes na base e os bebês no topo.
  - A pilha esmaga e morde, com sangue, poeira e o chão ficando vermelho.
  - Quando eles descem e vão embora, fica o sprite do rei esmagado (`smash.png`) numa poça de sangue.
  - Durante a cutscene a posição do rei fica travada, porque a manada empurrava o rei para fora do mapa.
- O anúncio "SEM MONOLITOS" foi removido (sem frases durante a luta).
- Testado no navegador:
  - Treino e roguelike: a janela de 1/3 (continua aberta depois de 12 s e fecha ao tirar 8000), a capa sumindo, pegar a coroa (o cajado some) e vender no Bill (+160).
  - A cutscene da manada até o fim, com o decalque do rei esmagado.
  - Sem erros no console e com o armazenamento restaurado.

## Rei Caiman: dano na casa, closes e FPS do Boss Run (quarta rodada)

- **Dano na casa:** os caimans invocados pelo rei mordem a casa com 1,5× o dano normal (`NB.rei.houseBite`). Testado: 18 → 27 por mordida.
- **FPS do Boss Run:** a silhueta dos chefões ainda não encontrados usava `ctx.filter` em todo quadro, a uns 5 ms por chefão. Agora cada silhueta é desenhada uma vez e guardada (`BP_SIL`).
  - O retrato do Rei no Boss Run usa o de capa e coroa.
- **Jacarépedia:**
  - O Rei aparece de capa e coroa (antes mostrava a pose de medo).
  - Close no rosto do Rei Caiman e do Bebezinho na aba Chefões.
  - Close no rosto dos três manos (Gordin, Magrin e Fortin) também. No Gordin, a foto da Jacarépedia é a pose de bola, então o close pega a cabeça em cima dela; no Magrin, a thompson fica na frente do focinho, como no sprite.

## Ordem dos chefões: Bebezinho antes do Rei Caiman e o Açu albino na vaga 9

| # | Depois da wave | Chefão | Cenário |
|---|---|---|---|
| 1 | 10 | Jacaré Açu | Pântano |
| 2 | 20 | A Cuca | Pântano |
| 3 | 30 | Crocodilo do Nilo | Cheia |
| 4 | 40 | Anaconda | Cheia |
| 5 | 50 | Jaré | Queimada |
| 6 | 60 | Gavial Armado | Queimada |
| 7 | 70 | Bebezinho e os Manos | Místico |
| 8 | 80 | Rei Caiman (fecha o Místico) | Místico |
| 9 | 90 | Jacaré Açu Albino | Assombrado |
| 10 | 100 | Purussaurus | Assombrado |

- O Açu albino é o Açu que volta, com a força da wave dele: 99.000 de vida (9x o primeiro Açu) e cerca de 6,9x o dano. Ele não tem vaga própria no Boss Run, que tem uma entrada só para o Açu.
- O anúncio dele agora é sempre "JACARÉ AÇU ALBINO · o irmão branco veio vingar o rei", e a barra mostra JACARÉ AÇU ALBINO.
- No painel dev, a dica da wave 90 diz "chefão 9 (açu albino)".
- Testado no navegador: a ordem das 10 vagas, o Bebezinho na wave 77 e o Rei Caiman na 88 (Místico), e o Açu albino na 99 (Assombrado) com o anúncio novo. Sem erros no console. O armazenamento do navegador de teste foi restaurado.

## Cheats de teste e retrato do Purussaurus só com a cabeça

- **Cheat `chefoes`** (temporário, como o `bichos` e o `cutscene`): digitar em qualquer tela libera o Boss Run inteiro até recarregar a página. Nada é salvo nem enviado ao banco.
- **Cheat `umtiro`**: digitar liga e desliga. Ligado, qualquer acerto (tiro, golpe ou parceiro) mata o inimigo na hora. Os chefões levam o máximo que cada luta deixa: o Açu cai no primeiro acerto, mas quem tem escudo, monolitos ou limite de dano por janela (Rei Caiman, Purussaurus) ainda passa pelas fases, só que bem mais rápido.
- **Purussaurus:** o ícone da barra do chefão e o retrato do Boss Run mostram só a cabeça (os primeiros 98 px do sprite, sem o pescoço).
- Testado no navegador:
  - `chefoes` abriu as 9 cartas do Boss Run sem gravar nada.
  - Com `umtiro`, básicos e tank morreram com um acerto; o Açu caiu no primeiro, o Purussaurus em 14 rajadas e o Rei Caiman em 21. Digitar de novo desligou.
  - Retrato do Purussaurus só com a cabeça, inclusive na silhueta.
  - Sem erros no console.

## Final do jogo, modo infinito e ranking de quem zerou

**O jogo agora tem fim:** sobreviva 100 waves e derrote o Purussaurus.

- **Vitória:** quando o primeiro Purussaurus cai, a luta segue 2 s e a tela escurece (`endWin`):
  1. "SUA CASA ESTÁ SEGURA" e, logo depois, "por enquanto..." em vermelho, com a fanfarra de vitória.
  2. Placar: personagem, jornada (100 waves + Purussaurus), tempo, abates, cartas e relíquias. Clique, E ou ENTER segue.
  3. Créditos rolando (uns 20 s; um clique pula). A lista fica em `EW_CREDITS` e é fácil de editar.
  4. Escolha: **CONTINUAR · MODO INFINITO** (ENTER) ou **VOLTAR PARA A JACARÉLANDIA**, que encerra a partida.
- Antes, a vitória no Purussaurus terminava a partida com uma tela de fim de jogo "VITÓRIA!". Essa tela não aparece mais na partida normal.
- **Modo infinito:** depois da wave 100, as waves seguem sem fim, com "WAVE N · INFINITO" no anúncio. Além do que já crescia, cada wave depois da 100 soma (`INF`):
  - vida +4% composta (wave 130: 3,2x);
  - mordida +3% por wave;
  - velocidade +0,6% por wave, até +35%;
  - horda +2% por wave, até 2x.
  - Os chefões continuam a cada 10 waves: Açu albino e Purussaurus se revezam, cada vez mais fortes.
- **Ranking:** a wave enviada não conta mais a luta de chefão como wave. Quem morre no Purussaurus fica com 100, e não 101 como antes. Quem zera entra com 101 na hora da vitória e, no infinito, com a wave em que parar. Como o ranking ordena pela wave, quem zerou sempre fica acima de quem não zerou, e entre eles vale a wave alcançada. Na tabela, quem passou da 100 aparece com **ZEROU** ao lado da wave. Não precisou mudar o banco.
- **Conquista nova:** CASA SEGURA (derrote o Purussaurus depois da wave 100).
- **Purussaurus só com a cabeça** também na apresentação do chefão e na tela de fim de jogo (a cabeça é recortada uma vez e reaproveitada).
- **Açu albino na Jacarépedia e no Boss Run:**
  - Ficha própria na aba Chefões (Assombrado, 99.000 de vida), com close no rosto. Ela é descoberta quando um Açu albino aparece.
  - Boss Run com 10 chefões: o albino ocupa a vaga 9 e libera ao encontrá-lo numa partida (o cheat `chefoes` também libera).
- Testado no navegador:
  - Com `umtiro` na wave do Purussaurus: a vitória apareceu sem tela de fim de jogo. O ranking recebeu 101 (durante a luta, a wave do ranking era 100). A mensagem, o placar, os créditos e a escolha desenharam centralizados.
  - MODO INFINITO levou à wave 101 da tela, com o anúncio novo e a horda maior. VOLTAR levou para a Jacarélandia.
  - Retrato da cabeça do Purussaurus (98 x 68), Açu albino no Boss Run (colorido e silhueta) e na Jacarépedia, tabela do ranking com ZEROU e quadro de conquistas.
  - Sem erros no console. O armazenamento do navegador de teste foi restaurado e nada foi enviado ao servidor.

## Final mais bonito: a casa de pé, créditos com música e a caveira do infinito

- **Sem cartas depois do chefão final.** Antes, a escolha "EVOLUÇÃO LIBERADA!" aparecia por trás da vitória e voltava ao continuar. Agora a wave do Purussaurus não abre cartas: a tela de vitória assume e, ao continuar, vem uma pausa curta antes da wave 101.
- **Ato 1, vitória:**
  - Noite estrelada com lua, mata e vagalumes. A casa iluminada fica no centro, com o seu jacaré na porta.
  - "SUA CASA ESTÁ SEGURA" desce em dourado, na fonte pixel do jogo. No "por enquanto...", pares de olhos vermelhos começam a acender na mata.
  - Placar num painel de madeira, como a loja do Bill:
    - os 10 chefões derrotados, com retrato e ✓;
    - dentes (com o dente de ouro), abates (com a caveira), tempo, cartas e o personagem;
    - as relíquias da partida numa fileira em cima do painel.
- **Ato 2, créditos:**
  - Tocam com a Gator Story, a mesma da vitória, sem trocar de faixa.
  - Seções: criado por, elenco, moradores da Jacarélandia, parceiros de trincheira, os 5 cenários, os 10 chefões (com retrato, cor e a frase de cada um), a sua jornada (números da partida), agradecimentos especiais e um "obrigado por jogar".
  - Segurar o mouse acelera, e ENTER pula.
- **Ato 3, a escolha:**
  - Fundo preto com vinheta vermelha batendo como coração, e dezenas de olhos vermelhos acendendo.
  - A caveira vermelha da caçada, grande, tremendo e brilhando.
  - Rugido do Açu ao entrar, música de chefão e "ELES NUNCA PARAM.".
  - **ENFRENTAR O INFINITO** em vermelho, com caveiras dos dois lados. "descansar na Jacarélandia" fica pequeno embaixo.
- Testado no navegador:
  - Vitória sem cartas, os três atos desenhados, o rugido na escolha e o modo infinito começando sem cartas.
  - Sem erros no console. O armazenamento do navegador de teste foi restaurado.

## Tela de vitória com o cenário do jogo

- **Cenário feito com o que o jogo já tem:**
  - Chão com os tiles de grama do tileset do pântano, misturados pixel a pixel, com grama seca e terra batida em volta da casa.
  - Uma fileira de árvores do jogo no horizonte, onde os olhos vermelhos acendem, mais árvores grandes nas laterais e tufos balançando no chão.
  - Tudo escurecido para a noite uma vez só e guardado (`ewBake`), sem filtro por quadro. A tela inteira leva uns 4 ms para desenhar.
- **Placar:** saiu a fileira dos chefões derrotados. Ficou um painel pequeno de madeira, só com os números e os ícones: dentes, abates, tempo, cartas, relíquias e personagem.
- **Música:** a vitória toca a Gator Story, e ela continua nos créditos.
- Testado no navegador: a cena, o placar e o tempo de desenho. Sem erros no console. O armazenamento do navegador de teste foi restaurado.

## Gator Shooter Theme fora do projeto

- O arquivo `musica/gator-shooter-theme.mp3` e a faixa `theme` saíram do jogo.
- Ela só tocava em dois lugares, que passaram a usar a Gator Story: o campo de treinamento e os créditos.
- Nos créditos, a Gator Story que começa na vitória continua tocando, sem trocar de faixa.
- Testado no navegador: o jogo carrega sem pedir o arquivo e sem erros no console.

## v0.47 Pântano Expandido: Parte 2

O jogo tem fim: 100 waves, 10 chefões e o modo infinito.

- Sobreviva 100 waves: o Bill chega a cada 5 waves e, a cada 10, um chefão vem logo depois dele. Os chefões não contam como wave.
- 10 chefões em ordem fixa, do Jacaré Açu ao Purussaurus. Novos na jornada: Rei Caiman, refeito com monolitos e cutscenes, e o Jacaré Açu Albino.
- Final no Purussaurus: "SUA CASA ESTÁ SEGURA, por enquanto...", com placar e créditos.
- Modo infinito depois da vitória: cada wave mais difícil, sem fim.
- Ranking: quem zerou fica acima de todos, e a luta contra um chefão não conta mais como wave.
- Conquista nova: CASA SEGURA.
- Boss Run com os 10 chefões e sem queda de FPS ao abrir.
- Jacarépedia com close no rosto do Rei Caiman, do Bebezinho, dos manos e do Açu Albino. O Purussaurus aparece só com a cabeça nos retratos.

## Treino da Jacaroa (tutorial)

- **Onde fica:** na extrema direita da Jacarélandia há uma trilha com a placa **TREINO ›**. Andando até a borda na altura da placa, o jogador vai para o campo de treino.
  - Enquanto o treino não foi feito, uma seta rosa pula na trilha.
  - O Bill também comenta: "a jacaroa treina quem chega...".
- **A Jacaroa** fica na frente da casa e ensina uma coisa por vez, no estilo Enter the Gungeon:
  - ela fala num balão rosa;
  - um painel no alto mostra "TREINO DA JACAROA · N/11" e o objetivo atual;
  - a próxima etapa só vem quando o jogador cumpre o objetivo;
  - as falas avançam sozinhas, e E ou ENTER pula.
- **As 11 etapas:**
  1. andar (WASD);
  2. atirar nos espantalhos (5 acertos);
  3. recarregar (R);
  4. golpe com o botão direito: o jacaré tem que cair no golpe. Morreu com tiro, vem outro: "quase! esse aí era no golpe";
  5. correr com SHIFT, com o fôlego;
  6. defender a casa de 5 jacarés (no treino a casa não cai);
  7. pegar os dentes na frente da casa;
  8. escolher uma carta, com a explicação das tags;
  9. escolher uma relíquia;
  10. trocar para a uzi emprestada (tecla 2) e acertar os espantalhos;
  11. modificadores: derrubar dois jacarés de capacete e colete.
- **No fim** ela explica o ritmo (o Bill a cada 5 waves, um chefão a cada 10, 100 waves) e leva o jogador de volta para a Jacarélandia, ao lado da trilha. O treino fica marcado como feito (flag `tut`).
- **Visual provisório:** por enquanto a Jacaroa é o jacaré do jogador tingido de rosa, com um laço. Basta trocar `drawJacaroa` quando o sprite dela chegar.
- Para sair no meio, ESC pausa e o menu volta para a tela inicial.
- Testado no navegador: a entrada pela trilha, as 11 etapas até o fim, a volta para a cidade com a marca de feito, a placa e a seta. Sem erros no console. O armazenamento do navegador de teste foi restaurado.

## Treino da Jacaroa: primeiros ajustes

- Saíram as etapas de andar (o jogador já chegou andando) e de trocar de arma. Agora são 9 tarefas.
- **Pausa no treino:**
  - os botões viram **RECOMEÇAR O TREINO** e **SAIR DO TREINO** (este volta para a Jacarélandia, ao lado da trilha);
  - o balão e o painel da Jacaroa somem enquanto o jogo está pausado.
- **Não começa mais pausado:** se o mouse se soltar no primeiro 1,5 s do treino (a troca da cidade para o campo), o jogo não pausa.
- A placa TREINO na Jacarélandia subiu um pouco.
- Testado no navegador: as 9 tarefas até o fim, os dois botões da pausa e a volta para a cidade. O armazenamento do navegador de teste foi restaurado.

## Treino da Jacaroa vira o Acampamento da Jacaroa (historinha)

- **Cenário próprio:** o treino deixou de ser o campo comum.
  - Chão de terra batida, desenhado pixel a pixel, com grama seca em volta e grama nas bordas. Não tem lagoas, pedras nem vitórias-régias.
  - Luz de fim de tarde.
  - A casa do jogo vira uma **casinha de tábuas** com a plaquinha TREINO.
  - Novos: alvos de madeira (no lugar dos espantalhos), barraca de lona com bandeirinha rosa, fogueira com tocos, baú, caixotes de munição, cercas de troncos e uma moita.
  - As árvores e os tufos do mapa saem de dentro do acampamento durante o treino.
- **A Jacaroa tem vida:**
  - Anda (e corre) até cada ponto da cena e vira para o jogador.
  - Usa a escopeta: no começo está atirando nos alvos e, na defesa, ajuda a derrubar os jacarés.
  - Mostra um "!" quando tem algo novo para dizer e reage ao que o jogador faz ("boa!", "olha só! economizou bala").
- **Roteiro em sequência:**
  1. Ela está treinando e nota o novato.
  2. Os alvos de madeira tombam a cada acerto.
  3. Recarga.
  4. Um jacaré sai da moita para o golpe.
  5. O sino toca e o jogador corre até a casinha com SHIFT.
  6. Defesa da casinha, com ela ajudando.
  7. Ela chuta os dentes para o jogador.
  8. Baú na barraca (E) com as cartas e as tags.
  9. Relíquia "da coleção pessoal" (E).
  10. Dois jacarés de capacete e colete chegam.
  11. Fogueira e despedida.
- **Destaques:**
  - O que é para fazer agora ganha um anel branco pulsando no chão e uma seta.
  - O que se usa com E ganha uma plaquinha "E abrir o baú" ou "E pegar".
  - A câmera vai até a novidade por um instante (os alvos, a moita, a casinha, o baú, os jacarés de capacete).
- O painel no alto mostra "ACAMPAMENTO DA JACAROA · N/10".
- Testado no navegador:
  - As 10 tarefas até o fim, a volta para a Jacarélandia e o recomeço do treino.
  - A Jacaroa atirando na defesa e chutando os dentes, o baú e a relíquia com E.
  - Sem erros no console. O armazenamento do navegador de teste foi restaurado.

## Acampamento da Jacaroa com os sprites dela

- Os sprites enviados ficam em `sprites/jacaroa/`: o GIF original (`jacaroa-acampamento.gif`) e os recortes (`corpo`, `maos-1`, `maos-2`, `arma`, `barraca`, `caixote-p`, `caixote-g`). Os recortes estão embutidos no jogo em base64.
- **Jacaroa:**
  - O corpo dela (de óculos e laço vermelho) foi espelhado para ficar virado como o do jogador.
  - Ela anda com as pernas do jogador pintadas de rosa, no mesmo esquema do `walkFrame` (`jacFrame`).
  - As mãozinhas trocam de quadro enquanto ela anda.
  - Quando atira, segura a arma dela, apontada para o alvo.
- **Barraca e caixotes** com os sprites dela: a barraca de circo verde com a bandeira e caixotes grandes e pequenos espalhados.
- **Alvos:** voltaram a ser os espantalhos do jogo. Cada um tomba para um lado quando é derrubado.
- **Cerca:** a cerca do jogo (a mesma do Cercado), em trechos nos cantos do acampamento.
- Na despedida, ela senta no toco do outro lado da fogueira, e não mais em cima do fogo.
- Testado no navegador: o roteiro inteiro com os sprites novos e os espantalhos tombando. Sem erros no console. O armazenamento do navegador de teste foi restaurado.

## Acampamento da Jacaroa: casa, baú, besta e hitbox

- **Casa e baú com sprite:** a casinha do treino usa `sprites/jacaroa/casa.png` (86x60, mesmo tamanho da casa do jogo) e o baú usa `sprites/jacaroa/bau.gif` (fechado / aberto, com brilho quando abre). Os quadros do baú também estão em `bau-1.png` e `bau-2.png`.
- **A Jacaroa usa a besta do jogo:** ela segura a mesma besta do jogador (abaixada quando não atira) e dispara flechas de verdade, com o desenho das flechas do jogo. O dano chega quando a flecha acerta.
- **Pernas dela:** saiu o filtro de matiz que deixava as pernas escuras. Agora as cores das pernas viram os rosas do corpo dela, por claridade.
- **Hitbox:** o jogador não atravessa a barraca, o baú, os caixotes, a fogueira, os postes, as cercas nem os espantalhos em pé. A Jacaroa contorna a fogueira, a barraca e os caixotes, e espera ao lado do baú, não em cima dele.
- **Cartas e relíquia:** ela explica primeiro e a escolha só abre quando a fala termina (E adianta). Com a escolha aberta, o balão e o painel do treino somem.
- **Destaque:** a seta fica logo acima do anel no chão, não lá no alto.
- **Cenário:** a terra batida ficou só na frente da casa, em volta da fogueira e no pé do estande, ligada por trilhas. O resto é grama com florzinhas, pedrinhas e os tufos do mapa. Também entraram postes com lampião (luz quente) e toras de sentar na fogueira.

Testado no navegador: o treino inteiro rodou (alvos, recarga, golpe, corrida, defesa, dentes, carta, relíquia, capacetes, fogueira) e voltou para a Jacarélandia com a marca do tutorial. A colisão empurra para fora do baú e da fogueira, a tela de cartas e a de relíquia aparecem sem o balão por cima, e no fim ela fica na tora, ao lado da fogueira. Sem erros no console. O save foi restaurado depois.

## Jacaroa com mãozinhas e trilha com troca de mapa

- **Mão da Jacaroa** (`sprites/jacaroa/mao.png`): funciona como nos personagens da Jacarélandia. Ela tem duas mãozinhas soltas que balançam no passo: a de trás fica escurecida atrás do corpo e a da frente fica na frente. Quando ela atira, as duas seguram a besta (uma no gatilho, outra na frente da arma), e ela fica mirando um pouco mais depois do disparo.
- **Trilha mais suave:** ao encostar na borda da direita, o jacaré continua andando sozinho para fora da tela enquanto a tela escurece. No acampamento, ele chega andando, com a tela clareando, como quem acabou de mudar de mapa. Na volta é igual ao contrário: a tela escurece no acampamento e o jacaré entra na Jacarélandia pela trilha, andando para a esquerda.

Testado no navegador: ida pela trilha (escurece em 0,7 s, chega andando no acampamento), as mãos parada e mirando, e a volta (escurece, entra andando na cidade). Sem erros no console. O save foi restaurado depois.

## Acampamento da Jacaroa: cutscenes, poder especial e hitbox de verdade

- **Chegada pela esquerda:** o jacaré entra andando pela borda esquerda do mapa de treino, por uma trilha de terra que passa entre os espantalhos, enquanto a tela clareia. A Jacaroa atira nos alvos durante a chegada e só começa a falar quando ele para.
- **Falas viram cutscenes:** quando ela fala, aparecem faixas pretas em cima e embaixo, a câmera aproxima e enquadra os dois, e o jogador fica parado (sem andar, atirar, golpear nem usar o poder). O painel de objetivo some durante a cena, e embaixo aparece "E: continuar". As falinhas rápidas durante as tarefas (os "boa!", a explicação das cartas) continuam sem travar nada.
- **Sem spoilers:** saíram as falas sobre o Bill, a loja, o contrabandista, os chefões e as 100 waves. O dente agora "é o que paga as coisas por aqui", a relíquia é "guarda bem, não é todo dia que alguém te dá uma dessas", e a despedida ficou "o resto... o pântano te ensina".
- **Passo novo, o poder especial:** depois do golpe, ela fala do truque de cada um (BERRO, ESQUIVA ou FERA, conforme o personagem). Aparecem 3 jacarés, o jogador aperta ESPAÇO e depois derruba os jacarés. A recarga do poder é zerada no começo do passo. O passo é pulado se o personagem não tiver poder.
- **Hitbox das caixas e objetos:** viraram retângulos na pegada de cada objeto (a parte de baixo do sprite), e não mais elipses finas na base. Isso vale para barraca, baú, caixotes, postes, toras da fogueira e cercas; a fogueira e os espantalhos continuam com elipse. A largura do corpo do jacaré também conta, então ele não entra pela metade nas caixas.

Testado no navegador: chegada pela esquerda, cena com faixas e jogador parado (andar durante a fala não move), o treino inteiro com o poder usado pela tecla ESPAÇO, cartas, relíquia e a volta para a Jacarélandia. Os 17 retângulos de hitbox empurram o jogador para fora. Sem erros no console. O save foi restaurado depois.

## Acampamento da Jacaroa: sobreposição dos objetos

- **Profundidade certa:** o jogador entra na ordem de desenho pelo centro do corpo, mas os objetos do acampamento usavam a base deles. Por isso, quem parava logo na frente de um caixote aparecia atrás dele. Agora cada objeto compara a base dele com os pés do jogador.
- **Cada caixote e cada trecho de cerca tem a sua profundidade.** Antes, todos os caixotes dividiam uma única profundidade, e todas as cercas também.
- **Barraca:** a profundidade dela fica um pouco acima da base, então as abas baixas da lona não cobrem mais quem passa ao lado. A hitbox foi alargada até as pontas da lona.
- **Proteção:** se a casa ainda não tiver posição quando o treino começa (mapa recém-montado), o acampamento usa o centro do mundo, e o chão guardado em cache é refeito quando a casa muda de lugar.

Testado no navegador: na frente do caixote o jogador aparece por cima, atrás dele fica coberto, e ao lado da barraca não some mais embaixo da lona. Sem erros no console. O save foi restaurado depois.

## Tutorial no menu, Luva de Couro, inventário e cutscenes sem ações

- **O tutorial saiu da Jacarélandia:** a trilha da borda direita, a placa "TREINO" e a seta rosa foram removidas, junto com a fala do Bill sobre a trilha.
- **TREINAMENTO virou TUTORIAL** no menu principal e abre o acampamento da Jacaroa. Ao terminar (ou sair pela pausa), volta ao menu, com a tela clareando.
- **Primeira vez no JOGAR:** quem nunca jogou uma partida e nunca fez o tutorial passa por ele antes, e depois segue para a Jacarélandia. Isso acontece uma vez só (marca `tutOffer`).
- **Cartas e tags com fala imersiva** (numa cutscene, antes de abrir o baú): cada carta é um truque que fica com você até a sua casa cair, e as cartas da mesma cor se entendem e ficam mais fortes juntas.
- **A relíquia é sempre a LUVA DE COURO, sem escolha:** ela conta a história da luva e o que uma relíquia faz, e o jogador pega a luva com E (aparece o aviso "LUVA DE COURO · relíquia: a faca empurra +25%").
- **Passo novo, o inventário:** depois da luva, ela pede para abrir o TAB e olhar o que você carrega. O passo termina quando o inventário é fechado.
- **Cutscenes travam tudo:** uma trava única (`cineLock`) vale para conversas, a chegada do contrabandista, a transformação da fera, as barras de cinema dos chefões, as entradas de chefão (erupção, gavião...) e as falas do tutorial. Durante a cena não dá para golpear, atirar, usar o poder, recarregar, trocar de arma, abrir o inventário nem usar a porta. O golpe corpo a corpo era checado antes da trava antiga, por isso dava para golpear alguns chefões na entrada.
- **Inventário:** a aba JACAREPÉDIA só aparece depois que o livro aparece na Jacarélandia (`v_book`), e a aba MISSÕES só depois do quadro (`v_board`). As abas se recentralizam conforme a quantidade. A aba de missões agora mostra só a missão ativa (com a carteira de caudas); o quadro e as missões registradas ficam no quadro da cidade.

Testado no navegador: o botão TUTORIAL abre o acampamento e o fim volta ao menu; o tutorial inteiro rodou com a luva entregue; numa fala, TAB, ESPAÇO e o golpe ficaram bloqueados; o inventário de um jogador novo mostra só INVENTÁRIO, e as abas aparecem conforme as marcas da cidade, com a aba de missões só com a ativa. O save foi restaurado depois.

## Fim do tutorial: carteirinha APROVADO, conquista e acampamento livre

- **Carteirinha do pântano:** depois da última fala, sobe uma carteirinha com a foto do jacaré, o nome, a função "DEFENSOR DA CASA", a data e a assinatura da Jacaroa. Um carimbo vermelho desce grande e bate torto no canto, "APROVADO · NA DEFESA DE PÂNTANO", com tremida na tela e respingos de tinta. E ou clique continua. A carteirinha é cena: nada de ação enquanto ela está na tela.
- **Conquista nova, APROVADO** ("complete o tutorial da Jacaroa"): vem no carimbo. Quem já tinha feito o tutorial antes ganha a conquista na próxima checagem. A mesa de conquistas passa a ter 4 colunas sozinha.
- **Acampamento livre:** depois da carteirinha, o painel mostra "TUTORIAL COMPLETO" e "treine à vontade · a saída é a trilha à esquerda", com o anel e a seta na saída. Dá para andar e atirar com munição sobrando; os espantalhos tombam com um tiro e levantam sozinhos depois de 3 s.
- **Saída natural:** perto da trilha, a Jacaroa se despede ("vai lá, novato. e volta inteiro!"). Na borda, o jacaré continua andando para a esquerda enquanto a tela escurece, e volta ao menu (ou segue para a Jacarélandia, na primeira vez pelo JOGAR).

Testado no navegador: a carteirinha com o carimbo e a conquista gravada; no modo livre, andar, atirar, espantalho caindo e levantando; a despedida e a saída pela trilha levando ao menu. Sem erros novos no console. O save foi restaurado depois.

## Tutorial: carteirinha verde, queda sem game over, falas mais calmas

- **Carteirinha:** o carimbo APROVADO agora é verde, um pouco menor e no canto de baixo à direita, sem cobrir a assinatura da Jacaroa. A foto é 3x4, com o rosto do jacaré de perto.
- **A carteirinha só aparece na primeira vez** que o tutorial é completado. Nas próximas, depois da última fala o jogador já fica livre no acampamento.
- **Música:** ao entrar no tutorial, a música recomeça do início, em vez de continuar a do menu.
- **Falas mais calmas:** as falas são escritas mais devagar e ficam mais tempo na tela antes de passar sozinhas (E continua adiantando).
- **Corrida:** em vez de uma fala só, ela explica em quatro: o sino da casa avisa que tem jacaré chegando, andando não dá tempo, segurar SHIFT para correr (cansa), e então "corre!". O objetivo virou "segure SHIFT e corra até a casinha".
- **Dentes:** o jacaré que cai larga dentes, dente é o dinheiro do pântano, e é só passar por cima que eles vêm sozinhos. O objetivo virou "passe por cima dos dentes (faltam N)".
- **Sem game over no tutorial:** se o jogador morre ou a casa cai, não aparece mais a tela de game over (cujo "recomeçar" levava ao treino antigo). A Jacaroa corre até o jogador numa cena: "opa, opa! deixa que eu cuido deles.", "desse jeito você não vai sobreviver no pântano, novato.", "levanta, sacode a lama e vamos de novo...". Os jacarés somem, a vida e a casa voltam cheias, e o passo recomeça do começo.
- **Pausa:** os botões dizem "RECOMEÇAR O TUTORIAL" e "SAIR DO TUTORIAL".
- **Espantalhos do acampamento:** ao levar um tiro, não soltam mais um chapéu voando por cima do desenho, nem entortam e esticam. Só piscam e tombam.

Testado no navegador: a carteirinha verde com a foto de perto, a segunda conclusão sem carteirinha, morrer e deixar a casa cair no passo de defender a casinha (cena, jacarés limpos, passo de novo), e o espantalho acertado tombando reto. O save foi restaurado depois.

## Tutorial: música contínua e saída com transição

- **Música:** entrar no tutorial não reinicia mais a música. A do menu segue tocando do ponto em que estava (isso desfaz o reinício da rodada anterior).
- **Balão na saída:** a despedida da Jacaroa (e a última fala dela) não fica mais presa na tela ao sair. Durante a saída, o balão e o painel de objetivo somem.
- **Transição de saída:** ao chegar na trilha, o jacaré segue andando enquanto a tela escurece suavemente (1,1 s), segura um instante no preto e o menu clareia devagar (0,9 s). Na primeira vez pelo JOGAR, o caminho para a Jacarélandia continua com o mesmo escurecer.

Testado no navegador: sair pela trilha escurece sem balão nem painel, o menu clareia e a transição termina. O reinício da música foi removido do código; não deu para ouvir no navegador de teste. O save foi restaurado depois.

## Baús de relíquia e o novo pós-luta do chefão

- **Sprites:** `sprites/baus/baus.gif` (2 quadros: fechado e aberto) e `baus-strip.png` (os dois quadros lado a lado, embutido no jogo).
- **Relíquia de evento ou de chefão vira um baú:** ela não entra mais direto no inventário. Cai um baú do alto, que quica no chão. Vale para:
  - o chefão;
  - A CAÇADA e CABEÇA A PRÊMIO (os baús caem na frente da casa);
  - a NOITE DO CONTRABANDO (o baú cai do lado do jogador).
  Continuam na hora: a relíquia do presente, o item do pacto com o diabo (é uma compra) e a escolha de relíquia da wave 1.
- **O sprite muda com a relíquia:**

  | Baú | Relíquia |
  |---|---|
  | madeira pequeno | comum (menos de 70 dentes) |
  | madeira grande | média (70 a 119) |
  | ouro pequeno | cara (120 ou mais, ou de fim de jogo) |
  | ouro grande | de chefão |
  | preto com chifres | amaldiçoada |

- **Mais destaque que o presente:** coluna de luz alta na cor do baú, brilho em volta, faíscas subindo, anel pulsando no chão e o nome em cima ("BAÚ RARO", "BAÚ DE CHEFÃO"...). A relíquia que está num baú fechado não é sorteada de novo.
- **Só abre fora da luta:** durante a wave o brilho fica mais fraco e, chegando perto, aparece um cadeado com "fim da wave". Depois que a wave acaba (intervalo, visita do Bill ou pós-chefão), basta chegar perto e apertar E. A tampa abre com um clarão, a relíquia sobe com o nome e entra no inventário. Sem relíquia sobrando, o baú dá 40 dentes.
- **Pós-luta do chefão (rework):**
  - O chefão morre e o jogo não corta mais para a cena de entrar em casa.
  - O baú de chefão cai entre o lugar onde ele morreu e a casa, e a música fica em silêncio.
  - O painel de cima mostra "ABRA O BAÚ". Ao abrir, vem a relíquia de chefão e, logo depois, a escolha de SUPER carta.
  - Depois disso, o painel mostra "ENTRE EM CASA", com uma seta sobre a porta. O jogador vai até a porta e aperta E, como na visita do Bill.
  - Lá dentro a noite passa (e, no chefão que fecha o cenário, o pântano muda), e a próxima wave começa normalmente.

Testado no navegador:
- os 5 baús e o baú trancado na luta;
- abrir no fim da wave, com a relíquia entregue e sem cartas;
- Açu na wave 11: baú no chão, relíquia, SUPER carta, porta liberada só depois e entrar em casa levando à wave 12;
- o cenário só trocando lá dentro, depois de entrar pela porta.

A música em silêncio foi feita no código; não deu para ouvir no navegador de teste. O save foi restaurado depois.

## Dante, o caçador de recompensas

- **Sprites:** `sprites/dante/dante.gif` (4 quadros: as poses montadas e as peças) e `dante-strip.png` (4 poses de 36x32 e a espingarda, embutido no jogo).
- **O caçador das missões agora é o Dante:** o caçador provisório (o jogador pintado de escuro, com chapéu e rifle) foi trocado pelo sprite dele, com a espingarda nas costas. Parado, de vez em quando ele mexe a mão; falando, gesticula (as 4 poses do GIF). Em cima dele aparece "DANTE · caçador de recompensas".
- **Sotaque:** as falas de pagamento têm um italiano no meio: "serviço limpo, amico", "perfetto!", "capisce?", "registrado, bello!", "ecco, suas caudas".
- **Apresentação:** na primeira vez que ele aparece (marca `dante1`), ele se apresenta antes de pagar: "buongiorno! Dante, caçador de recompensas", "vim de bem longe atrás de caçada boa, capisce?", o pagamento e "no quadro sempre tem mais serviço, amico!". As falas esperam a cena de chegada do Bill acabar.
- **Ficha do Dante:** na aba MISSÕES do inventário, um cartão com o retrato dele e a descrição ("Caçador de recompensas profissional. Esse crocodilo vem de bem longe...").
- **O nome dele nos textos das missões:**
  - os papéis do quadro dizem "PEDIDO PELO DANTE, O CAÇADOR";
  - os avisos de missão cumprida e o inventário dizem "o Dante vem com o próximo Bill";
  - a fala do Bill sobre o quadro na Jacarélandia apresenta o Dante.

Testado no navegador: o Dante aparece ao lado da carroça numa visita do Bill com missão cumprida, se apresenta depois da cena do Bill e paga as caudas; a ficha aparece na aba de missões. O save foi restaurado depois.

## Dante australiano, sons dos baús, progressão pelos NPCs e conquistas novas

- **Sotaque do Dante:** agora é australiano ("g'day, mate!", "crikey!", "sem stress", "cobber", "vim lá do outback").
- **Sprite do Dante:**
  - Guardado em `sprites/dante/dante-sheet.png` (os 4 quadros do GIF lado a lado).
  - Na partida (ao lado do Bill), ele é montado por peças: pernas, corpo, mão e a espingarda nas costas. Falando, a mão gesticula e as pernas alternam.
  - A pose encostada girando a faca aparece só na Jacarélandia, com ele encostado no quadro.
- **Jacarélandia:**
  - O quadro de missões mudou para cima, à direita da cabana. O Dante fica encostado nele. Uma árvore saiu de trás do quadro.
  - A mesa de conquistas ficou no lugar antigo do quadro.
  - A Cuca aparece na cidade, mexendo o caldeirão, depois que o jogador chega nela numa partida.
- **Sons dos baús:** assobio caindo, baque ao pousar, quique, cadeado chacoalhando (apertar E na luta faz o baú tremer), tilintar perto, aviso ao chegar perto, destrancar no fim da wave, rangido da tampa, estouro ao abrir e um brilho próprio para cada tipo de baú. O baú do chefão toca uma fanfarra; o amaldiçoado, um acorde sombrio.
- **Progressão: cada NPC libera um sistema na primeira conversa.**
  - **Dante → bônus inicial.** A primeira conversa dá a missão APRESENTAÇÃO ("chegue na wave 8 sem a casa cair"). Quando ele paga, diz "toma, leva isso pra próxima" e o bônus inicial passa a aparecer em toda partida.
  - **Contrabandista → relíquia da wave 1.** Até a primeira conversa, ele aparece sempre na cidade (depois volta aos 35%).
  - **Cuca → feitiço do pântano.** A condição da partida agora se chama FEITIÇO DA CUCA e só aparece depois de conversar com ela. Na conversa ela mexe o caldeirão, que pisca roxo e verde.
  - Enquanto o bônus e a relíquia estão travados, os jacarés das 10 primeiras waves têm menos vida (12% sem o bônus e 10% sem a relíquia).
  - As conversas têm várias falas: E passa para a próxima, e a última libera o sistema com um aviso na tela.
- **Conquistas: 46 no total.**
  - As 26 antigas ficaram mais difíceis (ids novos, por isso a versão fácil não conta).
  - Exemplos: 1.000 / 10.000 / 50.000 / 100.000 abates, waves 20, 40, 60 e 90, chefões vencidos com a casa acima da metade, wave 30 com os 3 jacarés.
  - 20 novas: Bebezinho, Rei e Açu Albino, 3.000 abates numa partida, wave 30 sem comprar nada, 2.000 abates no golpe, 10 waves seguidas sem a casa levar dano, wave 20 em menos de 15 minutos, 5 super cartas, Cuca na lua cheia, 5 feitiços, caudas, missões, carroça, parceiros, escolhas da noite, baús, baú amaldiçoado, os 10 chefões e a wave 120.
  - A mesa agora tem páginas de 24 conquistas (A/D ou setas nos cantos).
  - As missões que dependiam das conquistas antigas passaram a usar as novas.

Testado no navegador:
- conversas com o Dante (missão dada) e com a Cuca (feitiço liberado);
- partida sem bônus inicial e sem relíquia na wave 1 quando estão travados;
- Dante pagando a apresentação e liberando o bônus;
- baú amaldiçoado aberto com os sons e a conquista;
- mesa de conquistas na página 2;
- nenhum erro no console. O save foi restaurado depois.

## Dante: jacaré velho, encontro na wave 15 e apresentação nova

Esta seção substitui o que a anterior diz sobre o sotaque, o tamanho e a apresentação do Dante.

- **Tamanho:** o pixel do Dante agora é igual ao do jogador (`DANTE.k = SCALE`), na partida e na Jacarélandia.
- **Rifle:** o sprite do GIF vinha com as duas mãos desenhadas. Elas foram apagadas em `sprites/dante/dante-sheet.png` (o `dante.gif` original não mudou).
- **Falas:** nada de palavras em inglês. Ele é um jacaré velho, de R puxado no fim das palavras ("caçadorr", "trabalharr") e risada "herherherher".
- **Wave 15 (marca `dt_met`):** na primeira visita do Bill a partir da wave 15, ele chega andando e conversa com o Bill numa cena (`DANTE_CENA`). Depois fica ao lado da carroça: E puxa assunto (`DANTE_PAPO`).
- **Jacarélandia:** antes do encontro, o Dante não aparece e o quadro fica vazio. Na volta, o Bill mostra ele na cutscene, e a primeira conversa (marca `dt_hub`) entrega a missão.
- **Missão APRESENTAÇÃO (`apres15`):** chegar de novo até o fim da wave 15. Já vale na partida que começa em seguida. Até ser paga, é a única do quadro: as outras missões e os marcos esperam na fila (`missLocked`).
- **Pagamento:** três falas, libera o bônus inicial (marca `dt_bonus`) e o quadro recebe as outras missões.

Testado no navegador: cena da wave 15, conversa ao lado da carroça, cutscene e conversa na Jacarélandia, quadro só com a APRESENTAÇÃO, missão cumprida na wave 15 e paga na mesma visita do Bill. Nenhum erro no console. O save foi restaurado depois.

## Histórico de partidas e marcos do começo (banco)

Para equilibrar o jogo com dados do teste com jogadores. Tudo anônimo: só o token do ranking (o banco guarda o hash).

- **Para ligar:** no Supabase > SQL Editor, rode `supabase/progresso.sql` de novo e depois `supabase/partidas.sql`. Enquanto não rodar, o jogo funciona igual e guarda até 20 partidas na fila do navegador.
- **Partidas (tabela `runs`, função `save_run`):** uma linha por partida, mesmo sem apelido: versão, personagem, arma, golpe, wave, chefão, tempo, abates, como acabou, quem derrubou, bônus inicial, feitiço, relíquias, cartas, dentes ganhos e gastos, compras e missão.
- **Como acabou (`ended`):** `casa`, `jogador`, `venceu`, `saiu` (largou pelo menu) ou `fechou` (fechou a aba ou travou).
- **No jogo (`runLogTick`, `runLogEnd`, `runLogSend`):** a partida em andamento fica salva no navegador a cada wave (`gs_run_cur`). Ao acabar, entra na fila (`gs_run_q`) e só sai quando o banco confirma. Fechar a aba já tenta enviar. O id é criado no jogo, então reenviar não duplica.
- **Fora do histórico:** Boss Run, painel dev, cheats `umtiro` e `cutscene`, e testes por URL (`?wave=`, `?condicao=`, `?trocachefe`).
- **Marcos (tabela `milestones`):** o banco anota a data sozinho (gatilho na tabela `progress`): tutorial, primeira partida, wave 15, conheceu e conversou com o Dante, cumpriu a apresentação, liberou bônus, relíquia e feitiço. Marcos anteriores à tabela ficam sem data.
- **Limite de flags por jogador:** 200 → 600 (`progresso.sql`). Com todas as conquistas e missões, passava de 200 e o progresso parava de salvar no servidor sem aviso.
- **Para ler:** `supabase/consultas.sql` tem 10 consultas prontas (últimas partidas, onde acabam, personagens, compras, relíquias, cartas, funil do começo...).

Testado no navegador com o envio simulado: casa caiu, jogador caiu, venceu, saiu no meio, fechou a aba, partida recuperada na abertura, fila sem conexão, e painel dev e Boss Run de fora. Nenhum erro no console. Os arquivos SQL ainda não foram executados num banco. O save foi restaurado depois.

## Começo mais claro: entrar em casa, tour da loja e caudas

- **"entre em casa":** ao fechar a loja do Bill (ou abrir o baú do chefão), aparece o mesmo texto roxo da Jacarélandia no canto de baixo à esquerda, até o jogador entrar (`drawHomeGoal`, `goalText`). Substitui a gaveta roxa, que já estava desligada.
- **Porta antes da loja:** apertar E na porta sem ter passado na loja não fazia nada. Agora o Bill chama o jogador para a carroça.
- **Tour da loja (`SHOP_TOUR`, marca `shopTour`):** na primeira vez que a loja abre numa partida, o Bill mostra dentes, ARMAS, DEFESA, o item escolhido, o conserto da casa e a saída. Clique, E ou ENTER passa; ESC pula. Quem já jogava também vê uma vez.
- **Caudas (`tailsOn`):** a moeda só aparece depois da primeira missão paga. Antes disso a carroça da Jacarélandia não abre, o quadro mostra a recompensa como "???" e o inventário não fala em caudas.
- **Explicação:** no primeiro pagamento, o Dante conta o que é cauda e que o que se compra com ela vale para sempre. Na volta, uma cena curta do Bill mostra a carroça (passo `cart` do `HUB_INTRO`).

Testado no navegador: tour inteiro, reabrir a loja sem repetir, texto e porta, carroça fechada sem caudas e aberta com caudas, pagamento do Dante, cena da carroça e quadro com "???". Nenhum erro no console. O save foi restaurado depois.

## Painel dev: zerar o save para testar do começo

- **Onde:** painel dev (P, ou 0806 no treino) > aba JOGO > SAVE. Os dois botões pedem um segundo clique para confirmar.
- **zerar save:** guarda o save inteiro no navegador (`backup_save`), limpa tudo e recarrega. O jogo começa como na primeira vez, com tutorial. Apelido, token, sons e configurações ficam.
- **zerar de novo:** recomeça do zero sem trocar o backup, que é sempre o save de verdade.
- **voltar ao meu save:** apaga o save de teste e devolve o guardado.
- **Banco:** enquanto o save de teste está ativo (`testSave`), o `sbRpc` só deixa ler o ranking. Nada do teste vai para progresso, Jacarépedia, histórico de partidas ou ranking.
- A troca é feita no começo do script, ao recarregar, para o jogo aberto não gravar por cima.
- O backup fica só neste navegador: limpar os dados do site com o save zerado perde o backup (o que está no banco continua lá).

Testado no navegador: zerar, jogar com o save de teste, zerar de novo e voltar. O save voltou com as mesmas marcas e números.

## Menu inicial novo, SUPORTE e o aprendiz da Cuca

- **Menu:** JOGAR, TUTORIAL, RANKINGS (abre a janela do ranking), CONFIGURAÇÕES, ATUALIZAÇÕES (os patch notes) e SUPORTE. HISTÓRIA saiu do menu; a tela ainda abre com a tecla H.
- **Selo "NOVO!":** foi para o canto de cima da tábua, porque cobria o texto de ATUALIZAÇÕES.
- **SUPORTE (`openSupport`, `SUP`):** o jogador escolhe RELATAR BUG ou DAR OPINIÃO e escreve até 1000 letras. Vão junto só dados técnicos, e a tela avisa quais (`supInfo`). Se der erro ou fechar sem enviar, o texto continua lá até recarregar a página.
- **Banco:** `supabase/suporte.sql` cria a tabela `feedback` e a função `send_feedback` (20 segundos entre mensagens, 10 por dia por jogador). Para ler, consulta 11 do `consultas.sql`. Sem rodar o arquivo, o envio dá erro.
- **Consultas:** os personagens agora aparecem com o nome do jogo (Frank Jaré, Ricky Gavi, Tony Croc) em vez do nome interno (billy, ricky, tony).
- **Cuca fora da Jacarélandia:** no lugar dela, um aprendiz de chapéu roxo se esconde atrás de uma árvore de baixo (`aprSpot`, `drawHubAprendiz`). Só aparece para quem já encontrou a Cuca, sem cena nem aviso. De longe ele faz um "psst..."; de perto, sai de trás da árvore.
- **Spoiler (`APR_SPOIL`):** a primeira conversa de cada visita conta o feitiço já sorteado para a próxima partida.
- **Feitiço da Cuca:** antes era liberado na conversa com ela. Agora liga sozinho depois de encontrar a Cuca numa partida.

Testado no navegador: menu, as quatro janelas, SUPORTE com texto curto, erro e envio simulado, aprendiz escondido e de perto, e o feitiço contado igual ao da partida. Nenhum erro novo no console. O `suporte.sql` foi executado e testado no banco em 18/12/2026: envio, recusas, espera entre mensagens e tabela trancada.

## Aprendiz da Cuca: sprite próprio e mais escondido

- **Sprite:** `sprites/aprendiz/aprendiz.gif`. O jogo usa duas poses, com 2 quadros cada: mãos para cima (o susto, quando é visto) e apontando (conversando). A pose caído está no arquivo, mas não é usada.
- **Lugar:** foi para a árvore do canto de baixo à esquerda, longe da fogueira (`APR.tree`). Atrás dela não se vê nada dele.
- **Distâncias:** o "psst..." só aparece a menos de 260 px, a cada 6 segundos. Ele sai de trás da árvore a menos de 170 px (`APR.see`), e o E só funciona depois que ele sai.

Testado no navegador: escondido, susto, conversa e feitiço igual ao sorteado. Nenhum erro novo no console. O save foi restaurado depois.

## Primeira vez no jogo: pergunta do tutorial e cidade fechada

- **JOGAR pela primeira vez** agora pergunta: FAZER O TUTORIAL ou JOGAR DIRETO (`openTutAsk`). Antes ia direto para o tutorial. Depois de responder, não pergunta mais; com ESC, pergunta de novo na próxima vez.
- **Depois do tutorial:** quem veio do JOGAR cai na escolha do jacaré, na fogueira. Antes o jogo chamava `hubEnter()` direto e o jogador andava pela Jacarélandia com o Bill e a Jacarépedia antes da primeira partida.
- **Trava extra:** livro, quadro e Bill só respondem com a cidade aberta (`hubOpen`, depois da primeira partida).
- **ATUALIZAÇÕES:** todas as versões resumidas, com no máximo 5 linhas curtas cada.

Testado no navegador com o save zerado: pergunta, os dois botões, fim do tutorial, entrada na partida, volta para a fogueira e livro fechado antes da primeira partida. Nenhum erro novo no console. O save foi restaurado depois.

## Baús para todas as relíquias, Dante refeito, modais simples e aliados na Jacarépedia

- **Baús:** a cor diz a origem e o tamanho diz o preço (`chestTier`, grande a partir de 70 dentes em `CHEST.big`). Dourado: chefão e contrabandista. Madeira: presente e pacto. Preto com chifres: relíquia amaldiçoada. As de chefão não têm preço e usam o dourado grande.
- **Presente:** a relíquia agora cai num baú, trancado até o fim da wave. Como presente só traz relíquia de até 55 dentes (`ITEM_SRC.giftMaxPrice`), o baú dele é sempre o pequeno.
- **Contrabandista:** no fim da wave 1 cai o baú dourado; abrindo, escolhe 1 de 3 relíquias.
- **Pacto:** caçada e cabeça a prêmio já soltavam o baú no fim da wave; o pacto do diabo agora também (paga na hora, `run.devilDue` guarda a relíquia).
- **Próxima wave:** espera todos os baús serem abertos (`chestWait`), com ABRA O BAÚ no topo.
- **Correção:** abrir um baú comum dava +40 dentes junto com a relíquia e apagava o ícone dela. Os 40 dentes agora só vêm quando não há relíquia sobrando.
- **Dante:** na partida, segura a espingarda com as duas mãos (peças do sprite original). Na Jacarélandia, gira a faca sem a arma nas costas.
- **APRESENTAÇÃO:** paga só o BÔNUS INICIAL, sem caudas. A explicação das caudas passou para a primeira missão que paga caudas.
- **Inventário, aba MISSÕES:** mesma moldura e folhas da aba principal, com a missão ativa, NO QUADRO e CUMPRIDAS. Saiu a ficha do caçador.
- **Quadro de missões:** só nome, objetivo, dificuldade e recompensa.
- **Conquistas:** estante com os 46 troféus numa página; nome e progresso aparecem na plaquinha do troféu apontado (mouse, setas ou WASD).
- **Jacarépedia, ALIADOS:** entram Velho Bill, Crocodilo Dante e Contrabandista (quando encontrados), e textos novos para Tio Tinga e Primo Antony. Grade 5x4.

Testado no navegador: baú de presente, do contrabandista e do pacto do diabo, espera da wave, pagamento da APRESENTAÇÃO e da primeira missão com caudas, e as telas novas. Nenhum erro novo no console.

## Dante com cena em toda chegada, avisos discretos e ajuste de armas

- **Dante:** toda vez que vem pagar missão, chega andando pela direita, com as faixas da cena, e as falas passam no clique ou E (`dcut.L`). Antes só a primeira vez tinha cena; nas outras ele surgia numa fumaça.
- **Lugar:** fica embaixo à direita da casa (`hunterSpot`), sem o nome e o subtítulo em cima.
- **Avisos grandes removidos:** MISSÃO CUMPRIDA, MISSÃO REGISTRADA, MISSÃO NOVA e os de algo liberado usam o aviso discreto da conquista (`sideToast`), com o papelzinho do quadro no lugar do troféu.
- **Chumbada de Pesca (mais fraca):** dano de +30% para +15%, tiro 30% maior (era 45%) e empurrão de 24 para 14.
- **Uzi (mais forte):** dano por bala de 11-19 para 14-24 e tiro menos espalhado (0,16 para 0,13).
- **Revólveres (mais fortes):** dano por bala de 27-47 para 34-59; o teto por bala subiu de 80 para 100.

Testado no navegador: chegada pagando a APRESENTAÇÃO, chegada pagando caudas, primeiro encontro com o Bill, conversa com E e os avisos novos. O balanceamento foi conferido pelos números, sem simulação de partidas.

## Caudas em duas lojas: Bill e Contrabandista

- **Níveis:** cada item tem de 1 a 3 níveis, pagos uma vez e valendo em toda partida. Flags `cb_<id>`, `cb_<id>2`, `cb_<id>3`; `cartLv(id)` lê o nível e `cartUp(id)` vale só em partida (no treino, 0).
- **Carroça do Bill (`CART_ITEMS`, 75 caudas):** dentes no começo (15/30/50), armas, defesas e parceiros mais baratos (4/8/12%), 1ª compra da visita 20% mais barata, aba DEFESA abrindo com mais itens, conserto mais barato, munição mais barata e contratos pagando mais.
- **Mala do contrabandista (`MALA_ITEMS`, 72 caudas):** escolhas da relíquia da wave 1, relíquias por visita, escolhas do bônus inicial, relíquias mais baratas, revenda melhor e visita já na 1ª vinda do Bill.
- **Novo começo:** a relíquia da wave 1 e o bônus inicial são sorteados (1 opção); com caudas viram 2 ou 3. O contrabandista traz 3 relíquias (eram 4), até 6.
- **Itens antigos:** Bota de Couro, Tábuas Extras e Pinga do Tio saíram. Quem comprou recebe as caudas de volta (`CART_OLD`).
- **Contrabandista na Jacarélandia:** fica sempre lá depois da primeira cauda. A 1ª conversa abre a mala (`ct_loja`).
- **Revenda:** o contrabandista nunca paga mais do que cobra, para comprar e revender não dar lucro.
- **Escopeta (mais fraca):** dano por chumbo de 10 para 8,5; cada jacaré atravessado tira 30% do dano (era 20%).
- **Dante:** encosta no quadro da Jacarélandia. No painel dev, aba BILL, dois botões tocam as cenas dele sem mexer no progresso.
- **Painel dev, SAVE:** botão de +20 caudas, só no save de teste.
- **Jacarépedia, ALIADOS:** saíram Bill, Dante e Contrabandista, e Tio Tinga e Primo Antony voltaram ao texto anterior. Grade 4x4.
- **Menu:** "Criado por Icaro Dener" no canto de baixo.

Testado no navegador: compras nas duas lojas, devolução dos itens antigos, efeitos no nível zero e no máximo, baú com 1 relíquia, bônus com 1 carta e as duas cenas do Dante. O balanceamento foi conferido pelos números, sem simulação de partidas.

## Ricky Gavi refeito, uzi e revólver com mais impacto

- **Escolha de personagem:** faixa preta em cima, igual à de baixo, espelhada.
- **Retrato do Ricky:** cores novas (`sprites/interface/retratos/ricky.png`).
- **Pernas do Ricky:** de lado estavam trocadas (pés juntos parado, abertos quando o corpo subia). Agora fica parado com os pés abertos, e os dois aparecem. De frente e de costas usa as pernas do `pernas-frente-costas.gif` (pasta do Ricky), com a barriga cobrindo o alto delas.
- **Parado:** só o peito e a cabeça sobem ao respirar; quadril e rabo ficam no chão (`hipY`). Virado para a esquerda, ele pisca. Corpo de costas novo (`corpo3-up.png`, da `ricky-folha-3.gif`).
- **Rolamento (estilo Enter the Gungeon):** mergulha esticado, bate no chão em 46% do tempo (`DODGE.land`), dá a cambalhota rente ao chão e levanta. Sai rápido e freia no fim (`dodgeSpeedK`), com a mesma distância e duração. Poeira no impulso, na batida e no rastro.
- **Uzi e katana maiores:** o Ricky desenhava as armas em 3/4; agora é tamanho cheio. A katana ficou 20% maior que a antiga (`look: 0.9`). O alcance e o dano do golpe não mudaram.
- **Tiro da uzi e do revólver:** clarão em pixel na boca do cano que atirou (`GUN_FLASH`), bala traçante com miolo branco, coice maior na arma, na câmera e no jogador, faíscas no acerto e sons novos só para o jogador (`sfx.uziP`, `sfx.revolverP`). O revólver solta fumaça, empurra o dobro e trava o tempo por um instante no acerto (no máximo 5 vezes por segundo). Dano e cadência iguais.

Testado no navegador: escolha de personagem, poses do Ricky nas 4 direções, rolamento quadro a quadro, uzi simples e dupla, revólver, katana e os três personagens. Nenhum erro novo no console. O som não foi ouvido, só executado.

## Bônus inicial com 3 escolhas

- **Bônus inicial:** volta a ter sempre 3 opções, de graça.
- **CARTA NA MANGA** saiu da mala do contrabandista (só servia para isso). Quem comprou recebe as caudas de volta (`CART_OLD`: 4 e 7). A mala fica com 5 itens, 61 caudas.

Testado no navegador: as 3 cartas na partida, a devolução das caudas, a katana e as pernas do Ricky de frente e de costas.

## Caudas no painel dev

- Aba JOGO, seção CAUDAS: **+10**, **+100** e **tirar as de teste**, também fora do save de teste (substitui o botão antigo de +20).
- **Carteira à parte (`gs_devTails`):** fica só no navegador. Não conta como cauda ganha (Dante, conquista) e não vai para o banco. A compra gasta primeiro as de teste.
- O item comprado com elas é gravado no save de verdade. Para só testar, usar antes o "zerar save".

Testado no navegador: somar, comprar na mala do contrabandista e tirar as de teste; o save voltou ao que era.

## Sprites das 6 últimas relíquias

- Apito de Caça, Coleira de Dentes, Lata de Graxa, Caixa de Ferramentas, Balança Torta e Almanaque ganharam sprite (`sprites/interface/icones-reliquias-5.png`). Nenhuma relíquia usa mais desenho por código.
- Oficina do Bill e Boa Lábia (itens de cauda) usam os mesmos ícones, então mudaram junto.

Testado no navegador: os 6 ícones, os dois itens de cauda e a conferência de todas as relíquias.

## Reset da progressão (ranking intacto)

- **`supabase/reset-progresso.sql`:** guarda cópia em `progress_antes_reset` e `discoveries_antes_reset`, zera `progress` e `discoveries` e cria as funções `save_progress2`, `get_progress2`, `discover2` e `get_discoveries2`. As antigas ficam sem permissão, para um jogo velho aberto não devolver o progresso. Rodar de novo não apaga nada.
- **Não muda:** ranking e apelidos (`players`), histórico de partidas, marcos e suporte.
- **No jogo (`SAVE_ERA`):** save de era antiga é limpo uma vez em cada navegador, com cópia em `antes_reset`. Ficam token, apelido, configurações, música e partidas ainda não enviadas. Para um reset futuro é preciso mudar a era e também o banco.
- **Ordem:** primeiro o SQL, depois publicar o `index.html`. Não rodar mais `progresso.sql` nem `jacarepedia.sql`.

Testado no navegador com um save falso: limpou uma vez, manteve token e apelido, e o progresso novo continuou depois de recarregar. Um save velho regravado por uma aba antiga é ignorado (o `gs_meta` leva a era), e o JOGAR volta a oferecer o tutorial. O SQL foi executado em 18/12/2026.

## Sprites que faltavam: mercadores, lápides, armadilha, caneca, poste, tronco e fogueira

- **Mercadores da Jacarélandia:** os 12 itens têm ícone próprio (`sprites/interface/icones-mercadores.png`), na ordem da lista: 7 do Bill e 5 do contrabandista. O fundo dos ícones do contrabandista ficou mais claro, para a mala preta aparecer.
- **Lápides dos manos:** uma para cada irmão do Bebezinho (`sprites/boss/lapides-manos.png`).
- **Armadilha:** aberta e fechada (`sprites/defesas/armadilha-strip.png`).
- **Caneca do Tio Tinga:** `sprites/defesas/caneca-tinga.png`, na mão dele e em cima da turma.
- **Poste de luz:** `sprites/cenario/poste-luz.png`, no tutorial e ao lado da carroça do Bill. O brilho acompanha o lampião.
- **Tronco:** `sprites/cenario/tronco.png`, nos assentos da escolha do jacaré e do tutorial, e no disfarce do Crocodilo Australiano (só no treino).
- **Fogueira:** `sprites/cenario/fogueira.png` (lenha e pedras), com a chama animada que já existia por cima. Apagada pelo gelo, fica só a lenha.
- **Morteiro:** atira a mesma granada do lança-granadas, girando (`drawGrenade`).
- As imagens ficam em `PROP_IMG`, no começo do código.

Testado no navegador: escolha do jacaré, tutorial, as duas lojas da cidade e uma tela com todos os sprites lado a lado. Nenhum erro no console.

## Campo de treino reaberto, fogueira nova e poste do Bill

- **Fogueira**: a chama agora é a `sprites/cenario/fogo-p-1..4.png` (4 quadros, a mesma das árvores queimando), em `drawFirePit`. Vale para a Jacarélandia, o tutorial e a defesa Fogueira.
- **Poste do Bill**: `hubLantern` usa a posição fixa de `HUB.bill`; o poste fica fincado no chão e não viaja mais com a carroça na chegada.
- **Campo de treino**: placa TREINO na cerca dos espantalhos da Jacarélandia (`HUB.train`, aparece depois da 1ª partida). E entra; a placa JACARÉLANDIA ou a pausa voltam. Código em `campo*` (modo `test`, com o terreiro do tutorial).
  - **Tiro ao alvo** (30 s), **Só no golpe** (40 s), **Horda de treino** (ondas até cair) e **Corrida** (2 voltas pelas bandeiras): contagem de 3 s, medalhas de bronze, prata e ouro e recorde. Q para.
  - **Armas** e **Golpes**: experimenta a arma e o golpe de cada jacaré. **Jaula**: 1 a 4 soltam jacaré, rusher, range e tank (só os já descobertos na Jacarepédia), E recolhe.
  - **Boneco de dano**: mostra o dano por segundo dos últimos 5 s e o maior acerto.
  - Munição sem fim (o pente ainda recarrega), poder de volta em no máximo 5 s. Cair não dá game over.
  - Não conta para progresso, missões, ranking nem banco; só os recordes ficam no navegador (`gs_campo`). Metas em `CAMPO_ST`.

Testado no navegador (simulação acelerada): os 4 desafios até o fim, troca de armas e golpes, jaula, boneco, queda, pausa, volta para a cidade, partida normal e tutorial; estatísticas iguais antes e depois e nenhum erro no console. A dificuldade das medalhas ainda não foi ajustada jogando de verdade.

## Campo de treino: visual próprio, mais objetos e placas em fila

- **Paleta de anoitecer** (`campoGround`, `drawCampoDusk`): grama azulada, terra lilás, calçada de pedra e luz quente nas tochas, postes e fogueira. O tutorial continua com o fim de tarde dele.
- **Disposição nova** (px do mundo): placas em fila no alto, casa à esquerda (`CAMPO_HOUSE`), arena de areia no meio com a jaula na entrada, estande à direita, acampamento embaixo e três espantalhos soltos. O próximo mapa devolve a casa ao centro.
- **Objetos** em `CAMPO_DECO` (colisão em `CAMPO_SOL`): barraca, fogueira, toras, baú, caixotes, barris, fardos de feno, cavalete de armas, tochas, postes, cercas e varal de bandeirinhas.
- **Placas** só com o desenho: moldura dourada nos desafios, medalha no canto. Nome, regra, recorde e medalhas ficam no **painel do canto superior direito**, que também mostra o desafio em andamento e o resultado.
- Saíram o boneco de dano (texto e dano por segundo) e a faixa fixa do topo.
- A casa só vira alvo (e mostra vida) na Horda; nos outros os jacarés vão atrás do jogador. Metas da Corrida refeitas para o percurso novo: 17, 13,5 e 11 s.

Testado no navegador (simulação acelerada): os 4 desafios, troca de arma e golpe, jaula, saída para a cidade, partida normal e tutorial.
