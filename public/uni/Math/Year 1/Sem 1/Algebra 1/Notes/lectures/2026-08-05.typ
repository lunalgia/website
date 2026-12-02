// course: Algebra 1, lecture: 1, date: 2026-08-05
// Sources: Board work/2026-08-05.pdf; the matrix units are from the Obsidian
// note "Algebra Lect 2.md" (there are no photos of that part of the board).
#import "../style.typ": *

== What the course is about <sec:overview>
#lecture(1)[Wednesday 5 August 2026]

The first lecture was a map of the whole course. It is worth reading again at the end of the semester, when every word on it has a meaning. The course was organised into "levels", each built on the one before, and each level was described by its _players_ (the objects), its _questions_ and its _answers_.

#para[Level 0A: solving linear equations.] The players are vectors in $RR^n$, written as columns, and matrices. An $r times c$ matrix $A$ is to be thought of as a function
$ RR^c -> RR^r, quad x |-> A x, $
which eats a vector with $c$ entries and returns one with $r$ entries. The questions are about the system $A x = b$: how big is its set of solutions, how do we find it, and can we describe it conceptually, so that it has some structure we can name? The answers are row reduction and pivots, and the description of the general solution as a _translate_: if $p$ is one solution of $A x = b$, then every solution is $p + h$ with $A h = 0$, and conversely.

The level also asks how properties of the function $x |-> A x$ show up elsewhere. What does it mean for the solutions of the system, for the rows of $A$, for the columns of $A$ and for the row reduced form of $A$ that the function is injective, or surjective? Three slogans were offered.

- _Think geometrically._
- $A x$ is a linear combination of the columns of $A$, with weights the entries of $x$.
- Row operations are reversible and do not change the set of solutions. Each of them is left multiplication by an invertible matrix, and they change neither the row space nor the linear relations among the columns.

#para[Level 0B: abstract vector spaces.] The words are linear combination, span, independence and basis. The players are linear maps between vector spaces, and their description by matrices _once bases have been chosen_. The questions: how do two bases of the same space talk to each other, and what is the structure of a linear map? The answers are the invariance of dimension, the formulas for a change of basis (for a vector space and for a linear map), the rank-nullity theorem, and the equality of row rank and column rank.

Choosing a basis in order to turn a linear map into a matrix was called an act of "violence", since nothing in the map tells us which basis to choose; the change of basis formulas are the "penitence", because they say exactly how the matrix changes when another choice is made. The slogans of this level: geometry continues, and the fibres of a linear map are all alike. (The fibres of $f : V -> W$ are the sets $f^(-1)(w)$. We will see that each nonempty fibre is a translate of $ker f$, which is the abstract form of "the general solution is a translate".)

#para[Level 1: eigenanalysis.] Understanding a single operator $T : V -> V$ by finding a basis in which its matrix is as simple as possible.

#para[Level 2: length and perpendicularity.] Over $RR$ and over $CC$: first the dot product, then inner products in general. The summit of the course is the spectral theorem.

=== Matrix units

Before any of this we need to be able to multiply matrices with confidence, and there is a way of seeing the product that makes many later proofs short. Every matrix is a combination of matrices with a single nonzero entry.

#definition[
For fixed sizes, the _matrix unit_ $E_(i j)$ is the matrix with $1$ in row $i$ and column $j$ and $0$ everywhere else.
] <def:matrix-unit>

A matrix $A$ with entries $A_(i j)$ is then
$ A = sum_(i, j) A_(i j) E_(i j), $
which only says that $A$ has the entry $A_(i j)$ in position $(i, j)$. Since matrix multiplication distributes over sums and commutes with scalars, to understand the product $A B$ it is enough to understand the products of matrix units. These are easy to compute: the only nonzero entry of $E_(i j) E_(k l)$ comes from row $i$ of $E_(i j)$, whose only nonzero entry is in column $j$, meeting column $l$ of $E_(k l)$, whose only nonzero entry is in row $k$. So
$ E_(i j) E_(k l) = delta_(j k) E_(i l), quad "where" delta_(j k) = cases(1 quad & "if" j = k, 0 & "otherwise"). $

#caution[
The indices of $E_(i j)$ say where the nonzero entry is, not how big the matrix is. In $E_(i j) E_(k l)$ the first factor has the size of $A$ and the second the size of $B$, so the formula is used only when the product $A B$ is defined, that is, when $A$ is $p times q$ and $B$ is $q times r$.
]

Let us check that the units give the usual rule for the product. Expanding both factors,
$ A B = (sum_(i, j) A_(i j) E_(i j)) (sum_(k, l) B_(k l) E_(k l)) = sum_(i, j, k, l) A_(i j) B_(k l) delta_(j k) E_(i l) = sum_(i, l) (sum_j A_(i j) B_(j l)) E_(i l), $
so $(A B)_(i l) = sum_j A_(i j) B_(j l)$. This is the rule "row $i$ of $A$ times column $l$ of $B$".

=== Linear equations

#definition[
A _linear equation_ in the $n$ variables $x_1, dots, x_n$ is an equation
$ a_1 x_1 + a_2 x_2 + dots.c + a_n x_n = b $
with $a_1, dots, a_n, b in RR$.
]

A single equation is easy to solve. In
$ 2 x_1 - 3 x_2 + 0 x_3 + x_4 = 5 $
we may choose $x_1, x_2, x_3$ as we please, and then $x_4 = 5 - 2 x_1 + 3 x_2$ is forced. So the solutions are the vectors
$ vec(x_1, x_2, x_3, 5 - 2 x_1 + 3 x_2), quad x_1, x_2, x_3 in RR, $
and we have three "degrees of freedom" in writing one down. We would like to say that the set of solutions is $3$-dimensional. It is not a subspace, since it does not contain $0$, but it is a translate of the $3$-dimensional set of solutions of $2 x_1 - 3 x_2 + x_4 = 0$: this is the slogan of Level 0A, and it will take a few lectures to make "dimension" precise.

The interesting problem is to solve several equations _at once_. A system of $r$ linear equations in $c$ variables,
$ a_11 x_1 + dots.c + a_(1 c) x_c & = b_1, \
a_21 x_1 + dots.c + a_(2 c) x_c & = b_2, \
& dots.v \
a_(r 1) x_1 + dots.c + a_(r c) x_c & = b_r, $
is the same thing as one matrix equation,
$ mat(a_11, dots.c, a_(1 c); dots.v, , dots.v; a_(r 1), dots.c, a_(r c)) vec(x_1, dots.v, x_c) = vec(b_1, dots.v, b_r), $
since the $i$-th entry of the product on the left is the left side of the $i$-th equation. We write it $A x = b$. To solve the system is to find _all_ $x$ with $A x = b$; by the first slogan, it is to find all ways of writing $b$ as a combination of the columns of $A$.
