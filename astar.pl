
edge(a,b,1).
edge(a,c,3).
edge(b,d,3).
edge(c,d,1).
edge(d,f,2).
edge(c,e,5).
edge(e,f,2).

h(a,5).
h(b,4).
h(c,2).
h(d,1).
h(e,2).
h(f,0).

astar(Start, Goal, Path, Cost) :-
    h(Start, H),
    F is H,
    astar_search([[Start, 0, F, [Start]]], Goal, RevPath, Cost),
    reverse(RevPath, Path).


astar_search([[Goal, G, _, Path]|_], Goal, Path, G) :-
    write("Goal found with cost: "), write(G), nl, !.

astar_search([[Node, G, _, Path]|Rest], Goal, FinalPath, Cost) :-
    findall(
        [Next, G1, F1, [Next|Path]],
        (
            edge(Node, Next, C),
            \+ member(Next, Path),    
            G1 is G + C,               
            h(Next, H),              
            F1 is G1 + H           
        ),
        Children
    ),
    append(Rest, Children, NewOpen),
    predsort(compare_f, NewOpen, SortedOpen), 
    astar_search(SortedOpen, Goal, FinalPath, Cost).

compare_f(Order, [_,_,F1,_], [_,_,F2,_]) :-
    compare(Order, F1, F2).