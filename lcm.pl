gcd(0,Y,Y).
gcd(X,0,X).
gcd(X,X,X).

gcd(X,Y,G) :-
    X > 0,
    Y > 0,
    X > Y,
    X1 is X-Y,
    gcd(X1,Y,G).

gcd(X,Y,G) :-
    X > 0,
    Y > 0,
    Y > X,
    Y1 is Y-X,
    gcd(X,Y1,G).

lcm(X,Y,G,L) :-
    L is (X*Y)/G.
    
mylcm(X,Y) :-
    gcd(X,Y,G),
    lcm(X,Y,G,L),
    write("The LCM of "),write(X),write(" and "),write(Y),write(" is "),write(L),nl.