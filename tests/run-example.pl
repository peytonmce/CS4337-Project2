% runs plan on one input file and checks the answer
% swipl -q tests/run-example.pl -- example-input-1.pl
:- use_module(library(time)).
:- consult('../project2.pl').
:- consult('../testing.pl').
:- consult('check.pl').

main :-
    current_prolog_flag(argv,[F|_]),
    consult(F),
    catch(( call_with_time_limit(60,plan(P)) -> R = found ; R = false ),
          time_limit_exceeded, R = timeout),
    ( R == found ->
        print(P), nl,
        ( valid(P) -> V = valid ; V = 'NOT valid' ),
        findall(Q,limit(50,plan(Q)),Qs), include(valid,Qs,G), length(Qs,N), length(G,NG),
        format("~w: plan found, ~w; first ~w plans: ~w valid~n",[F,V,N,NG])
    ; format("~w: ~w~n",[F,R]) ).

:- initialization((main -> halt ; halt(1))).
