<div align="center">

# PetBot

**Chatbot em SWI-Prolog para recomendação de pets usando regras, score, alertas e vetos.**

![SWI-Prolog](https://img.shields.io/badge/SWI--Prolog-10.x-bb1e10?style=for-the-badge)
![Projeto Acadêmico](https://img.shields.io/badge/Projeto-Acad%C3%AAmico-1f6feb?style=for-the-badge)
![Inteligência Artificial](https://img.shields.io/badge/IA-Sistema%20Especialista-2ea44f?style=for-the-badge)
![Licença MIT](https://img.shields.io/badge/Licen%C3%A7a-MIT-24292f?style=for-the-badge)

```text
   ____      _   ____        _
  |  _ \ ___| |_| __ )  ___ | |_
  | |_) / _ \ __|  _ \ / _ \| __|
  |  __/  __/ |_| |_) | (_) | |_
  |_|   \___|\__|____/ \___/ \__|
```

</div>

## Resumo

O **PetBot** é um chatbot executado no terminal que recomenda o pet mais compatível com o perfil do usuário. O sistema faz um questionário, registra as respostas, avalia todos os pets cadastrados em uma base de conhecimento Prolog e monta um ranking de compatibilidade.

O projeto foi desenvolvido para a disciplina de **Inteligência Artificial** da **UNIVAP**, com foco em representação do conhecimento, sistemas baseados em regras, lógica de decisão e programação em Prolog.

> **English summary:** PetBot is a SWI-Prolog terminal chatbot that recommends pets based on a user's profile. It uses a knowledge base, rule-based scoring, alerts, hard incompatibility vetoes, and a final compatibility ranking.

## Contexto Acadêmico

| Item | Informação |
| --- | --- |
| Projeto | PetBot |
| Tipo | Chatbot / sistema especialista simples |
| Disciplina | Inteligência Artificial |
| Faculdade | UNIVAP |
| Professor | Valdir Gil Pillat |
| Linguagem | SWI-Prolog |
| Interface | Terminal |

## Objetivo

Recomendar um pet compatível com a realidade do usuário a partir de perguntas sobre moradia, espaço, tempo disponível, alergias, crianças, preferência por interação, tolerância a barulho, custo, experiência, viagens e estrutura técnica.

O foco não é "adivinhar" um animal perfeito, mas demonstrar como uma base de conhecimento pode representar critérios de decisão e produzir uma recomendação explicável.

## Destaques do Projeto

- Sistema especialista simples em Prolog.
- Recomendação baseada em regras de compatibilidade.
- Questionário com **21 perguntas** e opções normalizadas.
- Base com **18 perfis de pets**.
- Score com pesos positivos e negativos.
- Regras do tipo `ideal/5`, `alerta/5` e `veto/5`.
- Ranking final priorizando menos vetos e depois maior pontuação.
- Explicação do resultado com pontos positivos, alertas e vetos.
- Interface de terminal com ASCII art para apresentar o pet recomendado.
- Cenários de teste automatizados para validar o ranking.
- Versão única compatível com SWISH.
- Slides da apresentação acadêmica incluídos no repositório.

## Demonstração

Durante a execução, o usuário informa seu nome e responde às perguntas digitando o número da opção:

```text
===============================================
                   PETBOT
      Escolha de animal para ter em casa
===============================================
Responda sempre com o NUMERO da opcao.

Para comecar, digite seu nome: Rafael
Ola, Rafael! Vamos descobrir um pet compativel com voce.

[1] Qual e o seu tipo de moradia?
  1 - Apartamento
  2 - Casa sem quintal
  3 - Casa com quintal
  4 - Sitio/chacara/fazenda
> 1
```

Ao final, o sistema mostra a melhor recomendação, a pontuação, uma arte ASCII, as justificativas e outras sugestões do ranking.

## Estrutura do Projeto

```text
PetBot/
├── petbot.pl                     # Fluxo principal do chatbot
├── pet_base_dados.pl             # Perguntas, opções, pets e regras
├── pet_ascii.pl                  # ASCII art dos pets
├── pet_testes.pl                 # Cenários automatizados de teste
├── petbot_swish_unico.pl         # Versão única para SWISH
├── docs/
│   ├── arquitetura.md            # Arquitetura e responsabilidades dos arquivos
│   ├── funcionamento.md          # Explicação da lógica de avaliação
│   ├── testes.md                 # Como os testes funcionam
│   ├── guia-pratico-original.txt # Guia prático de uso no Windows/VS Code
│   └── teste_petbot_resultados.txt
├── presentation/
│   ├── PetBot_Apresentacao.pptx  # Slides editáveis da apresentação
│   └── PetBot_Apresentacao.pdf   # Versão em PDF dos slides
├── scripts/
│   ├── run_swipl.ps1
│   ├── start_petbot.bat
│   ├── start_testes.bat
│   ├── gerar_petbot_swish.ps1
│   └── configurar_swipl_path_usuario.ps1
├── .vscode/
│   └── tasks.json                # Tasks para VS Code
├── LICENSE
└── README.md
```

## Tecnologias Utilizadas

- **SWI-Prolog**: implementação do chatbot, base de conhecimento e motor de regras.
- **Prolog dinâmico**: uso de `resposta/2` para armazenar respostas durante a execução.
- **PowerShell e BAT**: scripts auxiliares para facilitar execução no Windows.
- **VS Code Tasks**: atalhos para rodar o chatbot, os testes e o REPL.
- **SWISH**: versão consolidada em um único arquivo para execução online.

## Como a Lógica Funciona

O PetBot separa conhecimento e execução:

- `pergunta/4` define a ordem, a chave interna, o texto e o tipo de resposta.
- `opcao/4` converte o número digitado em um valor lógico usado pelas regras.
- `pet/4` cadastra cada pet com identificador, nome, grupo e resumo.
- `ideal/5` adiciona pontos quando uma resposta favorece o pet.
- `alerta/5` aplica penalidades moderadas e gera avisos.
- `veto/5` aplica penalidades fortes e marca incompatibilidades relevantes.

Durante o questionário, cada resposta é armazenada como `resposta(Chave, Valor)`. Depois disso, o sistema avalia todos os pets cadastrados com `findall/3`, calcula seus scores e ordena o ranking com `predsort/3`.

## Score e Ranking

O score final de cada pet é calculado pela soma das regras ativadas:

```text
score = soma(ideais) + soma(alertas) + soma(vetos)
```

As regras ideais somam pontos positivos. Os alertas reduzem a pontuação quando existe algum cuidado importante. Os vetos reduzem bastante a pontuação e também influenciam diretamente a ordenação.

O ranking final usa dois critérios, nesta ordem:

1. Menor quantidade de vetos disparados.
2. Maior score total em caso de empate.

Isso evita que um pet com pontuação alta, mas com incompatibilidades fortes, seja recomendado antes de opções mais seguras.

## Fluxo de Execução

1. Limpa respostas de execuções anteriores.
2. Mostra o cabeçalho do PetBot.
3. Solicita o nome do usuário.
4. Percorre as 21 perguntas cadastradas.
5. Valida cada entrada numérica.
6. Armazena as respostas em `resposta/2`.
7. Avalia todos os pets da base.
8. Calcula positivos, alertas, vetos e score.
9. Ordena o ranking.
10. Exibe a melhor recomendação e outras sugestões.

## Como Rodar no SWI-Prolog

Com o `swipl` disponível no PATH:

```powershell
swipl -s petbot.pl
```

Dentro do Prolog:

```prolog
main.
```

Também é possível executar em uma linha:

```powershell
swipl -q -s petbot.pl -g main -t halt
```

## Como Rodar no Windows / VS Code

Pelo terminal do Windows:

```powershell
.\scripts\start_petbot.bat
```

Ou pelo PowerShell:

```powershell
powershell -ExecutionPolicy Bypass -File .\scripts\run_swipl.ps1 petbot
```

No VS Code:

1. Abra a pasta do projeto.
2. Pressione `Ctrl+Shift+P`.
3. Execute `Tasks: Run Task`.
4. Escolha `PetBot: Rodar chatbot`, `PetBot: Rodar testes` ou `PetBot: Abrir SWI-Prolog com projeto`.

Os scripts tentam localizar o SWI-Prolog nesta ordem:

1. Variável de ambiente `SWIPL_EXE`.
2. Comando `swipl` no PATH.
3. `C:\Program Files\swipl\bin\swipl.exe`.
4. `C:\Program Files (x86)\swipl\bin\swipl.exe`.

## Como Rodar os Testes

Pelo script:

```powershell
.\scripts\start_testes.bat
```

Direto pelo SWI-Prolog:

```powershell
swipl -q -s pet_testes.pl -g rodar_testes -t halt
```

Os testes usam perfis prontos em `pet_testes.pl` e exibem o melhor pet, grupo, score, resumo, positivos, alertas e vetos.

Resultados observados nesta versão:

| Cenário | Melhor pet | Score |
| --- | --- | ---: |
| `apartamento_silencioso` | Peixe betta | 16 |
| `familia_quintal_ativa` | Cachorro de alta energia | 28 |
| `quintal_com_aves` | Cachorro de família e porte maior | 21 |
| `apartamento_afeto_moderado` | Gato adulto tranquilo | 17 |

## SWISH

O arquivo `petbot_swish_unico.pl` contém uma versão consolidada do projeto para uso no [SWISH](https://swish.swi-prolog.org/).

Consultas sugeridas:

```prolog
main.
rodar_testes.
```

Para regenerar a versão única:

```powershell
powershell -ExecutionPolicy Bypass -File .\scripts\gerar_petbot_swish.ps1
```

## Exemplo de Saída Esperada

Trecho de um cenário de teste:

```text
Teste: apartamento_afeto_moderado
Melhor pet: Gato adulto tranquilo (SRD / adulto calmo)
Grupo ASCII: gato
Score: 17
Resumo: Boa pedida para quem quer companhia, pouco barulho e mais independencia.
Vetos:
  - nenhum
```

## Slides do Projeto

O repositório também inclui os slides usados na apresentação acadêmica:

- [PetBot_Apresentacao.pptx](presentation/PetBot_Apresentacao.pptx): arquivo editável.
- [PetBot_Apresentacao.pdf](presentation/PetBot_Apresentacao.pdf): versão para visualização rápida.

Os slides cobrem a visão geral do projeto, arquitetura, questionário, base de conhecimento, lógica de score, ranking, testes e conclusão.

## Documentação Técnica

- [Arquitetura](docs/arquitetura.md)
- [Funcionamento](docs/funcionamento.md)
- [Testes](docs/testes.md)
- [Guia prático de uso](docs/guia-pratico-original.txt)

## Principais Aprendizados

- Modelagem de uma base de conhecimento em Prolog.
- Separação entre fatos, regras e fluxo de execução.
- Uso de predicados como `findall/3`, `member/2`, `call/2` e `predsort/3`.
- Representação de critérios positivos e negativos em um sistema de recomendação.
- Construção de uma recomendação explicável, com justificativas e ranking.
- Criação de cenários de teste para validar comportamento lógico.

## Possíveis Melhorias Futuras

- Exportar o ranking completo para arquivo.
- Adicionar mais cenários de teste.
- Criar uma interface web simples mantendo o motor Prolog.
- Permitir ajuste externo dos pesos das regras.
- Incluir validações específicas para regras legais, ambientais ou de posse responsável.
- Ampliar a base com novos pets e perfis de manejo.

## Autor

**Rafael Ryan Ramos de Souza**  
GitHub: [@Soturine](https://github.com/Soturine)

## Licença

Este projeto está licenciado sob a licença MIT. Consulte o arquivo [LICENSE](LICENSE).

Projeto desenvolvido para fins educacionais e acadêmicos. A recomendação gerada pelo PetBot é demonstrativa e não substitui orientação profissional sobre adoção, manejo ou bem-estar animal.
