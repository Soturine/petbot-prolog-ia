%=========================================================
% PetBot - versao unica para SWISH / SWI-Prolog
% Gerado automaticamente a partir dos arquivos do projeto.
% Cole o conteudo completo deste arquivo em:
% https://swish.swi-prolog.org/
%
% Consultas sugeridas:
%   main.
%   rodar_testes.
%=========================================================

%=========================================================
% PetBot - base de dados
% Esta e a base de conhecimento do sistema: define o
% questionario, os perfis de pets e as regras de score.
%=========================================================

% As regras de cada pet ficam agrupadas ao longo do arquivo.
:- discontiguous pet/4.
:- discontiguous ideal/5.
:- discontiguous alerta/5.
:- discontiguous veto/5.

% -----------------------------
% Perguntas do questionario
% pergunta/4 define a ordem, a chave interna e o texto
% de cada item do questionario.
% -----------------------------
pergunta(1, moradia, 'Qual e o seu tipo de moradia?', moradia).
pergunta(2, espaco, 'Quanto espaco util voce tem para o animal?', espaco).
pergunta(3, tempo, 'Quanto tempo por dia voce realmente tem para cuidar do pet?', tempo).
pergunta(4, fora, 'Por quanto tempo a casa costuma ficar vazia?', fora).
pergunta(5, alergia, 'Alguem da casa tem alergia a pelos, penas ou feno?', alergia).
pergunta(6, criancas, 'Ha criancas ou bebes convivendo com o pet?', criancas).
pergunta(7, interacao, 'Voce prefere um animal mais carente ou mais independente?', interacao).
pergunta(8, toque, 'Voce faz questao de pegar no colo, alisar e ter muito contato fisico?', toque).
pergunta(9, barulho, 'Barulho e vocalizacao incomodam voce ou o ambiente?', barulho).
pergunta(10, sujeira, 'Como voce lida com pelos, areia, feno, gaiola, aquario e limpeza?', sujeira).
pergunta(11, custo, 'Qual seu orcamento medio para manutencao do pet?', custo).
pergunta(12, vet, 'Voce conseguiria bancar consultas, exames ou veterinario especializado se precisasse?', vet).
pergunta(13, exercicio, 'Quanta energia voce tem para passeios, brincadeiras e enriquecimento?', exercicio).
pergunta(14, experiencia, 'Qual e o seu nivel de experiencia com pets?', experiencia).
pergunta(15, viagens, 'Voce viaja com frequencia?', viagens).
pergunta(16, treino, 'Voce curte a ideia de treinar e ensinar rotina/comandos?', treino).
pergunta(17, exotico, 'Voce toparia um pet menos convencional?', exotico).
pergunta(18, area_externa, 'Sua casa tem area externa realmente util para o pet?', area_externa).
pergunta(19, grupo, 'Voce toparia manter um par ou pequeno grupo quando a especie vai melhor acompanhada?', grupo).
pergunta(20, clima, 'O ambiente da sua casa para pets mais sensiveis e mais para quente ou controlado/fresco?', clima).
pergunta(21, tecnico, 'Voce topa montar e manter estrutura mais tecnica, como viveiro melhor equipado, aquario ou controle de temperatura?', tecnico).

% -----------------------------
% Opcoes
% opcao/4 converte o numero digitado em um valor logico
% usado nas regras de compatibilidade.
% -----------------------------
opcao(moradia, 1, apartamento, 'Apartamento').
opcao(moradia, 2, casa_sem_quintal, 'Casa sem quintal').
opcao(moradia, 3, casa_com_quintal, 'Casa com quintal').
opcao(moradia, 4, sitio, 'Sitio/chacara/fazenda').

opcao(espaco, 1, pequeno, 'Pouco espaco').
opcao(espaco, 2, medio, 'Espaco medio').
opcao(espaco, 3, grande, 'Muito espaco').

opcao(tempo, 1, baixo, 'Pouco tempo').
opcao(tempo, 2, medio, 'Tempo medio').
opcao(tempo, 3, alto, 'Bastante tempo').

opcao(fora, 1, pouco, 'Quase sempre tem gente em casa').
opcao(fora, 2, medio, 'A casa fica vazia algumas horas').
opcao(fora, 3, muito, 'A casa fica vazia por longos periodos').

opcao(alergia, 1, nao, 'Nao').
opcao(alergia, 2, leve, 'Sim, alergia leve').
opcao(alergia, 3, forte, 'Sim, alergia forte').

opcao(criancas, 1, nao, 'Nao ha criancas').
opcao(criancas, 2, maiores, 'Criancas maiores').
opcao(criancas, 3, pequenas, 'Criancas pequenas').
opcao(criancas, 4, bebes, 'Bebes').

opcao(interacao, 1, independente, 'Mais independente').
opcao(interacao, 2, equilibrado, 'Meio termo').
opcao(interacao, 3, carente, 'Mais carente e apegado').

opcao(toque, 1, baixo, 'Nao faco questao').
opcao(toque, 2, medio, 'Seria legal').
opcao(toque, 3, alto, 'Sim, faco muita questao').

opcao(barulho, 1, intolerante, 'Nao gosto de barulho').
opcao(barulho, 2, tolera, 'Tolero um pouco').
opcao(barulho, 3, tranquilo, 'Nao me incomoda').

opcao(sujeira, 1, baixa, 'Quero pouca sujeira e manutencao').
opcao(sujeira, 2, media, 'Aceito manutencao moderada').
opcao(sujeira, 3, alta, 'Nao me importo muito').

opcao(custo, 1, baixo, 'Baixo').
opcao(custo, 2, medio, 'Medio').
opcao(custo, 3, alto, 'Alto').

opcao(vet, 1, baixo, 'Pouco').
opcao(vet, 2, medio, 'Razoavel').
opcao(vet, 3, alto, 'Consigo bancar bem').

opcao(exercicio, 1, baixo, 'Baixa energia').
opcao(exercicio, 2, medio, 'Energia media').
opcao(exercicio, 3, alto, 'Muita energia').

opcao(experiencia, 1, iniciante, 'Sou iniciante').
opcao(experiencia, 2, intermediario, 'Ja tive alguns pets').
opcao(experiencia, 3, experiente, 'Tenho bastante experiencia').

opcao(viagens, 1, raras, 'Raramente').
opcao(viagens, 2, as_vezes, 'As vezes').
opcao(viagens, 3, frequentes, 'Frequentemente').

opcao(treino, 1, nao, 'Nao curto muito').
opcao(treino, 2, sim, 'Sim, gosto').

opcao(exotico, 1, nao, 'Nao, prefiro pet tradicional').
opcao(exotico, 2, talvez, 'Talvez / tanto faz').
opcao(exotico, 3, sim, 'Sim, gosto de pets diferentes').

opcao(area_externa, 1, nenhuma, 'Nao tenho area externa util').
opcao(area_externa, 2, pequena, 'Tenho uma area pequena').
opcao(area_externa, 3, boa, 'Tenho uma area externa boa').
opcao(area_externa, 4, rural, 'Tenho quintal grande / ambiente rural').

opcao(grupo, 1, nao, 'Nao quero mais de um animal').
opcao(grupo, 2, talvez, 'Talvez').
opcao(grupo, 3, sim, 'Sim, sem problema').

opcao(clima, 1, quente, 'Minha casa costuma ser quente').
opcao(clima, 2, ameno, 'Minha casa e amena').
opcao(clima, 3, controlado, 'Consigo manter clima bem fresco/controlado').

opcao(tecnico, 1, nao, 'Nao quero estrutura complicada').
opcao(tecnico, 2, talvez, 'Talvez / so se compensar').
opcao(tecnico, 3, sim, 'Sim, sem problema').

% -----------------------------
% Perfis e regras
% pet/4 cadastra os pets recomendaveis.
% ideal/5 soma pontos quando ha boa compatibilidade.
% alerta/5 aplica penalidade moderada.
% veto/5 aplica penalidade forte e pesa no ranking.
% -----------------------------

% 1) GATO ADULTO
pet(gato_adulto,
    'Gato adulto tranquilo (SRD / adulto calmo)',
    gato,
    'Boa pedida para quem quer companhia, pouco barulho e mais independencia.').
ideal(gato_adulto, moradia, [apartamento,casa_sem_quintal,casa_com_quintal], 3, 'Gatos adultos costumam se adaptar bem a ambientes internos.').
ideal(gato_adulto, espaco, [pequeno,medio], 2, 'Nao exige tanto espaco quanto um cao maior.').
ideal(gato_adulto, tempo, [baixo,medio], 3, 'Combina com rotinas menos folgadas.').
ideal(gato_adulto, fora, [medio,muito], 2, 'Tolera melhor periodos sozinho do que muitos outros pets.').
ideal(gato_adulto, interacao, [independente,equilibrado], 3, 'Combina com quem nao quer um pet extremamente carente.').
ideal(gato_adulto, barulho, [intolerante,tolera], 2, 'E um pet relativamente silencioso.').
ideal(gato_adulto, exercicio, [baixo,medio], 1, 'Brinquedos e enriquecimento em casa costumam ajudar bastante.').
ideal(gato_adulto, custo, [baixo,medio], 1, 'O custo tende a ficar entre baixo e medio.').
alerta(gato_adulto, alergia, [leve,forte], -8, 'Alergia a pelos pode pesar bastante contra gatos.').
alerta(gato_adulto, sujeira, [baixa], -2, 'Caixa de areia e pelos exigem manutencao.').
alerta(gato_adulto, toque, [alto], -1, 'Nem todo gato adulto vai curtir colo o tempo todo.').

% 2) GATO AFETUOSO
pet(gato_afetuoso,
    'Gato mais afetuoso (siames / filhote / adulto apegado)',
    gato,
    'Indicado para quem quer um gato mais presente, brincalhao e comunicativo.').
ideal(gato_afetuoso, moradia, [apartamento,casa_sem_quintal,casa_com_quintal], 2, 'Vai bem em ambientes internos se houver enriquecimento.').
ideal(gato_afetuoso, tempo, [medio,alto], 3, 'Gatos mais apegados e brincalhoes pedem mais interacao.').
ideal(gato_afetuoso, interacao, [equilibrado,carente], 4, 'Combina com quem quer mais proximidade emocional.').
ideal(gato_afetuoso, toque, [medio,alto], 2, 'Faz sentido para quem gosta de contato e carinho.').
ideal(gato_afetuoso, exercicio, [medio], 2, 'Brincadeiras e estimulo mental ajudam bastante.').
ideal(gato_afetuoso, custo, [medio], 1, 'Costuma encaixar melhor em orcamento medio.').
alerta(gato_afetuoso, fora, [muito], -4, 'Passar muito tempo fora pode frustrar um gato mais carente.').
alerta(gato_afetuoso, alergia, [leve,forte], -8, 'Alergia a pelos continua sendo um fator importante.').
alerta(gato_afetuoso, sujeira, [baixa], -2, 'Caixa de areia e pelos exigem manutencao.').
alerta(gato_afetuoso, barulho, [intolerante], -3, 'Perfis mais afetuosos e vocais podem incomodar quem odeia miados.').

% 3) CACHORRO PEQUENO CALMO
pet(cao_pequeno_calmo,
    'Cachorro pequeno e mais calmo (Shih Tzu / Lhasa / SRD tranquilo)',
    cachorro,
    'Boa escolha para quem quer companhia mais proxima, mas sem a energia de um cao atleta.').
ideal(cao_pequeno_calmo, moradia, [apartamento,casa_sem_quintal,casa_com_quintal], 3, 'Porte pequeno ajuda muito em apartamento e casa compacta.').
ideal(cao_pequeno_calmo, tempo, [medio,alto], 3, 'Ainda assim cachorro pede convivencia e rotina.').
ideal(cao_pequeno_calmo, fora, [pouco,medio], 3, 'Nao combina com longos periodos sozinho.').
ideal(cao_pequeno_calmo, interacao, [equilibrado,carente], 3, 'Combina com quem quer um pet mais grudado.').
ideal(cao_pequeno_calmo, toque, [alto], 2, 'Faz sentido para quem quer dar colo e carinho.').
ideal(cao_pequeno_calmo, exercicio, [medio], 2, 'Passeios curtos e brincadeiras costumam atender bem.').
ideal(cao_pequeno_calmo, criancas, [nao,maiores], 1, 'Costuma ir melhor com manejo previsivel e gentil.').
alerta(cao_pequeno_calmo, barulho, [intolerante], -4, 'Mesmo caes pequenos e calmos podem latir.').
alerta(cao_pequeno_calmo, alergia, [leve,forte], -8, 'Pelos e saliva podem piorar alergias.').
alerta(cao_pequeno_calmo, custo, [baixo], -2, 'Custos com banho, tosa e saude podem pesar.').
alerta(cao_pequeno_calmo, viagens, [frequentes], -3, 'Viagens frequentes exigem apoio para o cao.').

% 4) POODLE PEQUENO
pet(poodle_pequeno,
    'Cachorro pequeno inteligente (Poodle pequeno / SRD muito treinavel)',
    cachorro,
    'Boa opcao para quem gosta de interagir, ensinar comandos e manter a mente do pet ocupada.').
ideal(poodle_pequeno, moradia, [apartamento,casa_sem_quintal,casa_com_quintal], 2, 'Porte pequeno ajuda em espacos menores.').
ideal(poodle_pequeno, tempo, [medio,alto], 3, 'Pede boa convivencia e rotina.').
ideal(poodle_pequeno, treino, [sim], 4, 'E melhor com tutor que goste de treino e estimulo.').
ideal(poodle_pequeno, exercicio, [medio], 3, 'Energia moderada combina com passeios e brincadeiras.').
ideal(poodle_pequeno, interacao, [equilibrado,carente], 2, 'Costuma gostar de proximidade.').
ideal(poodle_pequeno, experiencia, [intermediario,experiente], 1, 'Ajuda ter alguma experiencia com rotina de cao.').
ideal(poodle_pequeno, toque, [medio,alto], 1, 'Combina com tutor carinhoso.').
alerta(poodle_pequeno, barulho, [intolerante], -4, 'Poodle pode vocalizar e ficar sensivel a rotinas ruins.').
alerta(poodle_pequeno, custo, [baixo], -3, 'Tosa e manutencao de pelagem encarecem.').
alerta(poodle_pequeno, fora, [muito], -4, 'Muito tempo sozinho costuma pesar.').
alerta(poodle_pequeno, vet, [baixo], -2, 'Ter margem para veterinario e importante.').

% 5) GOLDEN/LABRADOR
pet(golden_familia,
    'Cachorro de familia e porte maior (Golden / Labrador / SRD familiar)',
    cachorro,
    'Muito bom para quem tem espaco, gosta de interacao e topa gasto e rotina maiores.').
ideal(golden_familia, moradia, [casa_com_quintal,sitio], 4, 'Espaco ajuda bastante para porte e energia.').
ideal(golden_familia, espaco, [medio,grande], 3, 'Porte maior pede mais area util.').
ideal(golden_familia, tempo, [medio,alto], 3, 'Cao desse perfil precisa de convivencia de verdade.').
ideal(golden_familia, criancas, [maiores,pequenas], 2, 'Perfis familiares costumam funcionar bem com criancas supervisionadas.').
ideal(golden_familia, interacao, [carente,equilibrado], 3, 'Combina com quem quer um pet bem presente.').
ideal(golden_familia, toque, [alto], 2, 'Faz sentido para quem gosta de contato fisico com o pet.').
ideal(golden_familia, exercicio, [medio,alto], 4, 'Passeio, brincadeira e estimulo sao essenciais.').
ideal(golden_familia, custo, [medio,alto], 2, 'O manejo costuma pedir mais orcamento.').
alerta(golden_familia, moradia, [apartamento,casa_sem_quintal], -8, 'Sem area suficiente o manejo pode ficar ruim.').
alerta(golden_familia, barulho, [intolerante], -3, 'Caes podem latir e fazer barulho em brincadeiras.').
alerta(golden_familia, alergia, [leve,forte], -8, 'Pelos e saliva podem piorar alergias.').
alerta(golden_familia, custo, [baixo], -5, 'Nao combina com orcamento muito apertado.').
alerta(golden_familia, vet, [baixo], -4, 'Porte maior costuma implicar custos veterinarios mais altos.').

% 6) BORDER COLLIE / ALTA ENERGIA
pet(cao_alta_energia,
    'Cachorro de alta energia (Border Collie / Pastor / SRD muito ativo)',
    cachorro,
    'Excelente so para quem realmente tem tempo, treino e vontade de gastar energia com o pet.').
ideal(cao_alta_energia, moradia, [casa_com_quintal,sitio], 4, 'Espaco e rotina ativa fazem muita diferenca.').
ideal(cao_alta_energia, espaco, [grande], 3, 'Pede area util e enriquecimento constantes.').
ideal(cao_alta_energia, tempo, [alto], 4, 'Sem tempo de tutor tende a sofrer bastante.').
ideal(cao_alta_energia, fora, [pouco], 3, 'Longos periodos sozinho costumam ser ruins.').
ideal(cao_alta_energia, exercicio, [alto], 5, 'Combina apenas com tutor realmente ativo.').
ideal(cao_alta_energia, treino, [sim], 4, 'Treino e trabalho mental sao muito importantes aqui.').
ideal(cao_alta_energia, experiencia, [intermediario,experiente], 3, 'Ajuda bastante ja saber lidar com rotina e estimulo.').
ideal(cao_alta_energia, interacao, [carente,equilibrado], 2, 'E pet para convivencia intensa.').
alerta(cao_alta_energia, moradia, [apartamento,casa_sem_quintal], -12, 'Muita energia em pouco espaco tende a dar problema.').
alerta(cao_alta_energia, exercicio, [baixo,medio], -12, 'Sem gasto diario de energia a compatibilidade cai muito.').
alerta(cao_alta_energia, barulho, [intolerante], -4, 'Latidos, brincadeiras e agitacao podem incomodar.').
alerta(cao_alta_energia, fora, [medio,muito], -6, 'Passar muito tempo sozinho costuma piorar bastante.').

% 7) COELHO
pet(coelho,
    'Coelho domestico (coelho / mini coelho)',
    coelho,
    'Fofo e sensivel, combina com quem topa manejo gentil, espaco bom e rotina cuidadosa.').
ideal(coelho, moradia, [apartamento,casa_sem_quintal,casa_com_quintal], 2, 'Pode viver em casa, desde que tenha espaco de verdade e manejo correto.').
ideal(coelho, espaco, [medio,grande], 3, 'Coelho nao deve ficar restrito a espaco minimo.').
ideal(coelho, tempo, [medio,alto], 2, 'Pede rotina, limpeza e observacao.').
ideal(coelho, interacao, [equilibrado], 2, 'Vai melhor com tutor calmo e paciente.').
ideal(coelho, toque, [medio], 1, 'Contato existe, mas sempre com jeito e respeitando o animal.').
ideal(coelho, area_externa, [pequena,boa], 1, 'Area segura para explorar ajuda bastante.').
ideal(coelho, grupo, [talvez,sim], 2, 'Coelhos tendem a ir melhor acompanhados quando bem apresentados.').
alerta(coelho, criancas, [pequenas,bebes], -8, 'Coelho exige toque gentil e ambiente previsivel.').
alerta(coelho, alergia, [leve,forte], -7, 'Feno e pelagem podem pesar em alergias.').
alerta(coelho, sujeira, [baixa], -4, 'Feno, bandeja e limpeza entram forte no pacote.').
alerta(coelho, toque, [alto], -3, 'Nao e um pet que combina com aperto e colo o tempo todo.').

% 8) HAMSTER
pet(hamster,
    'Hamster (perfil pequeno e mais independente)',
    hamster,
    'Melhor para quem quer um pet pequeno, de observacao e de manejo relativamente simples.').
ideal(hamster, moradia, [apartamento,casa_sem_quintal,casa_com_quintal], 2, 'Cabe bem em ambientes pequenos.').
ideal(hamster, espaco, [pequeno,medio], 2, 'Nao ocupa tanto espaco da casa.').
ideal(hamster, tempo, [baixo,medio], 2, 'Demanda diaria existe, mas e menor que a de caes e aves sociais.').
ideal(hamster, interacao, [independente], 3, 'Vai melhor com quem nao exige tanto afeto fisico.').
ideal(hamster, toque, [baixo,medio], 2, 'Nao e um pet de colo o tempo inteiro.').
ideal(hamster, custo, [baixo,medio], 1, 'Costuma caber em custo baixo ou medio.').
alerta(hamster, criancas, [pequenas,bebes], -5, 'Pet pequeno e delicado pede supervisao forte.').
alerta(hamster, toque, [alto], -4, 'Nao combina com expectativa de carinho fisico intenso.').
alerta(hamster, barulho, [intolerante], -2, 'Muitos ficam ativos a noite e podem fazer barulhinhos no habitat.').

% 9) PORQUINHO-DA-INDIA
pet(porquinho_da_india,
    'Porquinho-da-india',
    roedor,
    'Muito simpatico, mas vai melhor com companhia da mesma especie e boa rotina de manejo.').
ideal(porquinho_da_india, moradia, [apartamento,casa_sem_quintal,casa_com_quintal], 2, 'Pode viver bem em ambiente interno adequado.').
ideal(porquinho_da_india, espaco, [medio], 2, 'Precisa de cercado maior do que muita gente imagina.').
ideal(porquinho_da_india, tempo, [medio], 2, 'Pede limpeza, observacao e manejo diario.').
ideal(porquinho_da_india, grupo, [sim], 4, 'Porquinhos-da-india costumam ir melhor com companhia da mesma especie.').
ideal(porquinho_da_india, interacao, [equilibrado], 1, 'Costuma gostar de rotina calma e previsivel.').
ideal(porquinho_da_india, toque, [medio], 1, 'Contato pode existir, mas com cuidado e respeito.').
alerta(porquinho_da_india, grupo, [nao], -8, 'Normalmente nao e uma boa ideia querer manter um porquinho-da-india sozinho.').
alerta(porquinho_da_india, alergia, [leve,forte], -7, 'Feno e pelagem podem pesar em alergias.').
alerta(porquinho_da_india, criancas, [pequenas,bebes], -4, 'Manejo precisa ser cuidadoso.').
alerta(porquinho_da_india, sujeira, [baixa], -4, 'Feno e limpeza do cercado exigem constancia.').

% 10) CHINCHILA
pet(chinchila,
    'Chinchila',
    roedor,
    'Pet delicado, mais especializado e ruim para calor; combina com tutor atento ao ambiente.').
ideal(chinchila, moradia, [apartamento,casa_sem_quintal,casa_com_quintal], 2, 'Pode viver bem dentro de casa se o ambiente for adequado.').
ideal(chinchila, tempo, [medio], 2, 'Pede observacao e rotina consistente.').
ideal(chinchila, interacao, [independente,equilibrado], 2, 'Nao costuma ser o pet mais grudento.').
ideal(chinchila, toque, [baixo,medio], 2, 'Melhor para quem respeita contato mais delicado.').
ideal(chinchila, clima, [controlado,ameno], 5, 'Clima fresco e muito importante para chinchila.').
ideal(chinchila, tecnico, [talvez,sim], 3, 'Manejo de ambiente e estrutura contam bastante.').
ideal(chinchila, custo, [medio,alto], 2, 'Costuma exigir mais investimento que hamster.').
alerta(chinchila, clima, [quente], -12, 'Calor pesa muito contra chinchila.').
alerta(chinchila, criancas, [pequenas,bebes], -4, 'E um pet delicado para manuseio brusco.').
alerta(chinchila, experiencia, [iniciante], -3, 'Nao e o pet mais facil para primeiro contato.').
alerta(chinchila, toque, [alto], -4, 'Nao combina com expectativa de colo e aperto.').

% 11) CALOPSITA
pet(calopsita,
    'Calopsita',
    ave,
    'Otima para quem quer ave companheira e aceita vocalizacao, sujeira leve e enriquecimento.').
ideal(calopsita, moradia, [apartamento,casa_sem_quintal,casa_com_quintal], 2, 'Pode viver em casa se houver rotina e estrutura adequadas.').
ideal(calopsita, tempo, [medio,alto], 3, 'Ave social ganha muito com convivio e estimulo.').
ideal(calopsita, interacao, [equilibrado,carente], 3, 'Combina com tutor presente.').
ideal(calopsita, barulho, [tolera,tranquilo], 3, 'Chios e vocalizacoes fazem parte do perfil.').
ideal(calopsita, grupo, [talvez,sim], 2, 'Companhia de outra ave ou bastante interacao humana ajuda.').
ideal(calopsita, tecnico, [talvez,sim], 2, 'Viveiro, poleiros e enriquecimento fazem diferenca.').
ideal(calopsita, custo, [medio], 1, 'Costuma encaixar melhor em custo medio.').
alerta(calopsita, barulho, [intolerante], -8, 'Calopsita nao e uma boa para quem odeia barulho.').
alerta(calopsita, alergia, [leve,forte], -7, 'Penas e po podem pesar em alergias.').
alerta(calopsita, fora, [muito], -5, 'Muito tempo sem interacao pode prejudicar o bem-estar.').

% 12) CANARIO
pet(canario,
    'Canario-do-reino',
    ave,
    'Ave de canto e observacao, boa para quem nao exige colo e gosta de um pet mais contemplativo.').
ideal(canario, moradia, [apartamento,casa_sem_quintal,casa_com_quintal], 2, 'Cabe bem em ambiente interno planejado.').
ideal(canario, tempo, [baixo,medio], 2, 'Pede manejo, mas menos interacao direta que uma ave bem apegada.').
ideal(canario, interacao, [independente,equilibrado], 3, 'Combina com quem prefere pet de observacao.').
ideal(canario, toque, [baixo], 4, 'Nao e ave de colo e carinho fisico.').
ideal(canario, barulho, [tolera,tranquilo], 2, 'O canto faz parte do encanto do canario.').
ideal(canario, custo, [baixo,medio], 1, 'Costuma caber em orcamento menor.').
alerta(canario, barulho, [intolerante], -6, 'Quem nao tolera canto provavelmente vai se irritar.').
alerta(canario, alergia, [leve,forte], -6, 'Penas e po podem pesar em alergias.').
alerta(canario, toque, [medio,alto], -8, 'Nao entrega a experiencia de colo.').

% 13) PERIQUITO
pet(periquito_australiano,
    'Periquito-australiano',
    ave,
    'Pequeno, inteligente e social; vai melhor com boa rotina e tolerancia a chilreios.').
ideal(periquito_australiano, moradia, [apartamento,casa_sem_quintal,casa_com_quintal], 2, 'Cabe bem em ambiente interno planejado.').
ideal(periquito_australiano, tempo, [medio,alto], 3, 'E uma ave social que ganha muito com atencao e enriquecimento.').
ideal(periquito_australiano, interacao, [equilibrado,carente], 2, 'Costuma curtir mais companhia do que isolamento.').
ideal(periquito_australiano, barulho, [tolera,tranquilo], 3, 'Chilreios e atividade fazem parte do pacote.').
ideal(periquito_australiano, grupo, [talvez,sim], 3, 'A especie costuma ir melhor com companhia adequada.').
ideal(periquito_australiano, tecnico, [talvez,sim], 2, 'Poleiros, brinquedos e estrutura adequada ajudam muito.').
alerta(periquito_australiano, barulho, [intolerante], -7, 'Nao combina com quem quer silencio absoluto.').
alerta(periquito_australiano, alergia, [leve,forte], -6, 'Penas e po podem pesar em alergias.').
alerta(periquito_australiano, fora, [muito], -4, 'Pouca companhia costuma piorar a experiencia dessa ave.').

% 14) BETTA
pet(betta,
    'Peixe betta',
    peixe,
    'Boa opcao para quem quer um pet silencioso e de observacao, sem expectativa de colo.').
ideal(betta, moradia, [apartamento,casa_sem_quintal,casa_com_quintal], 2, 'Funciona bem em espacos pequenos.').
ideal(betta, espaco, [pequeno,medio], 2, 'Nao ocupa area de circulacao da casa.').
ideal(betta, tempo, [baixo,medio], 2, 'Demanda menos interacao direta do que mamiferos e aves.').
ideal(betta, fora, [medio,muito], 1, 'Nao depende de companhia humana o tempo inteiro.').
ideal(betta, alergia, [nao,leve,forte], 2, 'Nao envolve pelos ou penas.').
ideal(betta, barulho, [intolerante,tolera], 3, 'E uma opcao silenciosa.').
ideal(betta, toque, [baixo], 4, 'Pet de observacao, nao de colo.').
ideal(betta, custo, [baixo,medio], 1, 'Pode caber em custo baixo ou medio se montado com responsabilidade.').
ideal(betta, tecnico, [talvez,sim], 2, 'Aquario correto ainda pede equipamento e rotina.').
alerta(betta, toque, [medio,alto], -7, 'Nao e o pet certo para quem quer demonstrar afeto pegando/alisando.').
alerta(betta, experiencia, [iniciante], -1, 'Muita gente subestima a manutencao correta de peixes.').
alerta(betta, sujeira, [baixa], -2, 'Aquario limpo exige rotina e monitoramento.').

% 15) AQUARIO COMUNITARIO
pet(aquario,
    'Aquario comunitario',
    peixe,
    'Indicado para quem curte observacao, silencio e aceita a manutencao tecnica de um aquario.').
ideal(aquario, moradia, [apartamento,casa_sem_quintal,casa_com_quintal], 2, 'Vai bem em ambiente interno planejado.').
ideal(aquario, espaco, [medio], 2, 'Um aquario melhor montado precisa de mais estrutura que um betta simples.').
ideal(aquario, tempo, [medio], 2, 'A manutencao correta do aquario pede rotina.').
ideal(aquario, alergia, [nao,leve,forte], 2, 'Nao envolve pelos ou penas.').
ideal(aquario, barulho, [intolerante,tolera], 3, 'E uma opcao bem silenciosa.').
ideal(aquario, toque, [baixo], 4, 'Pet de observacao.').
ideal(aquario, custo, [medio,alto], 2, 'A montagem e a manutencao sao melhores com orcamento folgado.').
ideal(aquario, experiencia, [intermediario,experiente], 2, 'Ajuda ter mais nocao de manejo de agua.').
ideal(aquario, tecnico, [sim], 5, 'Aquario comunitario pede estrutura tecnica de verdade.').
alerta(aquario, custo, [baixo], -5, 'Aquario comunitario costuma sair caro na montagem/manutencao.').
alerta(aquario, experiencia, [iniciante], -3, 'Nao e a opcao mais simples para primeiro pet.').
alerta(aquario, toque, [medio,alto], -8, 'Nao entrega contato fisico.').
alerta(aquario, sujeira, [baixa], -2, 'A manutencao e tecnica, nao inexistente.').

% 16) GALINHA ORNAMENTAL
pet(galinha_ornamental,
    'Galinha ornamental / galinha de quintal',
    ave_quintal,
    'So faz sentido para quem tem boa area externa, tolera sujeira e gosta de um pet diferente.').
ideal(galinha_ornamental, moradia, [casa_com_quintal,sitio], 4, 'Galinha pede quintal bom ou area rural.').
ideal(galinha_ornamental, espaco, [medio,grande], 2, 'Precisa de area para ciscar e se abrigar.').
ideal(galinha_ornamental, area_externa, [boa,rural], 5, 'Area externa adequada e quase obrigatoria.').
ideal(galinha_ornamental, grupo, [talvez,sim], 3, 'Costuma ir melhor com mais companhia da especie.').
ideal(galinha_ornamental, barulho, [tolera,tranquilo], 2, 'Mesmo sem galo, galinhas fazem sons proprios.').
ideal(galinha_ornamental, sujeira, [media,alta], 3, 'Limpeza e manejo entram forte.').
ideal(galinha_ornamental, exotico, [talvez,sim], 1, 'Nao e o pet urbano mais comum.').
alerta(galinha_ornamental, moradia, [apartamento,casa_sem_quintal], -15, 'Nao combina com ambiente sem area externa adequada.').
alerta(galinha_ornamental, barulho, [intolerante], -6, 'Nao e boa ideia para quem quer silencio.').
alerta(galinha_ornamental, sujeira, [baixa], -7, 'Nao combina com expectativa de quase zero manutencao.').

% 17) PATO DOMESTICO
pet(pato_domestico,
    'Pato domestico',
    ave_quintal,
    'Pet de quintal ou area rural, para quem aceita bagunca, agua e manejo diario.').
ideal(pato_domestico, moradia, [casa_com_quintal,sitio], 4, 'Patos pedem espaco externo de verdade.').
ideal(pato_domestico, espaco, [grande], 3, 'Nao combinam com area apertada.').
ideal(pato_domestico, area_externa, [boa,rural], 5, 'Area externa boa e parte essencial do manejo.').
ideal(pato_domestico, grupo, [sim], 4, 'Patos costumam ir melhor acompanhados.').
ideal(pato_domestico, tempo, [medio,alto], 2, 'Exigem manejo diario, agua e limpeza.').
ideal(pato_domestico, barulho, [tolera,tranquilo], 2, 'Podem vocalizar e fazer bastante bagunca.').
ideal(pato_domestico, sujeira, [alta], 4, 'Sao muito mais bagunceiros do que parecem.').
alerta(pato_domestico, moradia, [apartamento,casa_sem_quintal], -18, 'Nao e pet para espaco urbano apertado.').
alerta(pato_domestico, barulho, [intolerante], -5, 'Grasnos e movimentacao podem incomodar.').
alerta(pato_domestico, sujeira, [baixa,media], -8, 'Nao combina com quem quer pouca sujeira.').

% 18) MINI PORCO
pet(mini_porco,
    'Mini porco / porco de companhia',
    mini_porco,
    'So faz sentido para quem tem muito espaco, aceita custo alto, manejo forte e um pet bem diferente.').
ideal(mini_porco, moradia, [casa_com_quintal,sitio], 4, 'Mini porcos precisam de area e ambiente apropriado.').
ideal(mini_porco, espaco, [grande], 4, 'Espaco grande e essencial.').
ideal(mini_porco, tempo, [alto], 3, 'Pede convivencia, manejo e enriquecimento.').
ideal(mini_porco, interacao, [equilibrado,carente], 2, 'Pode ser um pet bem presente.').
ideal(mini_porco, toque, [medio,alto], 1, 'Combina mais com tutor que curte contato.').
ideal(mini_porco, custo, [alto], 4, 'Custo e bem mais alto do que muita gente imagina.').
ideal(mini_porco, vet, [alto], 3, 'Veterinario com experiencia em suinos e importante.').
ideal(mini_porco, treino, [sim], 2, 'Treino e rotina ajudam bastante.').
ideal(mini_porco, exotico, [sim], 3, 'So faz sentido para quem realmente quer um pet diferentao.').
ideal(mini_porco, area_externa, [boa,rural], 3, 'Area externa segura ajuda muito.').
alerta(mini_porco, barulho, [intolerante], -5, 'Porcos podem vocalizar e fazer bagunca.').
alerta(mini_porco, sujeira, [baixa], -8, 'Nao combina com quem quer quase zero bagunca.').
alerta(mini_porco, criancas, [pequenas,bebes], -6, 'Exige supervisao forte com criancas pequenas.').
veto(mini_porco, moradia, [apartamento,casa_sem_quintal], -25, 'Mini porco nao e adequado para apartamento ou casa apertada.').
veto(mini_porco, espaco, [pequeno,medio], -25, 'Espaco insuficiente pesa demais contra mini porco.').
veto(mini_porco, custo, [baixo], -25, 'Mini porco nao combina com orcamento baixo.').
veto(mini_porco, vet, [baixo], -20, 'Sem verba para veterinario especializado fica muito arriscado.').

% observacao_extra/2 guarda observacoes complementares de manejo.
observacao_extra(gato_adulto, 'Procure adocao responsavel; muitos adultos tranquilos sao excelentes para apartamento.').
observacao_extra(gato_afetuoso, 'Em gatos mais apegados, brinquedos, rotina e companhia fazem bastante diferenca.').
observacao_extra(cao_pequeno_calmo, 'Mesmo caes pequenos pedem rotina de passeio, enriquecimento e paciencia.').
observacao_extra(poodle_pequeno, 'Poodles e perfis parecidos ficam ainda melhores com treino e brinquedos inteligentes.').
observacao_extra(golden_familia, 'Porte maior significa mais comida, mais gastos e mais necessidade de atividade.').
observacao_extra(cao_alta_energia, 'Esse perfil so vale a pena quando a rotina realmente acompanha a energia do animal.').
observacao_extra(coelho, 'Nao trate coelho como pet de gaiola pequena; ele precisa espaco, feno e manejo gentil.').
observacao_extra(hamster, 'Hamster nao e brinquedo infantil; e pequeno, delicado e costuma ser mais ativo a noite.').
observacao_extra(porquinho_da_india, 'Normalmente o ideal e ter companhia da mesma especie e bom estoque de feno.').
observacao_extra(chinchila, 'Calor e um dos pontos mais criticos para chinchilas; ambiente fresco e quase obrigatorio.').
observacao_extra(calopsita, 'Calopsitas sao carismaticas, mas nao sao decoracao: precisam de enriquecimento e convivencia.').
observacao_extra(canario, 'O canario e mais um pet de observacao e canto do que de colo.').
observacao_extra(periquito_australiano, 'Periquitos sao pequenos, mas muito inteligentes e sociais.').
observacao_extra(betta, 'Betta nao e pet de enfeite descartavel; aquario correto e manutencao fazem muita diferenca.').
observacao_extra(aquario, 'Aquario comunitario recompensa quem curte a parte tecnica do hobby.').
observacao_extra(galinha_ornamental, 'Galinha ornamental pede abrigo, rotina de limpeza e manejo de quintal.').
observacao_extra(pato_domestico, 'Patos sao fofos, mas a bagunca e o manejo de agua pesam de verdade.').
observacao_extra(mini_porco, 'Mini porco costuma ser muito mais exigente do que parece em videos curtos da internet.').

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


%=========================================================
% PetBot - arquivo principal
% Reune o fluxo do chatbot: coleta de respostas, avaliacao
% dos pets e exibicao do ranking final.
%=========================================================

% Dependencias do projeto:
% - pet_base_dados.pl: base de conhecimento e regras
% - pet_ascii.pl: desenhos ASCII da exibicao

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

%=========================================================
% PetBot - cenarios fixos de teste
% Reune perfis prontos para validar score e ranking sem
% preencher o questionario manualmente.
%=========================================================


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

