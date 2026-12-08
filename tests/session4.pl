% session 4 tests - run from repo root:
% swipl -q -g run -t halt tests/session4.pl
:- use_module(library(time)).
:- consult('../project2.pl').
:- consult('../example-input-1.pl').
:- consult('../testing.pl').
:- consult('check.pl').

% runs a query with a time limit and says what happened
q(Name,Goal,Secs) :-
    statistics(walltime,[T0,_]),
    catch(( call_with_time_limit(Secs,Goal) -> R = true ; R = false ),
          time_limit_exceeded, R = timeout),
    statistics(walltime,[T1,_]), T is (T1-T0)/1000,
    format("~w -> ~w (~3f s)~n",[Name,R,T]).

run :-
    q('plan(P)', plan(_), 30),
    plan(P1), print(P1), nl,
    q('plan(P), no_work(P,_)', (plan(P), no_work(P,_)), 60),
    q('plan(P), double_work(P,_)', (plan(P), double_work(P,_)), 60),
    q('plan(P), works_at(P,_,ophelia,1)', (plan(P), works_at(P,_,ophelia,1)), 60),
    q('plan(P), works_at(P,_,ophelia,3)', (plan(P), works_at(P,_,ophelia,3)), 60),
    q('plan(P), works_at(P,night,daniel,_)', (plan(P), works_at(P,night,daniel,_)), 60),
    q('plan(P), works_at(P,morning,_,3)', (plan(P), works_at(P,morning,_,3)), 60),
    % check plans directly
    ( valid(P1) -> writeln('PASS: first plan is valid') ; writeln('FAIL: first plan not valid') ),
    findall(P,limit(2000,plan(P)),Ps), length(Ps,N),
    include(valid,Ps,Good), length(Good,NG),
    sort(Ps,U), length(U,NU),
    format("first ~w plans: ~w valid, ~w different~n",[N,NG,NU]),
    % how many plans were checked by the long queries
    statistics(walltime,[A,_]),
    catch(call_with_time_limit(10,(plan(_),fail)),time_limit_exceeded,true),
    statistics(walltime,[B,_]), D is B-A,
    format("search still going after ~w ms (lots of plans)~n",[D]),
    sample.

% runs the testing.pl checks on the first 2000 plans directly
sample :-
    findall(P,limit(2000,plan(P)),Ps),
    c('no_work', Ps, P, no_work(P,_)),
    c('double_work', Ps, P, double_work(P,_)),
    c('ophelia at 1', Ps, P, works_at(P,_,ophelia,1)),
    c('ophelia at 3', Ps, P, works_at(P,_,ophelia,3)),
    c('daniel at night', Ps, P, works_at(P,night,daniel,_)),
    c('station 3 in morning', Ps, P, works_at(P,morning,_,3)).

c(Name,Ps,P,G) :-
    aggregate_all(count,(member(P,Ps),G),N),
    ( N =:= 0 -> format("PASS: ~w never true in 2000 plans~n",[Name])
    ; format("FAIL: ~w true in ~w plans~n",[Name,N]) ).
