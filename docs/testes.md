# Testes do PetBot

Os testes estão definidos em `pet_testes.pl` e usam cenários fixos para validar o comportamento do ranking sem preencher o questionário manualmente.

## Como Executar

Pelo script do Windows:

```powershell
.\scripts\start_testes.bat
```

Direto pelo SWI-Prolog:

```powershell
swipl -q -s pet_testes.pl -g rodar_testes -t halt
```

## Como os Testes Funcionam

Cada teste é um fato `teste/2`:

```prolog
teste(apartamento_silencioso,
    [ moradia=apartamento,
      espaco=pequeno,
      tempo=baixo,
      ...
    ]).
```

Em vez de perguntar ao usuário, o sistema chama `avaliar_perfil/2`, definido em `petbot.pl`, passando essa lista de respostas. A avaliação usa a mesma lógica do chatbot real:

1. avalia todos os pets cadastrados;
2. calcula positivos, alertas, vetos e score;
3. ordena o ranking por vetos e score;
4. exibe o primeiro colocado de cada cenário.

## Cenários Cadastrados

| Cenário | Objetivo |
| --- | --- |
| `apartamento_silencioso` | Perfil com pouco espaço, pouco tempo, alergia forte e preferência por silêncio. |
| `familia_quintal_ativa` | Família com quintal, bastante tempo, alta energia e interesse por treino. |
| `quintal_com_aves` | Perfil com casa e área externa, tolerância a barulho e aceitação de grupo. |
| `apartamento_afeto_moderado` | Apartamento com tempo médio, sem alergia e preferência por interação equilibrada. |

## Resultados Atuais

Execução validada com SWI-Prolog 10.1.5:

| Cenário | Melhor pet | Grupo | Score | Vetos |
| --- | --- | --- | ---: | ---: |
| `apartamento_silencioso` | Peixe betta | peixe | 16 | 0 |
| `familia_quintal_ativa` | Cachorro de alta energia | cachorro | 28 | 0 |
| `quintal_com_aves` | Cachorro de família e porte maior | cachorro | 21 | 0 |
| `apartamento_afeto_moderado` | Gato adulto tranquilo | gato | 17 | 0 |

O arquivo `docs/teste_petbot_resultados.txt` contém uma saída de referência gerada a partir desses cenários.

## O Que os Testes Validam

- A base de regras pode ser avaliada sem entrada manual.
- O ranking final usa a mesma lógica do chatbot.
- Os cenários retornam recomendações plausíveis para perfis diferentes.
- Alertas e vetos são listados quando as regras correspondentes são ativadas.
- A separação entre questionário interativo e avaliação lógica está funcionando.
