edge(a,b).
edge(a,c).
edge(b,d).
edge(c,e).
edge(e,f).

path(G, G, [G|X], _, Depth, Depth) :-
    write("Goal found at depth: "), write(Depth), nl, !.

path(_, _, [], _, CurrDepth, MaxDepth) :-
    CurrDepth >= MaxDepth, !, fail.


path(X, G, [X|L], Visited, CurrDepth, MaxDepth) :-
    write("Current Node: "), write(X), nl,
    edge(X, Y),
    \+ member(Y, Visited),
    NewDepth is CurrDepth + 1,
    path(Y, G, L, [Y|Visited], NewDepth, MaxDepth).


dfId(Start, Goal, MaxDepth) :-
    path(Start, Goal, Path, [Start], 0, MaxDepth),
    write("Path: "), write(Path), nl.

dfId(Start, Goal, Depth) :-
    NewDepth is Depth + 1,
    dfId(Start, Goal, NewDepth).