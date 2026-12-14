# Arena BR v2.0

Simulador Battle Royale top-down com agentes independentes que aprendem por Q-learning.

## O que vem nesta versão

- Casas com paredes, portas, janelas, móveis e loot.
- Zona que fecha em fases e causa dano fora da área segura.
- Penalidade por ficar parado e por repetir trajetos em círculos.
- 13 ações táticas: avançar, recuar, circular, atirar, usar parede, procurar cobertura, ir para a zona, saquear, esquivar e fazer peek.
- Personalidades adaptativas e memória individual persistente.
- Carreira, estatísticas por arma e histórico das últimas 100 partidas.
- Replay visual da última partida.
- Clima (limpo, chuva e neblina), florestas, áreas alagadas e eventos de suprimentos.
- Salvamento automático dos cérebros e dados de carreira.

## Baixar e executar

Baixe o arquivo **Arena_BR_v2.0.zip** deste repositório e extraia:

```bash
unzip Arena_BR_v2.0.zip
cd arena_br
python3 arena_br.py
```

Para instalar o Tkinter no Linux Mint, caso falte:

```bash
sudo apt install python3-tk
```

Treinar sem abrir a janela:

```bash
python3 arena_br.py --treinar 50 --ias 12
```

Modo foco, que calibra o uso de CPU e RAM:

```bash
python3 arena_br.py --foco --ias 12 --cpu 60 --ram 40
```

Em computadores modestos, comece com 4 a 8 IAs e velocidade baixa na interface.

## Dados e aprendizado

Os dados são salvos em `~/.arena_br/`:
- `brains/`: um cérebro Q-learning independente por agente.
- `carreira.json`: traços de personalidade, memórias e estatísticas acumuladas.
- `historico_partidas.json`: histórico de partidas.
- `ultimo_replay.json`: replay visual da última partida.
- `placar.json`: placar geral legado.

O aprendizado é tabular e independente por agente; não é uma rede neural. A melhoria de estratégia acontece gradualmente com muitas partidas. Faça backup da pasta `~/.arena_br/` antes de reinstalações ou mudanças grandes.

## Observação

Este é um simulador experimental inspirado no gênero Battle Royale, não uma reprodução de Free Fire. O projeto usa apenas a biblioteca padrão do Python; Tkinter é necessário somente para a interface gráfica.
