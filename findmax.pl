findmax([X], X).

findmax([H|T], Max) :- 
    findmax(T, Max1),(
    (H > Max1,
    Max is H);
    (H =< Max1,
    Max is Max1)).

printmax(L) :-
    findmax(L, Max),
    write("The maximum element in the list is: "), write(Max), nl.