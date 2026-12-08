% session 2 tests - run from repo root:
% swipl -q -g run -t halt tests/session2.pl
:- consult('../project2.pl').

% runs a query and prints the answer or false
t(Name,Goal,A,B) :-
    ( call(Goal) -> format("~w: A = ~w, B = ~w~n",[Name,A,B])
    ; format("~w: false~n",[Name]) ).

run :-
    t('limits([],A,B)', limits([],A1,B1), A1, B1),
    t('limits([slot(morning,1,2,4)],A,B)', limits([slot(morning,1,2,4)],A2,B2), A2, B2),
    t('limits([slot(morning,1,2,4),slot(evening,2,3,6)],A,B)',
      limits([slot(morning,1,2,4),slot(evening,2,3,6)],A3,B3), A3, B3),
    t('limits([slot(morning,1,5,2)],A,B)', limits([slot(morning,1,5,2)],A4,B4), A4, B4),
    % check against expected
    ( limits([],0,0),
      limits([slot(morning,1,2,4)],2,4),
      limits([slot(morning,1,2,4),slot(evening,2,3,6)],5,10),
      \+ limits([slot(morning,1,5,2)],_,_)
    -> writeln('PASS: all 4 match expected') ; writeln('FAIL: something didnt match') ),
    % make sure theres only one answer each time
    findall(A-B,limits([slot(morning,1,2,4),slot(evening,2,3,6)],A,B),L),
    length(L,N), format("answers for 2 slot query: ~w~n",[N]).
