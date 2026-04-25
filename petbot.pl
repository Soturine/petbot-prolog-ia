
%=========================================================
% PetBot - arquivo principal
% Reune o fluxo do chatbot: coleta de respostas, avaliacao
% dos pets e exibicao do ranking final.
%=========================================================

% Dependencias do projeto:
% - pet_base_dados.pl: base de conhecimento e regras
% - pet_ascii.pl: desenhos ASCII da exibicao
:- include('pet_base_dados.pl').
:- include('pet_ascii.pl').

% resposta/2 e dinamico porque as respostas sao gravadas
% em tempo de execucao durante o questionario.
:- dynamic resposta/2.

% ---------------------------------------------------------
% Ponto de entrada do programa
% main inicia o chatbot e trata um encerramento de entrada
% sem interromper o programa com erro.
% ---------------------------------------------------------
main :-
    catch(petbot, petbot_encerrado, true).

% ---------------------------------------------------------
% Fluxo principal do chatbot
% Limpa respostas antigas, apresenta o sistema, coleta
% o perfil do usuario e mostra a recomendacao final.
% ---------------------------------------------------------
petbot :-
    limpar_respostas,
    cabecalho,
    pedir_nome(Nome),
    questionario,
    nl,
    write('Analisando o seu perfil...'), nl,
    exibir_resultado(Nome),
    nl.

% Garante que uma nova execucao comece sem respostas antigas.
limpar_respostas :-
    retractall(resposta(_,_)).

% Cabecalho inicial com instrucoes de uso.
cabecalho :-
    nl,
    write('==============================================='), nl,
    write('                   PETBOT                      '), nl,
    write('      Escolha de animal para ter em casa      '), nl,
    write('==============================================='), nl,
    write('Responda sempre com o NUMERO da opcao.'), nl,
    write('Voce pode digitar 1, 2, 3... com ou sem ponto final.'), nl,
    write('No fim eu vou sugerir os pets mais compativeis.'), nl, nl.

% Le e valida o nome antes de seguir para o questionario.
pedir_nome(Nome) :-
    repeat,
    ( ler_nome_seguro(EntradaNome),
      EntradaNome \= "" ->
        nome_para_exibicao(EntradaNome, Nome),
        nl,
        write('Ola, '), write(Nome), write('! Vamos descobrir um pet compativel com voce.'), nl,
        !
    ; write('Digite um nome para continuar.'), nl,
      fail ).

% ---------------------------------------------------------
% Questionario
% Percorre todas as perguntas definidas em pergunta/4.
% O fail faz o Prolog voltar e buscar a proxima pergunta
% ate esgotar a base de conhecimento.
% ---------------------------------------------------------
questionario :-
    pergunta(Ordem, Chave, Texto, Tipo),
    perguntar_item(Ordem, Chave, Texto, Tipo),
    fail.
questionario.

% ---------------------------------------------------------
% Coleta de uma resposta
% Mostra a pergunta, exibe as opcoes validas e grava a
% escolha em resposta/2 para uso na avaliacao.
% ---------------------------------------------------------
perguntar_item(Ordem, Chave, Texto, Tipo) :-
    nl,
    write('['), write(Ordem), write('] '), write(Texto), nl,
    mostrar_opcoes(Tipo),
    ler_opcao(Tipo, Valor),
    assertz(resposta(Chave, Valor)).

mostrar_opcoes(Tipo) :-
    opcao(Tipo, Numero, _, Texto),
    write('  '), write(Numero), write(' - '), write(Texto), nl,
    fail.
mostrar_opcoes(_).

% ---------------------------------------------------------
% Leitura validada de opcao
% Repete a leitura ate receber um numero que exista em opcao/4.
% ---------------------------------------------------------
ler_opcao(Tipo, Valor) :-
    repeat,
    ler_texto_seguro('> ', Entrada),
    ( texto_para_numero(Entrada, Numero),
      opcao(Tipo, Numero, Valor, _) ->
        !
    ; write('Opcao invalida. Digite um numero listado.'), nl,
      fail ).

% ---------------------------------------------------------
% Utilitarios de entrada
% Centralizam a leitura segura no terminal e no SWISH,
% alem da normalizacao do texto digitado.
% ---------------------------------------------------------

ler_nome_seguro(Texto) :-
    ( ambiente_pengine ->
        pengine_input('Para comecar, digite seu nome (no SWISH, se usar maiusculas, digite entre aspas, ex.: "Rafael"): ', EntradaBruta),
        ( tratar_nome_lido(EntradaBruta, Texto) ->
            true
        ; write('No SWISH, digite o nome em minusculas ou entre aspas, por exemplo: "Rafael".'), nl,
          fail )
    ; write('Para comecar, digite seu nome: '),
      ler_texto_terminal(Texto)
    ).

ler_texto_seguro(Prompt, Texto) :-
    ( ambiente_pengine ->
        ler_texto_pengine(Prompt, Texto)
    ; write(Prompt),
      ler_texto_terminal(Texto)
    ).

ambiente_pengine :-
    catch((current_predicate(pengine_self/1), pengine_self(_)), _, fail).

ler_texto_pengine(Prompt, Texto) :-
    pengine_input(Prompt, EntradaBruta),
    entrada_para_string(EntradaBruta, LinhaBruta),
    tratar_linha_lida(LinhaBruta, Texto).

ler_texto_terminal(Texto) :-
    read_line_to_string(user_input, LinhaBruta),
    tratar_linha_lida(LinhaBruta, Texto).

tratar_linha_lida(end_of_file, _) :-
    nl,
    write('Entrada encerrada pelo usuario.'), nl,
    throw(petbot_encerrado).

tratar_linha_lida(LinhaBruta, Texto) :-
    normalizar_texto(LinhaBruta, Texto).

tratar_nome_lido(EntradaBruta, Texto) :-
    ( var(EntradaBruta) ->
        nome_variavel_digitada(EntradaBruta, TextoBruto)
    ; entrada_para_string(EntradaBruta, TextoBruto)
    ),
    normalizar_texto(TextoBruto, Texto),
    Texto \= "".

nome_variavel_digitada(Entrada, Texto) :-
    var(Entrada),
    nb_current('$variable_names', Bindings),
    member(Nome=Entrada, Bindings),
    atom_chars(Nome, [Primeiro|_]),
    Primeiro \= '_',
    atom_string(Nome, Texto).

entrada_para_string(Entrada, Texto) :-
    ( var(Entrada),
      nome_variavel_digitada(Entrada, NomeTexto) ->
        Texto = NomeTexto
    ; string(Entrada) ->
        Texto = Entrada
    ; atom(Entrada) ->
        atom_string(Entrada, Texto)
    ; number(Entrada) ->
        number_string(Entrada, Texto)
    ; with_output_to(string(Texto), write(Entrada))
    ).

normalizar_texto("", "") :- !.
normalizar_texto(TextoBruto, TextoNormalizado) :-
    normalize_space(string(TextoNormalizado), TextoBruto).

% Aceita entradas como "2" ou "2." ao validar a opcao escolhida.
texto_para_numero(Texto, Numero) :-
    remover_ponto_final_opcional(Texto, TextoSemPonto),
    TextoSemPonto \= "",
    catch(number_string(NumeroLido, TextoSemPonto), _, fail),
    integer(NumeroLido),
    Numero = NumeroLido.

remover_ponto_final_opcional(Texto, TextoTratado) :-
    ( sub_string(Texto, _, 1, 0, ".") ->
        sub_string(Texto, 0, _, 1, TextoSemPontoBruto),
        normalizar_texto(TextoSemPontoBruto, TextoTratado)
    ; TextoTratado = Texto ).

nome_para_exibicao(EntradaNome, NomeExibicao) :-
    split_string(EntradaNome, " ", "", Partes),
    maplist(capitalizar_palavra, Partes, PartesCapitalizadas),
    atomics_to_string(PartesCapitalizadas, " ", NomeExibicao).

capitalizar_palavra(Palavra, PalavraCapitalizada) :-
    string_lower(Palavra, PalavraMinuscula),
    string_chars(PalavraMinuscula, [PrimeiraLetra|Resto]),
    string_upper(PrimeiraLetra, PrimeiraMaiuscula),
    string_chars(RestoString, Resto),
    string_concat(PrimeiraMaiuscula, RestoString, PalavraCapitalizada).

% ---------------------------------------------------------
% Apresentacao final para o usuario
% Usa o ranking ordenado para exibir o melhor pet, as
% justificativas encontradas e outras boas sugestoes.
% ---------------------------------------------------------
exibir_resultado(Nome) :-
    ranking_atual(Ranking),
    Ranking = [resultado(MelhorId, MelhorNome, _, MelhorScore, Positivos, Alertas, Vetos, Resumo)|_],
    nl,
    write('==============================================='), nl,
    write('              RESULTADO DO PETBOT              '), nl,
    write('==============================================='), nl,
    write('Tutor analisado: '), write(Nome), nl, nl,
    write('Melhor combinacao encontrada: '), write(MelhorNome), nl,
    write('Pontuacao: '), write(MelhorScore), nl,
    mostrar_ascii_pet(MelhorId), nl,
    write('Resumo: '), write(Resumo), nl, nl,
    write('Pontos que combinaram com voce:'), nl,
    mostrar_lista_formatada(Positivos),
    ( Vetos \= [] ->
        nl, write('ATENCAO: houve pontos fortes de incompatibilidade:'), nl,
        mostrar_lista_formatada(Vetos)
    ; true ),
    ( Alertas \= [] ->
        nl, write('Pontos de atencao:'), nl,
        mostrar_lista_formatada(Alertas)
    ; true ),
    nl,
    write('Outras boas sugestoes:'), nl,
    mostrar_top5(Ranking),
    nl,
    write('Observacao: racas e perfis sao exemplos de temperamento e manejo.'), nl,
    write('A adocao ideal sempre deve considerar o individuo e a realidade da casa.'), nl.

mostrar_lista_formatada([]) :-
    write('  - Nenhum ponto especifico registrado.'), nl.
mostrar_lista_formatada([H|T]) :-
    write('  - '), write(H), nl,
    mostrar_lista_formatada_resto(T).

mostrar_lista_formatada_resto([]).
mostrar_lista_formatada_resto([H|T]) :-
    write('  - '), write(H), nl,
    mostrar_lista_formatada_resto(T).

% Exibe as melhores colocacoes alem do primeiro lugar.
mostrar_top5(Ranking) :-
    mostrar_top5(Ranking, 1).

mostrar_top5([], _) :- !.
mostrar_top5(_, 6) :- !.

mostrar_top5([resultado(_, Nome, _, Score, _, _, _, _)|T], N) :-
    write('  '), write(N), write(') '), write(Nome),
    write('  [score='), write(Score), write(']'), nl,
    N2 is N + 1,
    mostrar_top5(T, N2).

% ---------------------------------------------------------
% Geracao do ranking completo
% Aqui acontece a busca global da recomendacao.
% findall avalia todos os pets cadastrados e monta a lista
% completa de resultados; predsort ordena priorizando menos
% vetos e, em empate, maior score.
% ---------------------------------------------------------
ranking_atual(RankingOrdenado) :-
    findall(Resultado, avaliar_pet_atual(Resultado), Resultados),
    predsort(comparar_resultado, Resultados, RankingOrdenado).

% ---------------------------------------------------------
% Comparador usado na ordenacao do ranking
% Primeiro compara a quantidade de vetos disparados.
% Em caso de empate, vence o maior score.
% ---------------------------------------------------------
comparar_resultado(Ordem, resultado(_,_,_,ScoreA,_,_,VetosA,_), resultado(_,_,_,ScoreB,_,_,VetosB,_)) :-
    length(VetosA, LenA),
    length(VetosB, LenB),
    ( LenA < LenB -> Ordem = '<'
    ; LenA > LenB -> Ordem = '>'
    ; ScoreA > ScoreB -> Ordem = '<'
    ; ScoreA < ScoreB -> Ordem = '>'
    ; Ordem = '=' ).

% ---------------------------------------------------------
% Avaliacao de um pet por vez
% Busca um pet em pet/4, calcula sua compatibilidade com
% as respostas atuais e monta a estrutura resultado(...).
% ---------------------------------------------------------
avaliar_pet_atual(Resultado) :-
    pet(Id, Nome, Grupo, Resumo),
    score_pet_com_respostas(Id, resposta_atual, Score, Positivos, Alertas, Vetos),
    Resultado = resultado(Id, Nome, Grupo, Score, Positivos, Alertas, Vetos, Resumo).

% ---------------------------------------------------------
% Fonte atual das respostas do usuario
% Consulta a base dinamica resposta/2 durante a avaliacao.
% ---------------------------------------------------------
resposta_atual(Chave, Valor) :-
    resposta(Chave, Valor).

% ---------------------------------------------------------
% Calculo da pontuacao de um pet
% Este e o nucleo da compatibilidade.
% O predicado percorre separadamente as regras ideal, alerta
% e veto. Em cada findall, call(Fonte, Chave, Resp) recupera
% a resposta atual e member(Resp, Valores) verifica se ela
% ativa a regra. No fim, o score final e a soma de ideais,
% alertas e vetos.
% ---------------------------------------------------------
score_pet_com_respostas(Id, Fonte, Score, Positivos, Alertas, Vetos) :-
    findall(Peso-Msg,
            ( ideal(Id, Chave, Valores, Peso, Msg),
              call(Fonte, Chave, Resp),
              member(Resp, Valores) ),
            PositivosBrutos),

    findall(Penalidade-Msg,
            ( alerta(Id, Chave, Valores, Penalidade, Msg),
              call(Fonte, Chave, Resp),
              member(Resp, Valores) ),
            AlertasBrutos),

    findall(Penalidade-Msg,
            ( veto(Id, Chave, Valores, Penalidade, Msg),
              call(Fonte, Chave, Resp),
              member(Resp, Valores) ),
            VetosBrutos),
    pares_para_msgs(PositivosBrutos, Positivos),
    pares_para_msgs(AlertasBrutos, Alertas),
    pares_para_msgs(VetosBrutos, Vetos),
    soma_pesos(PositivosBrutos, SomaPos),
    soma_pesos(AlertasBrutos, SomaAlt),
    soma_pesos(VetosBrutos, SomaVet),
    Score is SomaPos + SomaAlt + SomaVet.

% ---------------------------------------------------------
% Conversao de pares para mensagens
% Transforma Peso-Mensagem em uma lista so com as mensagens
% usadas para explicar o resultado ao usuario.
% ---------------------------------------------------------
pares_para_msgs([], []).
pares_para_msgs([_-Msg|T], [Msg|R]) :-
    pares_para_msgs(T, R).

% ---------------------------------------------------------
% Soma recursiva dos pesos
% Converte varias regras ativadas em uma pontuacao total.
% ---------------------------------------------------------
soma_pesos([], 0).
soma_pesos([Peso-_|T], Soma) :-
    soma_pesos(T, Resto),
    Soma is Peso + Resto.

% ---------------------------------------------------------
% Utilitarios para testes automatizados
% ---------------------------------------------------------

% ---------------------------------------------------------
% Avaliacao de perfil para testes
% Recebe uma lista pronta de respostas, avalia todos os pets
% e ordena o ranking com a mesma logica do chatbot real.
% ---------------------------------------------------------
avaliar_perfil(Respostas, Ranking) :-
    findall(Resultado,
            avaliar_pet_lista(Respostas, Resultado),
            Resultados),
    predsort(comparar_resultado, Resultados, Ranking).

% ---------------------------------------------------------
% Avaliacao de um pet usando lista de respostas
% Versao usada nos testes, em que a fonte das respostas nao
% e resposta/2, mas uma lista pronta.
% ---------------------------------------------------------
avaliar_pet_lista(Respostas, Resultado) :-
    pet(Id, Nome, Grupo, Resumo),
    score_pet_com_respostas(Id, resposta_lista(Respostas), Score, Positivos, Alertas, Vetos),
    Resultado = resultado(Id, Nome, Grupo, Score, Positivos, Alertas, Vetos, Resumo).

% ---------------------------------------------------------
% Busca de resposta dentro de uma lista
% Procura a resposta no formato Chave=Valor.
% ---------------------------------------------------------
resposta_lista(Respostas, Chave, Valor) :-
    member(Chave=Valor, Respostas).

% ---------------------------------------------------------
% Resumo rapido de um perfil de teste
% Mostra apenas o primeiro colocado, seu score e seus vetos.
% ---------------------------------------------------------
resumo_perfil(Respostas) :-
    avaliar_perfil(Respostas, [resultado(_, Nome, _, Score, _, _, Vetos, Resumo)|_]),
    write('Melhor pet: '), write(Nome), nl,
    write('Score: '), write(Score), nl,
    write('Resumo: '), write(Resumo), nl,
    length(Vetos, QtdVetos),
    write('Vetos disparados: '), write(QtdVetos), nl, nl.
