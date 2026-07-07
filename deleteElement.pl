
deleteElement(X,[],[]).


deleteElement(X,[H|T],[H|NewT]) :-
    H \= X,
    deleteElement(X,T,NewT).

deleteElement(X,[H|T],NewT) :-
    H = X,
    deleteElement(X,T,NewT).

printdelete(X,L) :-
    deleteElement(X,L,NewList),
    write("The new list after deleting "),write(X),write(" is: "),write(NewList),nl.    