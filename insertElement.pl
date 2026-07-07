#insert  elemeent at the front of the list 

insertFront(X,L,[X|L]).

insertBack(X,[],[X]).
insertBack(X,[H|T],[H|NewT]) :-
    insertBack(X,T,NewT).


printinsert(X,L) :-
    insertFront(X,L,NewList),
    insertBack(X,L,NewList2),
    write("The new list after inserting "),write(X),write(" is: "),write(NewList),nl,
    write("The new list after inserting "),write(X),write(" at the back is: "),write(NewList2),nl.