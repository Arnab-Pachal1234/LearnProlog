edge(a,b).
edge(a,c).
edge(b,d).
edge(c,d).

dfs(G,G,_) :-
   write(G),nl,write('Goal Node Found'),nl,!.
    

dfs(X,G,Visited) :-
    write(X),nl,
    edge(X,Y),
    \+ member(Y,Visited),
    dfs(Y,G,(Visited | Y)).

printdfs(X,G) :-
    dfs(X,G,[X]),   % initialize visited
    write('DFS completed'), nl.