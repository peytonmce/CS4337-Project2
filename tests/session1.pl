% session 1 tests - run from repo root:
% swipl -q -g run -t halt tests/session1.pl
:- consult('../project2.pl').
:- consult('../example-input-1.pl').

run :-
    get_stations(morning,M), write(morning=M), nl,
    get_stations(evening,E), write(evening=E), nl,
    get_stations(night,N), write(night=N), nl,
    findall(X,employee(X),P), length(P,Len),
    write(people=P), nl, write(count=Len), nl,
    ( member(slot(morning,3,_,_),M) -> write('FAIL: station 3 in morning') ; write('PASS: station 3 not in morning') ), nl,
    ( member(slot(evening,3,_,_),E), member(slot(night,3,_,_),N)
      -> write('PASS: station 3 in evening and night') ; write('FAIL: station 3 missing from evening/night') ), nl.
