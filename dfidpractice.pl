edge(a,b).
edge(a,c).
edge(b,d).
edge(c,d).
edge(c,e).
edge(d,f).
edge(e,f).

finaldfs(G,G,_,Depth) :-
    write(G), nl,
    write("The Goal Found! Remaining depth: "), write(Depth), nl, !.

finaldfs(X,G,Visited,Depth) :-
    Depth > 0,
    write(X), nl,
    edge(X,Y),
    \+ member(Y,Visited),
    Depth1 is Depth-1,
    finaldfs(Y,G,[Y|Visited],Depth1).

dfid(X,G) :- 
    dfidhelper(X,G,0).

dfidhelper(X,G,Depth) :-
    write("-----------------------"), nl,
    write("Current Depth is :- "), write(Depth), nl,
    finaldfs(X,G,[X],Depth), !.

dfidhelper(X,G,Depth) :-
    Depth1 is Depth+1,
    dfidhelper(X,G,Depth1).