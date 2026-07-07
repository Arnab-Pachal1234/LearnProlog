
perm([],[]).

perm(L,[H|T]) :-
    select(H,L,R),
    perm(R,T).

printallperm(L) :-
    findall(P, perm(L,P), Perms),
    write("All permutations of the list are: "), write(Perms), nl.