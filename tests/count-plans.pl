% counts every plan for a small input and checks them all
% swipl -q tests/count-plans.pl -- tests/extra/3-exact.pl
:- consult('../project2.pl').
:- consult('check.pl').
main :-
    current_prolog_flag(argv,[F|_]), consult(F),
    findall(P,plan(P),Ps), length(Ps,N), include(valid,Ps,G), length(G,NG),
    sort(Ps,U), length(U,NU),
    format("~w: ~w plans, ~w valid, ~w different~n",[F,N,NG,NU]),
    ( Ps = [P1|_] -> print(P1), nl ; true ).
:- initialization((main -> halt ; halt(1))).
