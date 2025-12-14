
%%%%%%%%%%%%%%%%%%%%%%%%%%%%
% Peano arithmetic formalism
%%%%%%%%%%%%%%%%%%%%%%%%%%%%

is_number(0).
is_number(s(X)) :- is_number(X).

add(0, N, N) :- is_number(N).
add(s(N), M, s(Y)) :- add(N, M, Y).

mul(0, N, 0) :- is_number(N).
mul(s(N), M, Y) :-
  mul(N, M, YY),
  add(M, YY, Y).

%%%%%%%%%%%%%%%%%%%%%%
% Your code goes here:
%%%%%%%%%%%%%%%%%%%%%%
div(X, Y, Z, R) :-
  is_number(X), is_number(Y),
  Y \= 0,
  div_(X, Y, Z, R).

div_(X, Y, 0, X) :-
  lt(X, Y), !.

div_(X, Y, s(Z), R) :-
  sub(X, Y, X1),
  div_(X1, Y, Z, R).

sub(X, 0, X).
sub(s(X), s(Y), Z) :-
  sub(X, Y, Z).

% lt(A,B) means A < B
lt(0, s(_)).
lt(s(A), s(B)) :-
  lt(A, B).

