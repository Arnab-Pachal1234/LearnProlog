edge(a,b).
edge(a,c).
edge(b,d).
edge(c,d).
edge(d,e).

bfs([X|Rest], Visited) :-
    write(X), nl,
    findall(Y, (edge(X,Y), \+ member(Y,Visited)), Children),
    append(Rest, Children, Queue),
    append(Visited, Children, NewVisited),
    bfs(Queue, NewVisited).

bfs([], _).