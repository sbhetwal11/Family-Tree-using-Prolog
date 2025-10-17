%  Facts 
male(john).
male(paul).
male(henry).
male(alex).
male(jack).

female(mary).
female(susan).
female(linda).
female(karen).
female(emma).

% parent(Parent, Child)
parent(john, paul).
parent(john, linda).
parent(mary, paul).
parent(mary, linda).

parent(paul, alex).
parent(paul, karen).
parent(susan, alex).
parent(susan, karen).

parent(linda, jack).
parent(henry, jack).
parent(linda, emma).
parent(henry, emma).

% ---- Derived Relationships ----

% Grandparent: X is grandparent of Y if X is parent of Z and Z is parent of Y
grandparent(X, Y) :-
    parent(X, Z),
    parent(Z, Y).

% Sibling: X and Y share the same parent and are not the same person
sibling(X, Y) :-
    parent(Z, X),
    parent(Z, Y),
    X \= Y.

% Cousin: X and Y are cousins if their parents are siblings
cousin(X, Y) :-
    parent(P1, X),
    parent(P2, Y),
    sibling(P1, P2),
    X \= Y.

% Child: Y is child of X if X is parent of Y
child(Y, X) :-
    parent(X, Y).

% ---- Recursive Rule ----
% Descendant: X is a descendant of Y if Y is parent of X,
% or Y is parent of Z and X is descendant of Z
descendant(X, Y) :-
    parent(Y, X).
descendant(X, Y) :-
    parent(Y, Z),
    descendant(X, Z).

% Find all children of a person
children_of(Person, Children) :-
    findall(Child, parent(Person, Child), Children).

% Find all siblings of a person
siblings_of(Person, Siblings) :-
    findall(Sibling, sibling(Person, Sibling), Siblings).
