edge(a,b).
edge(a,c).
edge(b,d).
edge(c,d).
edge(c,e).
edge(d,f).
edge(e,f).

dfs(X,G) :-
    dfshelper(X,G,[X]),!.

dfshelper(G,G,_) :-
    write(G), nl, !.

dfshelper(X,G,Visited) :- 
    write(X), nl,
    edge(X,Y),
    \+ member(Y,Visited),
    dfshelper(Y,G,[Y|Visited]).