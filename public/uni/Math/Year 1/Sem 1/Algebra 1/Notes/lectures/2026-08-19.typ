// course: Algebra 1, lecture: 7, date: 2026-08-19
// Source: Board work/2026-08-19.pdf. The exercises on the first board are placed
// after the definition they are about.
#import "../style.typ": *

== Vector spaces <sec:vector-spaces>
#lecture(7)[Wednesday 19 August 2026]

So far everything has happened in $RR^n$ and its subspaces. But the same words make sense for many other objects. Polynomials can be added and multiplied by numbers, and so can matrices of a fixed size, functions on an interval, or sequences; and in each case "linear combination", "span" and "independence" mean something. Instead of redoing the theory each time, we list the properties of addition and scalar multiplication that the theory uses, and call anything with these properties a vector space.

The lecturer called this "centipede mathematics": many small legs (the axioms), none interesting in itself, and the animal moves only once all of them are in place. The advice was to keep $RR^n$, its subspaces and matrices in mind and not to worry about the abstraction. We will see in @sec:coordinates that for finite dimensional spaces nothing is lost by doing so: every such space is a copy of some $RR^n$.

=== The axioms

#definition[
A _vector space over $RR$_ is a set $V$, whose elements are called _vectors_, with two operations:
- _addition_ $V times V -> V$, $(v, w) |-> v + w$, such that
  + $u + (v + w) = (u + v) + w$ (associativity);
  + there is a vector $0$ with $0 + v = v = v + 0$ (a neutral element);
  + each $v$ has a vector $-v$ with $v + (-v) = 0 = (-v) + v$ (inverses);
  + $v + w = w + v$ (commutativity);
- _scalar multiplication_ $RR times V -> V$, $(c, v) |-> c v$, such that for all $b, c in RR$ and $v, w in V$,
  $ c(v + w) = c v + c w, quad (b + c) v = b v + c v, quad (b c) v = b (c v), quad 1 v = v. $
] <def:vector-space>

Axioms (a) to (c) say that $(V, +)$ is a _group_, and with (d) an _abelian group_. A vector space is never empty, since it contains $0$. Nothing in the axioms uses more about $RR$ than its arithmetic, so we may replace $RR$ by $QQ$, $CC$ or the integers modulo a prime, and everything we prove will hold there too; @sec:fields says exactly which number systems are allowed.

What can we deduce from the axioms alone? The things we would expect, but they need proofs, since the axioms are all we are allowed to use.

#proposition[
In any vector space $V$:
+ the zero vector is unique;
+ each vector has only one additive inverse;
+ $c 0 = 0$ for every scalar $c$;
+ $0 v = 0$ for every $v in V$;
+ $(-1) v = -v$ for every $v in V$.
] <prop:axioms-consequences>

#proof[
(a) If $0$ and $0'$ are both neutral, then $0 = 0 + 0' = 0'$.

(b) If $w$ and $w'$ are both inverses of $v$, then $w = w + (v + w') = (w + v) + w' = w'$.

(c) $c 0 = c(0 + 0) = c 0 + c 0$. Adding $-(c 0)$ to both sides gives $0 = c 0$.

(d) $0 v = (0 + 0) v = 0 v + 0 v$, and again we add $-(0 v)$.

(e) $v + (-1) v = 1 v + (-1) v = (1 + (-1)) v = 0 v = 0$ by (d), so $(-1) v$ is an inverse of $v$, and by (b) it is _the_ inverse.
]

=== Examples

#example[Vector spaces][
+ $RR^n$, with the operations entry by entry.
+ The $r times c$ matrices, for fixed $r$ and $c$.
+ $RR^omega$, the set of all sequences $(a_0, a_1, a_2, dots)$ of real numbers, added and scaled term by term.
+ The polynomials $a x^2 + b x + c$ of degree at most $2$, added and scaled as polynomials.
+ For any set $S$, the set of all functions $f : S -> RR$, with $(f + g)(s) = f(s) + g(s)$ and $(c f)(s) = c f(s)$.
] <ex:vector-spaces>

The last example contains the first three. A function on $S = {1, dots, n}$ is a list of $n$ numbers, so it is a vector of $RR^n$; a function on $S = NN$ is a sequence; and a function on $S = {1, dots, r} times {1, dots, c}$ is an $r times c$ matrix. The axioms hold in this example because they hold in $RR$, one point $s$ at a time.

=== Linear maps and subspaces

The definitions of @sec:subspaces-rn carry over word for word.

#definition[
A map $f : V -> W$ between vector spaces is _linear_ if $f(v_1 + v_2) = f(v_1) + f(v_2)$ and $f(c v) = c f(v)$ for all vectors and scalars.
]

#definition[
A _subspace_ of a vector space $V$ is a subset $W$ that is a vector space under the same operations as $V$.
] <def:subspace>

To check that $W$ is a subspace, it is enough to check that $W$ is nonempty and closed under addition and scalar multiplication, as in $RR^n$. Indeed associativity, commutativity and the four scalar axioms hold in $W$ because they hold in $V$. If $w in W$, then $0 = 0 w$ and $-w = (-1) w$ are in $W$ by @prop:axioms-consequences, so the neutral element and the inverses are in $W$ as well.

#example[Subspaces][
+ If $f : V -> W$ is linear, then $ker f = {v : f(v) = 0}$ is a subspace of $V$ and $"im" f = {f(v) : v in V}$ is a subspace of $W$. The proofs are those of @def:ker-im.
+ The sequences with only finitely many nonzero terms form a subspace $RR^infinity$ of $RR^omega$.
+ The polynomials of degree at most $1$ form a subspace of the polynomials of degree at most $2$.
+ The continuous functions $[0, 1] -> RR$ form a subspace of all functions $[0, 1] -> RR$.
]

The other words of @sec:bases also carry over unchanged to a subset $S$ of a vector space $V$: linear combinations of vectors of $S$, $"span"(S)$ (a subspace of $V$), linear dependence and independence, and a _basis_ of $V$, a linearly independent subset that spans $V$. By @prop:basis-indep-span, $B$ is a basis exactly when every vector of $V$ is a combination of vectors of $B$ in exactly one way.

#definition[
A vector space $V$ is _finite dimensional_ if it is spanned by some finite set.
]

#theorem[
Every finite dimensional vector space has a basis, and any two bases have the same, finite, number of elements.
] <thm:basis-claim>

This is proved in @sec:dimension (@cor:dimension). The existence half is already within reach. Start from a finite spanning set and remove vectors that lie in the span of the others, one at a time, as in @prop:min-max-basis(a). Each removal keeps the span, and the process stops because the set is finite; it stops at a minimal spanning set, which is a basis. That two bases have the same size is the substance of the theorem.

#remark[
$RR^infinity$ is not finite dimensional, but it has a basis: the sequences $e_1, e_2, dots$ with a single $1$. Every sequence with finitely many nonzero terms is a finite combination of them, in one way. $RR^omega$ also has a basis, but nobody can write one down: its existence is proved with Zorn's lemma, and the statement that every vector space has a basis is equivalent to the axiom of choice. We will only need finite dimensional spaces.
]

#exc[
  #exercise[Show that in a vector space, $c v = 0$ implies $c = 0$ or $v = 0$.][If $c != 0$, then $v = 1 v = (c^(-1) c) v = c^(-1) (c v) = c^(-1) 0 = 0$, using @prop:axioms-consequences(c).]
  #exercise[Which of these are subspaces of the space of functions $RR -> RR$? (i) the functions with $f(0) = 0$; (ii) those with $f(0) = 1$; (iii) the even functions; (iv) the functions with $|f(x)| <= 1$ for all $x$.][(i) and (iii) are; (ii) does not contain $0$; (iv) is not closed under multiplication by $2$.]
  #exercise[Let $V = RR_(>0)$ with "addition" $x plus.o y = x y$ and "scalar multiplication" $c dot.o x = x^c$. Show that $V$ is a vector space. What is its zero vector? Find a linear bijection $RR -> V$.][Every axiom is a law of exponents, for instance $c dot.o (x plus.o y) = (x y)^c = x^c y^c$. The zero vector is $1$, and $-x = 1\/x$. The map $t |-> e^t$ is linear, $e^(s + t) = e^s e^t$ and $e^(c t) = (e^t)^c$, and bijective with inverse $log$.]
]
