fibo(0,1).
fibo(1,1).
fibo(N,F) :-
    N>1 ,
    N1 is N-1,
    fibo(N1,F1),
    N2 is N-2,
    fibo(N2,F2),
    F is F1 + F2.
    
fibonacci(N) :-
    fibo(N,F),write("The Fibonacci of "),write(N),write(" is "),write(F),nl.
