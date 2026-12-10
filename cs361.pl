likes(john,mary).
likes(mary,sue).
likes(mary, tom).
likes(mary, X).
likes(tom,X).
likes(john,X).
f(x)= if x=0 then 1 else 5
f(0,1).
f(X,5) :- X>0.
g(x) =2*x
g(X<Y) :- Y is 2*X.
speaks(allen,russian).
speaks(bob,english).
speaks(mary,russian).
speaks(mary,english).
talkswith(Person1, Person2) :- speaks(Person1,L),
speaks(Person2,L), Person1 \= Person2.
fact(n)=if n=0 then 1 else n*fact(n-1)
factorial(0,1).
factorial(N, Result) :- N>0, M is N-1,
factorial(M, SubResult), Result is N*SubResult.
fib(0,1).
fib(1,1).
fib(N,R) :- N>1, N1 is N-1, N2 is N-2, fib(N1,R1),
fib(N2,R2), R is R1+R2.
talkswith(bob,allen).
talkswith(Who,allen).
append([],X,X).
append([H|T],Y,[H|Z]) :- append1(T,Y,Z).
