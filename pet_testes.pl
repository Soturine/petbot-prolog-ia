%=========================================================
% PetBot - cenarios fixos de teste
% Reune perfis prontos para validar score e ranking sem
% preencher o questionario manualmente.
%=========================================================

:- consult('petbot.pl').

% Cada teste/2 define um cenario fixo no formato Chave=Valor.
teste(apartamento_silencioso,
    [ moradia=apartamento,
      espaco=pequeno,
      tempo=baixo,
      fora=muito,
      alergia=forte,
      criancas=nao,
      interacao=independente,
      toque=baixo,
      barulho=intolerante,
      sujeira=baixa,
      custo=baixo,
      vet=medio,
      exercicio=baixo,
      experiencia=iniciante,
      viagens=as_vezes,
      treino=nao,
      exotico=talvez,
      area_externa=nenhuma,
      grupo=nao,
      clima=ameno,
      tecnico=talvez ]).

teste(familia_quintal_ativa,
    [ moradia=casa_com_quintal,
      espaco=grande,
      tempo=alto,
      fora=pouco,
      alergia=nao,
      criancas=pequenas,
      interacao=carente,
      toque=alto,
      barulho=tolera,
      sujeira=alta,
      custo=alto,
      vet=alto,
      exercicio=alto,
      experiencia=intermediario,
      viagens=raras,
      treino=sim,
      exotico=nao,
      area_externa=boa,
      grupo=talvez,
      clima=ameno,
      tecnico=talvez ]).

teste(quintal_com_aves,
    [ moradia=casa_com_quintal,
      espaco=medio,
      tempo=medio,
      fora=medio,
      alergia=nao,
      criancas=maiores,
      interacao=equilibrado,
      toque=baixo,
      barulho=tolera,
      sujeira=alta,
      custo=medio,
      vet=medio,
      exercicio=medio,
      experiencia=intermediario,
      viagens=raras,
      treino=nao,
      exotico=talvez,
      area_externa=boa,
      grupo=sim,
      clima=ameno,
      tecnico=talvez ]).

teste(apartamento_afeto_moderado,
    [ moradia=apartamento,
      espaco=medio,
      tempo=medio,
      fora=medio,
      alergia=nao,
      criancas=nao,
      interacao=equilibrado,
      toque=medio,
      barulho=intolerante,
      sujeira=media,
      custo=medio,
      vet=medio,
      exercicio=medio,
      experiencia=iniciante,
      viagens=as_vezes,
      treino=nao,
      exotico=nao,
      area_externa=nenhuma,
      grupo=talvez,
      clima=ameno,
      tecnico=nao ]).

% Percorre todos os cenarios cadastrados e mostra um resumo
% do melhor pet encontrado em cada caso.
rodar_testes :-
    teste(Nome, Respostas),
    write('================================'), nl,
    write('Teste: '), write(Nome), nl,
    write('================================'), nl,
    avaliar_perfil(Respostas, [resultado(_, Melhor, Grupo, Score, Positivos, Alertas, Vetos, Resumo)|_]),
    write('Melhor pet: '), write(Melhor), nl,
    write('Grupo ASCII: '), write(Grupo), nl,
    write('Score: '), write(Score), nl,
    write('Resumo: '), write(Resumo), nl,
    write('Positivos principais:'), nl,
    listar(Positivos),
    write('Alertas:'), nl,
    listar(Alertas),
    write('Vetos:'), nl,
    listar(Vetos),
    nl,
    fail.
rodar_testes.

listar([]) :-
    write('  - nenhum'), nl.
listar([H|T]) :-
    write('  - '), write(H), nl,
    listar_resto(T).

listar_resto([]).
listar_resto([H|T]) :-
    write('  - '), write(H), nl,
    listar_resto(T).
