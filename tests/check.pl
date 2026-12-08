% checks a plan directly against the loaded input
% valid(P) succeeds if the plan follows every rule

valid(plan(M,E,N)) :-
    shift_ok(morning,M), shift_ok(evening,E), shift_ok(night,N),
    findall(X,(member(Sh,[M,E,N]),member(workstation(_,L),Sh),member(X,L)),Got),
    findall(X,employee(X),People),
    msort(Got,G), msort(People,P), G == P.

% stations match the non idle ones and each one is ok
shift_ok(S,Sh) :-
    findall(W,member(workstation(W,_),Sh),Ws),
    findall(W,(workstation(W,_,_), \+ workstation_idle(W,S)),Want),
    Ws == Want,
    forall(member(workstation(W,L),Sh), station_ok(S,W,L)).

station_ok(S,W,L) :-
    workstation(W,Min,Max),
    length(L,K), K >= Min, K =< Max,
    forall(member(X,L), (\+ avoid_workstation(X,W), \+ avoid_shift(X,S))).
