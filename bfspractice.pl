edge(a,b).
edge(a,c).
edge(b,d).
edge(c,d).
edge(c,e).
edge(d,f).
edge(e,f).



bfshelper(Goal,[Goal|_],_) :- write(f), nl, write("The Goal Node found"),nl, !.
bfshelper(Goal,[Node|Rest],Visited) :- 
    write(Node) , nl,
    findall(Y,(edge(Node,Y),\+member(Y,Visited)),Children),
    append(Rest,Children,NewRest),
    append(Visited,Children,NewVisited),
    bfshelper(Goal,NewRest,NewVisited).

bfs(Start,Goal) :-
    bfshelper(Goal,[Start],[Start]).
