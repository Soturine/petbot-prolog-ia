# Adaptive engineering and evaluation review — petbot-prolog-ia

2026-12-15 | Documentary review / PROPOSED / tests NOT_RUN. Scope: repository entrypoint and open PR metadata; not a full source, runtime or security audit. No change to existing release/requirements.

## Observed baseline
README: academic SWI-Prolog expert system; questionnaire, hard vetoes, scoring, alerts and ranking.

## Method selection and rationale
Keep logic-oriented design and declarative specification; use decision-table, equivalence partition, property and metamorphic tests on predicates. Use example-based/ATDD for explainable recommendations and user comprehension; no need for a general agent runtime or mandatory heavyweight SDLC.

## Candidate qualification scenarios
Vary question ordering and equivalent input, compare eligible sets; hard incompatibility must override high score, ties should follow the specified policy, unknown answers must not masquerade as eligibility. Review rules against the academic objective rather than fitting arbitrary preferred species.

## Boundaries and next evidence
Preserve completed academic demonstration and source attribution; verify actual SWI-Prolog runner, retain multiple valid ranking outcomes if policy allows; do not claim professional animal-care advice or empirical suitability.

## Adaptive lifecycle decision
Before material discovery, development, audit, correction or promotion inspect actual code, requirements, tests, prior decisions and risk. Compare current approach, alternative approaches (including novel ones), hybrid and simplification/no change. Research up-to-date primary sources when it can change a material decision; record date/version, evidence, fit, cost and limitations; if unavailable or unauthorized say so. No fixed methodology registry, mandatory TDD or indiscriminate removal of deterministic checks. Audit whether tests protect a capability or essential contract; accept alternate valid solutions; preserve approved criteria/frozen regressions, test negative and benign controls, distinguish real execution from mock, and qualify the grader. Reassess when evidence changes. Use the smallest sufficient process; no new dependencies, universal gate or metric-count target. All proposed examples NOT_RUN.

## Research leads (recheck at adoption)
- https://agilealliance.org/glossary/atdd/
- https://standards.ieee.org/ieee/29119-4/7500/

## Proportional legacy qualification (NOT_RUN)

Map the existing Prolog predicates and knowledge base to the original academic objective. A fictional adoption query with two compatible pets may return either valid ordering unless the rules prescribe priority; an explicit veto must never be outweighed by incidental score. Compare equivalent query order, missing answer, tie and contradictory evidence against independently derived expected facts. Inspect actual SWI-Prolog results when authorized. Keep explanation and inference distinct; record rule revision/query/result and limitations. No new inference engine, broad redesign or adoption recommendation for real animals is implied.

### Auditoria do oráculo de recomendação (2026-12-15)

Baseline `67869a774530ac254840cb04e4c894acf21269c4`, 22 blobs. [pet_testes.pl, linhas 102–134](https://github.com/Soturine/petbot-prolog-ia/blob/67869a774530ac254840cb04e4c894acf21269c4/pet_testes.pl#L102-L134) percorre cenários, avalia perfil, imprime melhor pet, score, positivos, alertas e vetos, usa fail para backtracking e cláusula final de sucesso. Isso é demonstração útil, mas impressão de resultado não constitui oráculo independente, e uma falha de cenário pode simplesmente pular para outro. Não declarar que a suíte automatizada valida recomendações sem conferir execução.

Proposta: manter demos legíveis e acrescentar, quando houver evolução, testes Prolog com resultados esperados derivados das regras, diferenciando vetor de restrições/vetos de preferências. Um perfil com veto deve respeitar regra de exclusão conforme contrato efetivo; empates e alternativas igualmente aceitáveis não devem falhar por ordem incidental. Comparar resposta com e sem preferência não determinante; verificar casos sem opção e dados incompletos; checar se todo cenário foi avaliado e resultado discriminante. Não impor um pet vencedor universal ou inferir adequação real de pets sem revisão especializada. Usar plunit para contratos, exploração e avaliação humana para explicação. Referência inicial [SWI-Prolog plunit](https://www.swi-prolog.org/pldoc/package/plunit.html), revalidar conforme versão. Nenhum teste executado; NOT_RUN.
