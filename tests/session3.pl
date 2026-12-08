% session 3 tests - run from repo root:
% swipl -q -g run -t halt tests/session3.pl
:- consult('../project2.pl').
:- consult('pick-input.pl').

ok(Name,Goal) :-
    ( catch(Goal,E,(print_message(error,E),fail))
    -> format("PASS: ~w~n",[Name]) ; format("FAIL: ~w~n",[Name]) ).

% everyone ends up in exactly one of the two lists
split_ok(P,L,Left) :-
    append(L,Left,All), msort(All,S1), msort(P,S2), S1 == S2,
    \+ (member(X,L), member(X,Left)).

run :-
    P = [amy,ben,cal,dee],
    % pick zero
    pick(P,morning,2,0,L0,Left0),
    format("pick 0: L = ~w, Left = ~w~n",[L0,Left0]),
    ok('picking 0 gives empty list and keeps everyone', (L0 == [], Left0 == P)),
    % pick multiple
    findall(L-Left,pick(P,morning,2,2,L,Left),All2),
    format("pick 2 at station 2 morning: ~w~n",[All2]),
    length(All2,N2), format("number of answers: ~w~n",[N2]),
    ok('pick 2 gives 6 different pairs', (N2 == 6, sort(All2,S2), length(S2,6))),
    ok('picked people not in leftover (pick 2)', forall(member(L-Left,All2), split_ok(P,L,Left))),
    % workstation restriction
    findall(L,pick(P,morning,1,2,L,_),All1),
    format("pick 2 at station 1 morning: ~w~n",[All1]),
    ok('ben never picked for station 1', \+ (member(L,All1), memberchk(ben,L))),
    ok('ben stays in leftover for station 1', forall(pick(P,morning,1,1,_,Lf), memberchk(ben,Lf))),
    % shift restriction
    findall(L,pick(P,night,2,3,L,_),AllN),
    format("pick 3 at station 2 night: ~w~n",[AllN]),
    ok('cal never picked at night', \+ (member(L,AllN), memberchk(cal,L))),
    ok('cal can be picked in the morning', (pick(P,morning,2,1,[cal],_))),
    % more than available
    ok('asking for 5 of 4 fails', \+ pick(P,morning,2,5,_,_)),
    ok('asking for 4 at station 1 fails (ben cant)', \+ pick(P,morning,1,4,_,_)),
    ok('asking for 4 at night fails (cal cant)', \+ pick(P,night,2,4,_,_)),
    ok('asking for 4 at station 2 morning works', (pick(P,morning,2,4,L4,Left4), L4 == P, Left4 == [])),
    % backtracking gives different combos
    findall(L,pick(P,evening,2,3,L,_),All3),
    format("pick 3 at station 2 evening: ~w~n",[All3]),
    ok('backtracking gives 4 different groups of 3', (length(All3,4), sort(All3,S3), length(S3,4))).
