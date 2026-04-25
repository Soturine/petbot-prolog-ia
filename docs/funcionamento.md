# Funcionamento do Sistema

Este documento explica como o PetBot transforma respostas do usuário em uma recomendação ranqueada de pets.

## Questionário

O questionário possui 21 perguntas. Cada pergunta tem:

- uma ordem de exibição;
- uma chave interna;
- um texto para o usuário;
- um tipo usado para localizar as opções válidas.

Exemplo:

```prolog
pergunta(1, moradia, 'Qual e o seu tipo de moradia?', moradia).
opcao(moradia, 1, apartamento, 'Apartamento').
```

Quando o usuário digita `1`, o sistema registra o valor lógico `apartamento`.

## Armazenamento das Respostas

Durante a execução interativa, as respostas são salvas em fatos dinâmicos:

```prolog
resposta(moradia, apartamento).
resposta(tempo, medio).
```

Isso permite que as regras consultem o perfil atual sem alterar a base de conhecimento original.

## Regras de Compatibilidade

O projeto usa três tipos de regra.

### Regras Ideais

Representam compatibilidades positivas e somam pontos:

```prolog
ideal(gato_adulto, tempo, [baixo,medio], 3,
      'Combina com rotinas menos folgadas.').
```

Se o usuário respondeu `tempo=baixo` ou `tempo=medio`, o gato adulto recebe 3 pontos e a mensagem aparece como justificativa positiva.

### Alertas

Representam pontos de atenção e aplicam penalidade moderada:

```prolog
alerta(gato_adulto, alergia, [leve,forte], -8,
       'Alergia a pelos pode pesar bastante contra gatos.').
```

Alertas não eliminam automaticamente o pet, mas reduzem o score e explicam riscos.

### Vetos

Representam incompatibilidades fortes:

```prolog
veto(mini_porco, moradia, [apartamento,casa_sem_quintal], -25,
     'Mini porco nao e adequado para apartamento ou casa apertada.').
```

Além da penalidade alta, a quantidade de vetos é considerada antes do score na ordenação do ranking.

## Cálculo do Score

Para cada pet, o sistema percorre as regras ativadas pelas respostas do usuário:

```text
score final = soma dos ideais + soma dos alertas + soma dos vetos
```

Na versão atual da base:

- 21 perguntas;
- 18 perfis de pets;
- 131 regras ideais;
- 64 alertas;
- 4 vetos.

## Ordenação do Ranking

O ranking é ordenado por `predsort/3` usando `comparar_resultado/3`.

A comparação considera:

1. menor número de vetos;
2. maior score em caso de empate.

Esse critério torna a recomendação mais responsável, porque um pet com veto forte não passa na frente apenas por ter muitos pontos positivos em outros critérios.

## Resultado Exibido

O PetBot mostra:

- nome do usuário;
- melhor combinação encontrada;
- pontuação;
- arte ASCII do pet;
- resumo do perfil;
- pontos positivos;
- vetos, quando existirem;
- alertas, quando existirem;
- outras boas sugestões do ranking.

## Versão SWISH

`petbot_swish_unico.pl` junta a base, a arte ASCII, o fluxo principal e os testes em um único arquivo. Isso facilita a execução no SWISH, onde é mais prático colar ou carregar um único programa Prolog.
