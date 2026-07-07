fact(0,1).
fact(N,F) :-
    N > 0,
    N1 is N - 1,
    fact(N1,F1),
    F is N * F1.

factorial(N) :-
   fact(N,F),
   write("The factorial of "),write(N),write(" is "),write(F),nl. 