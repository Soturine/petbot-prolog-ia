# Arquitetura do PetBot

O PetBot foi organizado para separar a base de conhecimento, o fluxo de interação, a camada visual e os testes. Essa separação deixa o projeto mais fácil de entender, alterar e apresentar como sistema especialista simples em Prolog.

## Visão Geral

```text
Usuário
  |
  v
petbot.pl
  |-- lê perguntas em pet_base_dados.pl
  |-- armazena resposta/2 dinamicamente
  |-- avalia pets com regras da base
  |-- exibe arte de pet_ascii.pl
  v
Ranking final
```

## Arquivos Principais

| Arquivo | Responsabilidade |
| --- | --- |
| `petbot.pl` | Controla o fluxo do chatbot, leitura de respostas, cálculo de ranking e exibição final. |
| `pet_base_dados.pl` | Define perguntas, opções, pets, regras ideais, alertas, vetos e observações extras. |
| `pet_ascii.pl` | Associa IDs de pets a desenhos ASCII usados na apresentação do resultado. |
| `pet_testes.pl` | Define cenários fixos e executa avaliações sem preencher o questionário manualmente. |
| `petbot_swish_unico.pl` | Versão consolidada para uso no SWISH. |
| `scripts/` | Helpers para Windows, VS Code, testes e geração da versão SWISH. |
| `presentation/` | Slides usados na apresentação acadêmica do projeto. |

## Base de Conhecimento

A base está concentrada em `pet_base_dados.pl` e usa predicados declarativos:

- `pergunta/4`: ordem, chave, texto e tipo da pergunta.
- `opcao/4`: tipo da pergunta, número digitável, valor lógico e texto exibido.
- `pet/4`: ID interno, nome, grupo visual e resumo do pet.
- `ideal/5`: condição que soma pontos quando uma resposta combina com o pet.
- `alerta/5`: condição que reduz o score e gera uma observação de cuidado.
- `veto/5`: condição de incompatibilidade forte.
- `observacao_extra/2`: observações complementares de manejo cadastradas na base.

## Fluxo Principal

O predicado `main/0` chama `petbot/0`, que executa:

1. `limpar_respostas/0`.
2. `cabecalho/0`.
3. `pedir_nome/1`.
4. `questionario/0`.
5. `exibir_resultado/1`.

As respostas são armazenadas em tempo de execução com `assertz(resposta(Chave, Valor))`. Antes de uma nova execução, `retractall(resposta(_, _))` remove respostas antigas.

## Avaliação e Ranking

O ranking é gerado por `ranking_atual/1`:

```prolog
ranking_atual(RankingOrdenado) :-
    findall(Resultado, avaliar_pet_atual(Resultado), Resultados),
    predsort(comparar_resultado, Resultados, RankingOrdenado).
```

Cada pet cadastrado em `pet/4` é avaliado por `score_pet_com_respostas/6`, que:

1. Busca regras ideais ativadas.
2. Busca alertas ativados.
3. Busca vetos ativados.
4. Converte pares `Peso-Mensagem` em listas de mensagens.
5. Soma os pesos para calcular o score.

O comparador `comparar_resultado/3` ordena primeiro pela quantidade de vetos e, em empate, pelo maior score.

## Camada Visual

`pet_ascii.pl` mantém a apresentação visual separada da lógica. O predicado `mostrar_ascii_pet/1` tenta encontrar uma arte específica para o ID do pet e, se não encontrar, usa uma arte padrão.

## Scripts e Execução

Os scripts em `scripts/` procuram o SWI-Prolog em caminhos comuns do Windows e evitam depender exclusivamente do PATH. As tasks do VS Code chamam esses scripts para simplificar a execução durante desenvolvimento ou apresentação.
