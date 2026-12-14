# Arena BR v2.0

Simulador Battle Royale em visão top-down, com agentes independentes que aprendem por Q-learning.

## Recursos

- Agentes com cérebros independentes e aprendizado persistente.
- Personalidades que evoluem conforme os resultados das partidas.
- Memória individual de encontros e regiões perigosas.
- Casas, paredes, portas, janelas, móveis e loot.
- Zona segura que fecha em fases; agentes fora dela recebem dano.
- Penalidade por ficar parado e por repetir trajetos.
- 13 ações táticas, com combate, movimentação, busca de cobertura e saque.
- Estatísticas de carreira, ranking e histórico das últimas 100 partidas.
- Replay visual da última partida.
- Clima, florestas, áreas alagadas e eventos de suprimentos.
- Salvamento automático dos cérebros e dos dados da carreira.
- Treinamento sem interface e modo foco para computadores modestos.

## Linux Mint / Linux

Clone o repositório e entre na pasta:

```bash
git clone https://github.com/tsur0-0/Arena_br-.git
cd Arena_br-
```

A fonte foi dividida em partes Base64 para facilitar o envio ao GitHub. O script abaixo junta tudo, valida o arquivo comprimido, reconstrói `arena_br.py`, verifica a sintaxe e inicia o simulador:

```bash
sh reconstruir.sh
```

Caso o Tkinter não esteja instalado:

```bash
sudo apt install python3-tk
```

Treinar sem abrir a janela:

```bash
sh reconstruir.sh --treinar 50 --ias 12
```

Modo foco:

```bash
sh reconstruir.sh --foco --ias 12 --cpu 60 --ram 40
```

Em computadores modestos, comece com 4 a 8 IAs e velocidade baixa na interface.

## Dados e aprendizado

Os dados são salvos em `~/.arena_br/`:

- `brains/`: um cérebro Q-learning independente por agente.
- `carreira.json`: personalidade, memória e estatísticas acumuladas.
- `historico_partidas.json`: histórico das últimas 100 partidas.
- `ultimo_replay.json`: replay visual da última partida.
- `placar.json`: placar geral legado.

O aprendizado é tabular e independente por agente; não é uma rede neural. As estratégias mudam gradualmente com a experiência. Faça backup de `~/.arena_br/` antes de reinstalar ou substituir versões.

## Validação automática

A ação do GitHub em `.github/workflows/validar.yml` reconstrói o código, verifica a sintaxe Python e executa uma partida de teste sem interface a cada atualização da branch principal. Quando a execução é concluída, ela também publica o arquivo `arena_br.py` como artefato de workflow por 14 dias.

## Observação

Este é um simulador experimental inspirado no gênero Battle Royale, não uma reprodução de Free Fire. O projeto utiliza a biblioteca padrão do Python; Tkinter é necessário para a interface gráfica.
