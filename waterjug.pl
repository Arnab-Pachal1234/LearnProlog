
cap_a(4).
cap_b(3).

goal((2, _)).
goal((_,2)).

move((X,Y), (4,Y)) :- X < 4.

move((X,Y), (X,3)) :- Y < 3.

move((X,Y), (0,Y)) :- X > 0.

move((X,Y), (X,0)) :- Y > 0.

move((X,Y), (X1,Y1)) :-
    X > 0, Y < 3,
    T is min(X, 3-Y),
    X1 is X - T,
    Y1 is Y + T.

move((X,Y), (X1,Y1)) :-
    Y > 0, X < 4,
    T is min(Y, 4-X),
    X1 is X + T,
    Y1 is Y - T.

path(State, Visited, Step) :-
    goal(State),
    write("Goal reached: "), write(State), nl,
    write("The current step is : "),write(Step),nl.

path(State, Visited,Step) :-
    move(State, Next),
    \+ member(Next, Visited),
    write("Current State: "), write(Next), nl,
    Step1 is Step+1,
    path(Next, [Next|Visited],Step1).

solve :-
    path((0,0), [(0,0)],0).