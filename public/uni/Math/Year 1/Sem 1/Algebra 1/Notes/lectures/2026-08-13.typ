// course: Algebra 1, lecture: 5, date: 2026-08-13
// Sources: Board work/2026-08-13.pdf and the Obsidian note "Algebra Lect 5.md".
#import "../style.typ": *

== Spans, subspaces and linear maps <sec:subspaces-rn>
#lecture(5)[Thursday 13 August 2026]

Let us collect what row reduction gives us. Row operations are reversible, and they take any matrix first to an REF and then to the RREF; the positions of the pivots do not change in the second pass. For a system $A x = b$:

- it is consistent exactly when the REF of $[A | b]$ has no pivot in the last column;
- if it is consistent, its solutions correspond to the assignments of values to the free variables, those of the columns of $A$ without a pivot;
- the REF expresses each pivot variable in terms of later variables, and the RREF expresses it in terms of the free variables alone.

=== Homogeneous systems

A system $A x = 0$ is called _homogeneous_. It is always consistent, since $x = 0$ is a solution, and its solutions have a particularly clean description.

#computation[A homogeneous system with four free variables][
Suppose the RREF of $[A | 0]$ is
$ mat(
  0, 1, a, 0, p, s, 0, 0, 0;
  0, 0, 0, 1, q, t, 0, 0, 0;
  0, 0, 0, 0, 0, 0, 1, 0, 0;
  0, 0, 0, 0, 0, 0, 0, 1, 0;
  augment: #8). $
The pivots are in columns $2, 4, 7, 8$, so the free variables are $x_1, x_3, x_5, x_6$, and the rows say $x_2 = -a x_3 - p x_5 - s x_6$, $x_4 = -q x_5 - t x_6$, $x_7 = x_8 = 0$. Collecting the terms of each free variable,
$ vec(x_1, x_2, x_3, x_4, x_5, x_6, x_7, x_8)
= x_1 vec(1, 0, 0, 0, 0, 0, 0, 0) + x_3 vec(0, -a, 1, 0, 0, 0, 0, 0) + x_5 vec(0, -p, 0, -q, 1, 0, 0, 0) + x_6 vec(0, -s, 0, -t, 0, 1, 0, 0). $
] <comp:homogeneous>

Each free variable contributes one vector, and that vector has a $1$ in its own slot and a $0$ in the slots of the other free variables. So none of the four vectors is a combination of the others: they will be called linearly independent in @sec:bases. Their number, the number of free variables, will be the dimension of the space of solutions, and the number of pivots will be the rank of $A$. Since every column either has a pivot or does not,
$ \#"pivots" + \#"free variables" = \#"columns". $
This is the computational form of the rank-nullity theorem, which we will meet again in @sec:row-col-rank and @sec:rank-nullity.

=== The words, in $RR^n$

Time to give the words we have been using a precise meaning.

#definition[
$RR^n$ is the set of columns $vec(a_1, dots.v, a_n)$ with $a_i in RR$, added and multiplied by scalars entry by entry. Its elements are called _vectors_, and $0 = (0, dots, 0)^T$.
]

#definition[
A _linear combination_ of $v_1, dots, v_k in RR^n$ is a vector $a_1 v_1 + dots.c + a_k v_k$ with $a_1, dots, a_k in RR$, the _weights_. The _span_ of a subset $S subset RR^n$ is the set of all linear combinations of finitely many vectors of $S$:
$ "span"(S) = {a_1 v_1 + dots.c + a_k v_k : k >= 0, thin v_i in S, thin a_i in RR}. $
] <def:span-rn>

By convention the empty sum is $0$, so $"span"(emptyset) = {0}$.

#definition[
A _subspace_ of $RR^n$ is a nonempty subset $W$ that is closed under addition and scalar multiplication: if $w_1, w_2 in W$ and $a in RR$, then $w_1 + w_2 in W$ and $a w_1 in W$.
] <def:subspace-rn>

A subspace contains $0$, since it contains some $w$ and then $0 = 0 dot w$. So "nonempty" may be replaced by "contains $0$", which is the version in most books.

#example[Subspaces of small spaces][
+ ${0}$ and $RR^n$ are subspaces of $RR^n$.
+ $RR^1$ has no subspaces other than these two: a subspace containing some $w != 0$ contains $a w$ for every $a$, which is all of $RR$.
+ A line through the origin, $RR v = {a v : a in RR}$ for a fixed $v != 0$, is a subspace of $RR^2$ or $RR^3$.
+ A plane ${a v + b w : a, b in RR}$, for fixed non-proportional $v, w$, is a subspace of $RR^3$.
]

#nonexample[
+ A line that misses the origin, such as ${(x, y) : y = 1}$, does not contain $0$.
+ The union of the two axes in $RR^2$ is closed under scalars, but $(1, 0) + (0, 1)$ is not in it.
+ The quadrant ${(x, y) : x, y >= 0}$ is closed under addition, but $(-1) dot (1, 0)$ is not in it.
]

=== Two ways to describe a subspace

Subspaces arise naturally in two ways, and the two are opposite to each other.

#proposition[
+ For any subset $S subset RR^n$, $"span"(S)$ is a subspace of $RR^n$.
+ For any $r times c$ matrix $A$, the set ${w in RR^c : A w = 0}$ of solutions of the homogeneous system is a subspace of $RR^c$.
] <prop:two-subspaces>

#proof[
(a) $0 in "span"(S)$ as the empty sum. The sum of two combinations of vectors of $S$ is again one (put the two lists together), and so is a multiple of one.

(b) $A 0 = 0$. If $A w_1 = 0 = A w_2$, then $A(w_1 + w_2) = A w_1 + A w_2 = 0$ and $A(a w_1) = a A w_1 = 0$.
]

Part (a) describes a subspace by _generators_, a parametrisation: here are some vectors, take all their combinations. Part (b) describes one by _equations_, constraints that the vectors must satisfy. Row reduction converts (b) into (a): in @comp:homogeneous the solution set of the equations $A x = 0$ came out as the span of four vectors. Converting (a) into (b) is also possible, and we will see how later.

=== Matrices as functions

The first slogan of @sec:overview was to think of an $r times c$ matrix as the function $f : RR^c -> RR^r$, $f(x) = A x$. This function has two properties, which follow from the rules for matrix products:
+ $f(v_1 + v_2) = f(v_1) + f(v_2)$;
+ $f(a v) = a f(v)$ for every scalar $a$.

#definition[
A function $f : RR^c -> RR^r$ with properties (a) and (b) is a _linear transformation_, or _linear map_.
]

Nothing is lost by thinking of matrices this way, since every linear map is given by a matrix. This is proved at the start of @sec:bases (@thm:linear-is-matrix): the matrix has columns $f(e_1), dots, f(e_c)$.

#question[
When is $x |-> A x$ injective? When is it surjective? Find conditions in terms of the solutions of a linear system, of the RREF of $A$, of the columns of $A$ and of the rows of $A$.
]

This question organises the next three lectures, and the answers are collected in @thm:table. One observation already helps with injectivity. Since $A x = A y$ exactly when $A(x - y) = 0$, the map $x |-> A x$ is injective if and only if $A x = 0$ has only the solution $x = 0$. Injectivity of a linear map needs to be checked only at $0$.

#exc[
  #exercise[Which of these subsets of $RR^3$ are subspaces? (i) ${x : x_1 + x_2 + x_3 = 0}$; (ii) ${x : x_1 x_2 = 0}$; (iii) ${x : x_1 = 2 x_2 = 3 x_3}$; (iv) ${x : x_1 + x_2 = 1}$.][(i) and (iii) are, being solution sets of homogeneous systems. (ii) is not closed under addition: $e_1 + e_2$. (iv) does not contain $0$.]
  #exercise[Write the plane $x_1 - 2 x_2 + x_3 = 0$ in $RR^3$ as a span, and the span of $(1, 1, 0)^T$ and $(0, 1, 1)^T$ as the solution set of one equation.][The first is $"span"((2, 1, 0)^T, (-1, 0, 1)^T)$, from the free variables $x_2, x_3$. For the second, $(x_1, x_2, x_3) = (a, a + b, b)$ exactly when $x_2 = x_1 + x_3$, so it is the plane $x_1 - x_2 + x_3 = 0$.]
  #exercise[Show that $f : RR^2 -> RR^2$, $f(x, y) = (x + 1, y)$, is not linear, and find a property of linear maps that it violates.][$f(0) = (1, 0) != 0$, while every linear map sends $0$ to $0$, since $f(0) = f(0 dot 0) = 0 f(0) = 0$.]
]
