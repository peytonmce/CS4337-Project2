:- dynamic employee/1, workstation/3.
:- dynamic workstation_idle/2, avoid_workstation/2, avoid_shift/2.

% get all the people and make the schedule
plan(plan(M,E,N)) :-
    findall(X,employee(X),People),
    get_stations(morning,A),
    get_stations(evening,B),
    get_stations(night,C),
    append(A,B,AB),
    append(AB,C,All),
    fill(All,People,Done),
    length(A,Len1), length(B,Len2),
    length(M,Len1), length(E,Len2),
    append(M,Rest,Done), append(E,N,Rest).

% gets stations that arent idle for this shift
get_stations(S,L) :-
    findall(slot(S,W,Min,Max),
        (workstation(W,Min,Max), \+ workstation_idle(W,S)), L).

% min and max amount of people we still need
limits([],0,0).
limits([slot(_,_,A,B)|T],Min,Max) :-
    A =< B,
    limits(T,X,Y),
    Min is A+X,
    Max is B+Y.

% done if theres no stations or people left
fill([],[],[]).
fill([slot(S,W,Min,Max)|T],People,[workstation(W,L)|Rest]) :-
    limits(T,A,B),
    length(People,Num),
    Low is max(Min,Num-B),
    High is min(Max,Num-A),
    between(Low,High,K),
    pick(People,S,W,K,L,Left),
    fill(T,Left,Rest).

% dont need to pick anymore people
pick(P,_,_,0,[],P) :- !.

% check if this person can work here
pick([X|T],S,W,K,[X|L],Left) :-
    K > 0,
    \+ avoid_workstation(X,W),
    \+ avoid_shift(X,S),
    K2 is K-1,
    pick(T,S,W,K2,L,Left).

% skip this person and try the next one
pick([X|T],S,W,K,L,[X|Left]) :-
    K > 0,
    length(T,Num), Num >= K,
    pick(T,S,W,K,L,Left).