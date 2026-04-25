%=========================================================
% PetBot - desenhos ASCII por pet
% Camada visual do projeto: associa pets a desenhos ASCII
% usados apenas na apresentacao do resultado.
%=========================================================

% Exibe o desenho ASCII especifico do pet, quando existir.
% Se nao houver um desenho cadastrado para o Id, usa um padrao.
mostrar_ascii_pet(Id) :-
    ascii_pet(Id, Linhas),
    nl,
    mostrar_linhas_ascii(Linhas), !.
mostrar_ascii_pet(_) :-
    ascii_grupo_padrao(Linhas),
    nl,
    mostrar_linhas_ascii(Linhas).

mostrar_linhas_ascii([]).
mostrar_linhas_ascii([H|T]) :-
    write(H), nl,
    mostrar_linhas_ascii(T).

% ascii_pet/2 associa cada Id de pet ao seu desenho ASCII.
ascii_pet(gato_adulto, [
    ' /\\_/\\\\',
    '( =^.^= )',
    ' (")_(")'
]).

ascii_pet(gato_afetuoso, [
    ' /\\_/\\\\',
    '( ^.^ )',
    ' /  > <\\\\',
    '(")_(")  <3'
]).

ascii_pet(cao_pequeno_calmo, [
    ' /^ ^\\\\',
    '/ 0 0 \\\\',
    'V\\ Y /V',
    ' / - \\\\',
    ' |    \\\\',
    ' || (__V'
]).

ascii_pet(poodle_pequeno, [
    '   .-~~~-.',
    '  /  o o  \\\\',
    ' (    V    )',
    ' /\\\\  -  /\\\\',
    '/_/ \\\\_/ \\_\\\\'
]).

ascii_pet(golden_familia, [
    '  / \\__',
    ' (    @\\___',
    ' /         O',
    '/   (_____/',
    '/_____/   U'
]).

ascii_pet(cao_alta_energia, [
    '  / \\__',
    ' (    ^\\___',
    ' /  . .   O',
    '/   (___)/',
    '   /   /',
    '  /___/'
]).

ascii_pet(coelho, [
    '  /)_/)',
    ' ( . .)',
    ' /  ^  \\\\',
    '(")_(")'
]).

ascii_pet(hamster, [
    '  .-"""-.',
    ' / .===. \\\\',
    ' \\/ 0 0 \\/',
    ' (   ^   )',
    ' /\\\\_-_//\\\\'
]).

ascii_pet(porquinho_da_india, [
    '  .-"""-.',
    ' /  o o  \\\\',
    '|    ^    |',
    '|  \\___/  |',
    ' \\\\_____//'
]).

ascii_pet(chinchila, [
    '  /\\   /\\\\',
    ' (( o o ))',
    '  /  ^  \\\\',
    ' (  ---  )',
    '  VV   VV'
]).

ascii_pet(calopsita, [
    '   ,~.',
    '  (o o)',
    ' /  V  \\\\',
    '/(  _  )\\\\',
    '  ^^ ^^'
]).

ascii_pet(canario, [
    '   .-.',
    '  (o )>',
    '  /|\\\\',
    ' _/ \\\\_'
]).

ascii_pet(periquito_australiano, [
    '   .-.',
    '  (o v)>',
    '  /|===\\\\',
    ' _/   \\\\_'
]).

ascii_pet(betta, [
    '      /`-.',
    '  ,-"`   `"-._',
    ' <  _     _   `-.',
    '  \\/ \\.-./ `-._  )',
    '   `-._   _.-"` /',
    '        `"     `'
]).

ascii_pet(aquario, [
    '  .---------------.',
    ' /  ><(((8>   <>< \\\\',
    '|   o     o       |',
    '|  ~~~~~~~~~~~~~  |',
    ' \\\\_______________//'
]).

ascii_pet(galinha_ornamental, [
    '   ,~.',
    '  (o>)',
    ' /)__)',
    '  " "'
]).

ascii_pet(pato_domestico, [
    '   __',
    ' <(o )___',
    '  ( ._> /',
    '   `----`'
]).

ascii_pet(mini_porco, [
    '  (\\____/)',
    '  / o  o \\\\',
    ' (   (oo)  )',
    '  \\  __  /',
    '  /|/  \\|\\\\'
]).

% Desenho padrao usado quando nao existe arte especifica.
ascii_grupo_padrao([
    ' /\\\\_/\\\\',
    '( o.o )',
    ' > ^ <'
]).
