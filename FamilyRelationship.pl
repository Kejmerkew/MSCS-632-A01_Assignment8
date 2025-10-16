% FamilyRelationship.pl
% Facts: parent(Parent, Child). male(Name). female(Name).

% -----------------------
% Facts
% -----------------------
parent(john, mary).
parent(john, mark).
parent(susan, mary).
parent(susan, mark).

parent(mary, alice).
parent(mary, bob).
parent(david, alice).
parent(david, bob).

parent(mark, chris).
parent(mark, carla).
parent(linda, chris).
parent(linda, carla).

parent(helen, david).
parent(paul, david).

parent(anne, susan).
parent(george, susan).

% sexes
male(john).
male(mark).
male(david).
male(bob).
male(chris).
male(george).
male(paul).

female(susan).
female(mary).
female(alice).
female(carla).
female(linda).
female(helen).
female(anne).

% -----------------------
% Derived relationships (rules)
% -----------------------

% child(Child, Parent) is just the inverse of parent
child(C, P) :- parent(P, C).

% grandparent(GP, GC): GP is grandparent of GC if GP is parent of P and P is parent of GC
grandparent(GP, GC) :-
    parent(GP, P),
    parent(P, GC).

% sibling(X, Y): X and Y share at least one parent and are not the same person
sibling(X, Y) :-
    parent(P, X),
    parent(P, Y),
    X \= Y.

% full_sibling: both share same two parents (optional)
full_sibling(X, Y) :-
    parent(P1, X), parent(P2, X),
    parent(P1, Y), parent(P2, Y),
    P1 \= P2,
    X \= Y.

% aunt_or_uncle(A, N): A is sibling of parent of N
aunt_or_uncle(A, N) :-
    parent(P, N),
    sibling(A, P).

% cousin(X, Y): X and Y are cousins if their parents are siblings
cousin(X, Y) :-
    parent(PX, X),
    parent(PY, Y),
    sibling(PX, PY),
    PX \= PY,
    X \= Y.

% ancestor(Ancestor, Descendant): recursive definition
ancestor(A, D) :-
    parent(A, D).
ancestor(A, D) :-
    parent(A, X),
    ancestor(X, D).

% descendant is inverse of ancestor
descendant(D, A) :-
    ancestor(A, D).

% male/female predicates already provided as facts
% Optional helpers: list children, siblings, cousins, descendants, etc.

% children(Parent, ChildrenList)
children(P, Children) :-
    findall(C, parent(P, C), Children).

% siblings_list(Person, Siblings)
siblings_list(Person, Siblings) :-
    findall(S, (sibling(Person, S)), Sibs),
    sort(Sibs, Siblings).    % remove duplicates and sort

% cousins_list(Person, Cousins)
cousins_list(Person, Cousins) :-
    findall(C, (cousin(Person, C)), Cs),
    sort(Cs, Cousins).

% descendants_list(Person, Descendants)
descendants_list(Person, Descendants) :-
    findall(D, descendant(D, Person), Ds),
    sort(Ds, Descendants).

% grandparents_list(Person, Grandparents)
grandparents_list(Person, Grandparents) :-
    findall(G, grandparent(G, Person), Gs),
    sort(Gs, Grandparents).
