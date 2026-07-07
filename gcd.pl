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

mygcd(X,Y) :-
    gcd(X,Y,G),
    write("The GCD of "),write(X),write(" and "),write(Y),write(" is "),write(G),nl.