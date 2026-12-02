// course: Algebra 1, lecture: 28, date: 2026-10-20
// Source: Board work/2026-10-20.pdf. Board 3 (Gram-Schmidt) was the right half
// of the room, written after board 4; the items are in the order of their numbers.
#import "../style.typ": *

== The Gram-Schmidt process <sec:gram-schmidt>
#lecture(28)[Tuesday 20 October 2026]

Recall that a Euclidean space is a finite dimensional real vector space with an inner product: a function $⟨v, w⟩$ that is bilinear, symmetric and positive definite. The main examples are $RR^n$ with the dot product and its subspaces. We have norms $||v|| = sqrt(⟨v, v⟩)$, orthogonality, and orthonormal bases, in which $v = sum_i ⟨e_i, v⟩ e_i$. Two facts will be used constantly:
- _Pythagoras._ If $v perp w$, then $||v + w||^2 = ||v||^2 + ||w||^2$. Indeed $||v + w||^2 = ||v||^2 + 2 ⟨v, w⟩ + ||w||^2$.
- For every subspace $W$, $V = W plus.o W^perp$ (@thm:orth-complement). For any subset $S$, $S^perp$ means the set of vectors orthogonal to every element of $S$.

Today we make the second fact explicit, with formulas.

=== Projection onto a line

Let $v != 0$. The orthogonal projection onto the line $RR v$ sends $u$ to its "component along $v$", the vector $lambda v$ for which $u - lambda v$ is orthogonal to $v$. The condition $⟨v, u - lambda v⟩ = 0$ gives $lambda = ⟨v, u⟩ \/ ||v||^2$, so
$ u = underbrace((⟨v, u⟩)/(||v||^2) v, "component along" v) + underbrace((u - (⟨v, u⟩)/(||v||^2) v), "component orthogonal to" v). $
In a picture, $u$ is the hypotenuse of a right triangle whose legs are the two components. Everything today comes from this formula and Pythagoras.

#proof[Cauchy-Schwarz again][
Let $v != 0$. By Pythagoras the hypotenuse is at least as long as a leg:
$ ||u||^2 >= ||(⟨v, u⟩)/(||v||^2) v||^2 = (⟨v, u⟩^2)/(||v||^4) ||v||^2 = (⟨v, u⟩^2)/(||v||^2), $
so $⟨v, u⟩^2 <= ||u||^2 ||v||^2$, with equality exactly when the orthogonal component is $0$, that is, $u in RR v$.
]

There is also a proof by brute force: in an orthonormal basis, $⟨v, u⟩ = sum v_i u_i$, and the inequality for these sums follows from Lagrange's identity
$ (sum v_i^2)(sum u_i^2) - (sum v_i u_i)^2 = sum_(i < j) (v_i u_j - v_j u_i)^2 >= 0. $

#proposition[Triangle inequality][
$||u + v|| <= ||u|| + ||v||$, with equality exactly when one of $u, v$ is a nonnegative multiple of the other.
] <prop:triangle>

#proof[
$ ||u + v||^2 = ||u||^2 + ||v||^2 + 2 ⟨u, v⟩ <= ||u||^2 + ||v||^2 + 2 ||u|| ||v|| = (||u|| + ||v||)^2 $
by Cauchy-Schwarz. Equality needs $⟨u, v⟩ = ||u|| ||v||$, which by the equality case of Cauchy-Schwarz means that $u, v$ are dependent, and then the sign of the inner product shows that the multiple is nonnegative.
]

The board also asked for the coefficient in the _parallelogram law_, $||u + v||^2 + ||u - v||^2 = 2 ||u||^2 + 2 ||v||^2$. Expanding both squares, the cross terms $plus.minus 2 ⟨u, v⟩$ cancel. Geometrically: the squares of the diagonals of a parallelogram add up to the squares of its four sides.

=== The Gram-Schmidt process

Given any basis $v_1, dots, v_n$ of $V$, we want an orthonormal basis. The idea is to take the $v$'s one at a time and remove from each its components along the vectors already constructed.

#theorem[Gram-Schmidt][
Let $v_1, dots, v_n$ be a basis of $V$. Define
$ e_1 & = v_1 / (||v_1||), \
e_(k + 1) & = (v_(k + 1) - sum_(i = 1)^k ⟨e_i, v_(k + 1)⟩ e_i) / (||v_(k + 1) - sum_(i = 1)^k ⟨e_i, v_(k + 1)⟩ e_i||), quad k = 1, dots, n - 1. $
Then $e_1, dots, e_n$ is an orthonormal basis of $V$, and for each $k$,
$ "span"(e_1, dots, e_k) = "span"(v_1, dots, v_k). $
] <thm:gram-schmidt>

Written out, the first steps are
$ e_2 = (v_2 - ⟨e_1, v_2⟩ e_1)/(||dots.c||), quad e_3 = (v_3 - ⟨e_1, v_3⟩ e_1 - ⟨e_2, v_3⟩ e_2)/(||dots.c||). $

#proof[
By induction on $k$ we show that $e_1, dots, e_k$ are orthonormal and span $"span"(v_1, dots, v_k)$. For $k = 1$ this is clear. Suppose it holds for $k$, and let
$ u = v_(k + 1) - sum_(i = 1)^k ⟨e_i, v_(k + 1)⟩ e_i. $
The vector $u$ is $v_(k + 1)$ minus its components along the lines $RR e_1, dots, RR e_k$ (the formula for the projection onto a line, with $||e_i|| = 1$). It is not $0$, since otherwise $v_(k + 1)$ would lie in $"span"(e_1, dots, e_k) = "span"(v_1, dots, v_k)$, contradicting the independence of the $v$'s. So $e_(k + 1) = u \/ ||u||$ has norm $1$. It is orthogonal to each $e_j$, $j <= k$:
$ ⟨e_j, u⟩ = ⟨e_j, v_(k + 1)⟩ - sum_i ⟨e_i, v_(k + 1)⟩ ⟨e_j, e_i⟩ = ⟨e_j, v_(k + 1)⟩ - ⟨e_j, v_(k + 1)⟩ = 0. $
Finally $e_(k + 1)$ is a combination of $v_(k + 1)$ and $e_1, dots, e_k$, so it lies in $"span"(v_1, dots, v_(k + 1))$; and $v_(k + 1) = ||u|| e_(k + 1) + sum_i ⟨e_i, v_(k + 1)⟩ e_i$ lies in $"span"(e_1, dots, e_(k + 1))$. So the two spans are equal.
]

#computation[Gram-Schmidt in $RR^3$][
Let $v_1 = (1, 1, 0)^T$, $v_2 = (1, 0, 1)^T$, $v_3 = (0, 1, 1)^T$. Then $e_1 = (1, 1, 0)^T \/ sqrt(2)$. Next, $⟨e_1, v_2⟩ = 1\/sqrt(2)$, so
$ v_2 - ⟨e_1, v_2⟩ e_1 = (1, 0, 1)^T - 1/2 (1, 1, 0)^T = (1\/2, -1\/2, 1)^T, quad e_2 = (1, -1, 2)^T \/ sqrt(6). $
Finally $⟨e_1, v_3⟩ = 1 \/ sqrt(2)$ and $⟨e_2, v_3⟩ = 1 \/ sqrt(6)$, so
$ v_3 - 1/2 (1, 1, 0)^T - 1/6 (1, -1, 2)^T = (-2\/3, 2\/3, 2\/3)^T, quad e_3 = (-1, 1, 1)^T \/ sqrt(3). $

_Check._ $(1, 1, 0) dot (1, -1, 2) = 0$, $(1, 1, 0) dot (-1, 1, 1) = 0$, $(1, -1, 2) dot (-1, 1, 1) = 0$.
]

Since $"span"(e_1, dots, e_k) = "span"(v_1, dots, v_k)$ for every $k$, each $v_k$ is a combination of $e_1, dots, e_k$ and each $e_k$ a combination of $v_1, dots, v_k$. So the change of basis matrix between the two bases, in either direction, is upper triangular. This has a useful consequence.

#corollary[
If an operator $T$ on a Euclidean space has an upper triangular matrix in some basis, then it has an upper triangular matrix in some orthonormal basis.
] <cor:schur>

#proof[
Let $M$ be the upper triangular matrix of $T$ in the basis $v_1, dots, v_n$, and let $P$ be the change of basis matrix to the Gram-Schmidt basis $e_1, dots, e_n$. The matrix of $T$ in the $e$'s is $P^(-1) M P$. Here $P$ is upper triangular, hence so is $P^(-1)$ (row reduce $[P | I]$: only upward operations are needed), and a product of upper triangular matrices is upper triangular.
]

Combined with @thm:triangular: whenever $p_T$ factors fully, $T$ has an upper triangular matrix in an orthonormal basis. Over $CC$ this always holds, and the statement is called _Schur's theorem_; it is the starting point of one proof of the spectral theorem.

Gram-Schmidt also gives the second proof of @thm:orth-complement promised in @sec:inner. Take a basis of $W$, extend it to a basis of $V$, and apply Gram-Schmidt. The result is an orthonormal basis $e_1, dots, e_n$ of $V$ in which $e_1, dots, e_k$ span $W$. Then $e_(k + 1), dots, e_n$ lie in $W^perp$, so $W + W^perp = V$, and the projection onto $W$ is given explicitly by
$ P_W (v) = sum_(i = 1)^k ⟨e_i, v⟩ e_i. $

=== Orthogonal operators

Which operators are interesting on an inner product space? First, those that preserve the structure.

#definition[
An operator $T$ on a Euclidean space is _orthogonal_ if $⟨T v, T w⟩ = ⟨v, w⟩$ for all $v, w$.
] <def:orthogonal-op>

An orthogonal operator preserves lengths and angles, in particular perpendicularity. Since $||T v|| = ||v||$, it is injective, and therefore an isomorphism. Its matrix in an orthonormal basis has orthonormal columns. These facts, and the converses, are proved in @sec:orthogonal-ops.

#exc[
  #exercise[Apply Gram-Schmidt to $(1, 0, 1)^T, (1, 1, 1)^T$ in $RR^3$.][$e_1 = (1, 0, 1)^T \/ sqrt(2)$; $v_2 - ⟨e_1, v_2⟩ e_1 = (1, 1, 1) - (1, 0, 1) = (0, 1, 0)$, so the second vector of the orthonormal basis is $(0, 1, 0)^T$.]
  #exercise[Find the point of the plane $x + y + z = 0$ closest to $(1, 2, 3)$.][Subtract the component along the normal $n = (1, 1, 1)$: $(1, 2, 3) - (6\/3)(1, 1, 1) = (-1, 0, 1)$. It is closest by Pythagoras.]
]
