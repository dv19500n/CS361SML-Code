likes(john,mary).
likes(mary,sue).
likes(mary, tom).
likes(mary, _).
likes(tom,_).
likes(john,_).

f(0,1).
f(X,5) :- X>0.
g(X,Y) :- Y is 2*X.

speaks(allen,russian).
speaks(bob,english).
speaks(mary,russian).
speaks(clare,english).
talkswith(Person1, Person2) :- speaks(Person1,L),
speaks(Person2,L), Person1 \= Person2.

factorial(0,1).
factorial(N, Result) :- N>0, M is N-1,
factorial(M, SubResult), Result is N*SubResult.

fib(0,1).
fib(1,1).
fib(N,R) :- N>1, N1 is N-1, N2 is N-2, fib(N1,R1),
fib(N2,R2), R is R1+R2.

append([],X,X).
append([H|T],Y,[H|Z]) :- append(T,Y,Z).
:- initialization((
    (talkswith(bob,allen) ->writeln('talkswith(bob,allen): true');writeln('talkswith(bob, allen): false')),
    forall(talkswith(Who,allen), format('Who talks with allen: ~w~n', [Who])),
    (talkswith(mary,allen) ->writeln('talkswith(mary,allen): true');writeln('talkswith(mary, allen): false')),
    (talkswith(clare,mary) ->writeln('talkswith(clare,mary): true');writeln('talkswith(clare, mary): false')),
    factorial(5,F5), format('factorial(5)= ~w~n', [F5]),
    factorial(3,F3), format('factorial(3)= ~w~n', [F3]),
    factorial(2,F2), format('factorial(2)= ~w~n', [F2]),
    fib(6, Fib6), format('fib(6) = ~w~n', [Fib6]),
    fib(3, Fib3), format('fib(3) = ~w~n', [Fib3]),
    fib(8, Fib8), format('fib(8) = ~w~n', [Fib8]),
    append([1, 2], [3, 4], App), format('append([1, 2], [3, 4]) = ~w~n', [App]),
    append([2, 7], [8, 5, 7], App2), format('append([2, 7], [8, 5, 7]) = ~w~n', [App2]),
    append([1, 1, 2, 7], [4], App3), format('append([1, 1, 2, 7], [4]) = ~w~n', [App3])
), now).