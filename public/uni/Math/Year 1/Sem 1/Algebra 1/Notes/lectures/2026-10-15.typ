// course: Algebra 1, lecture: 27, date: 2026-10-15
// Source: Board work/2026-10-15.pdf. The definitions follow Axler, Linear
// Algebra Done Right (LADR).
#import "../style.typ": *

== Orthogonal complements <sec:inner>
#lecture(27)[Thursday 15 October 2026]
#note[Next Tuesday's class: 9 to 10:15 pm.]

This lecture restated the definitions of @sec:jordan more carefully, following Axler's _Linear Algebra Done Right_.

#definition[
A _real inner product space_ is a vector space $V$ over $RR$ with a function $V times V -> RR$, $(v, w) |-> ⟨v, w⟩$, that is
+ _bilinear_: $⟨a v + v', w⟩ = a ⟨v, w⟩ + ⟨v', w⟩$, and similarly in the second slot;
+ _symmetric_: $⟨v, w⟩ = ⟨w, v⟩$;
+ _positive definite_: $⟨v, v⟩ > 0$ for $v != 0$.
A finite dimensional real inner product space is called a _Euclidean space_.
] <def:euclidean>

Positive definiteness has a consequence that we will use often. If $⟨v, x⟩ = 0$ for every $x in V$, then $v = 0$: take $x = v$. This property is called _nondegeneracy_. (For any vector space over any field, a bilinear map $V times V -> F$ is called a _bilinear form_; this is the setting of Artin's chapter, but we will not need it.)

#example[Inner product spaces][
+ $RR^n$ with the dot product.
+ Any subspace of an inner product space, with the restricted inner product. Simple, but we will use it all the time, for instance to apply induction on the dimension.
+ $C[-1, 1]$, the continuous functions on $[-1, 1]$, with $⟨f, g⟩ = integral_(-1)^1 f(x) g(x) dif x$, or more generally $integral_(-1)^1 f(x) g(x) w(x) dif x$ for a positive continuous weight $w$. This space contains all polynomials.
]

In the third example, positive definiteness needs a small argument. If $f$ is continuous and $f(x_0) != 0$, then $f^2 > 0$ on some interval around $x_0$, so $integral f^2 > 0$.

The norm $||v|| = sqrt(⟨v, v⟩)$, orthogonality $v perp w$ (meaning $⟨v, w⟩ = 0$) and the angle $theta in [0, pi]$ with $cos theta = ⟨v, w⟩ \/ (||v|| ||w||)$ are defined as for the dot product. The angle exists and is unique because of @thm:cauchy-schwarz.

#definition[
A basis $e_1, dots, e_n$ of a Euclidean space is _orthonormal_ if $⟨e_i, e_j⟩ = delta_(i j)$.
]

As in @sec:jordan, the coordinates of a vector in an orthonormal basis are inner products: if $v = c_1 e_1 + dots.c + c_n e_n$, then $⟨e_j, v⟩ = c_j$, so
$ v = sum_(j = 1)^n ⟨e_j, v⟩ e_j. $

#proposition[
A set of mutually orthogonal nonzero vectors is linearly independent.
] <prop:orthogonal-independent>

#proof[
Let $w_1, dots, w_k$ be mutually orthogonal and nonzero, and $sum_i c_i w_i = 0$. Taking the inner product with $w_j$ gives $c_j ⟨w_j, w_j⟩ = 0$, and $⟨w_j, w_j⟩ > 0$, so $c_j = 0$.
]

Do orthonormal bases exist? For polynomials of degree at most $n$ with $⟨f, g⟩ = integral_(-1)^1 f g dif x$ it is not obvious what one would be. The answer will come from the orthogonal complement.

=== The orthogonal complement

#definition[
For a subspace $W$ of an inner product space $V$, the _orthogonal complement_ of $W$ is
$ W^perp = {v in V : ⟨v, w⟩ = 0 "for all" w in W}. $
] <def:perp>

$W^perp$ is a subspace, being defined by linear conditions on $v$. In $RR^3$ the orthogonal complement of a plane through $0$ is its normal line, and that of a line is the perpendicular plane.

#theorem[
If $V$ is finite dimensional and $W$ is a subspace, then $V = W plus.o W^perp$.
] <thm:orth-complement>

#proof[
First, $W inter W^perp = 0$: a vector $w$ in both has $⟨w, w⟩ = 0$, so $w = 0$.

Next we show $dim W^perp >= n - k$, where $n = dim V$ and $k = dim W$. Take a basis $w_1, dots, w_k$ of $W$. A vector is orthogonal to all of $W$ exactly when it is orthogonal to each $w_i$, so
$ W^perp = ker ⟨w_1, dot⟩ inter ker ⟨w_2, dot⟩ inter dots.c inter ker ⟨w_k, dot⟩. $
Each map $⟨w_i, dot⟩ : V -> RR$ is linear, and its image has dimension at most $1$, so by rank-nullity its kernel, restricted to any subspace, loses at most one dimension. Hence $N_1 = ker ⟨w_1, dot⟩$ has dimension at least $n - 1$; $N_2 = N_1 inter ker ⟨w_2, dot⟩$ has dimension at least $n - 2$; and so on, until $N_k = W^perp$ has dimension at least $n - k$.

Now
$ n >= dim(W + W^perp) = dim W + dim W^perp - dim(W inter W^perp) >= k + (n - k) - 0 = n, $
so equality holds throughout, $W + W^perp = V$, and the sum is direct.
]

This is again @prop:two-of-three: $W inter W^perp = 0$ and the dimensions add up. A second proof, with explicit formulas, comes from the Gram-Schmidt process in @sec:gram-schmidt.

=== Consequences

#corollary[
Every Euclidean space has an orthonormal basis.
] <cor:onb-exists>

#proof[
By induction on the dimension. Take any $e_1 != 0$ and scale it to norm $1$. Then $(RR e_1)^perp$ is a Euclidean space of dimension $n - 1$ by @thm:orth-complement, so it has an orthonormal basis $e_2, dots, e_n$ by induction, and $e_1, e_2, dots, e_n$ is an orthonormal basis of $V = RR e_1 plus.o (RR e_1)^perp$.
]

#definition[
Let $W$ be a subspace of a Euclidean space $V$. Each $v in V$ can be written in exactly one way as $v = w_1 + w_2$ with $w_1 in W$ and $w_2 in W^perp$. The _orthogonal projection_ onto $W$ is $P_W (v) = w_1$.
] <def:projection>

$P_W$ is linear, since the decomposition of $v + v'$ is the sum of the decompositions, and $P_W^2 = P_W$, since $P_W$ fixes the vectors of $W$.

#corollary[
$(W^perp)^perp = W$.
]

#proof[
Every vector of $W$ is orthogonal to every vector of $W^perp$, so $W subset (W^perp)^perp$. By the theorem applied twice, $dim (W^perp)^perp = n - dim W^perp = n - (n - k) = k = dim W$. A subspace of the same dimension is the whole space.
]

=== Three exercises from the board

#question[
Fix a nonzero $v$ in an inner product space. Find a formula for the projection onto the line $RR v$, that is, write any $u$ as a component along $v$ plus a component orthogonal to $v$.
]

We look for $u = lambda v + (u - lambda v)$ with $(u - lambda v) perp v$. The condition is $⟨u, v⟩ - lambda ⟨v, v⟩ = 0$, so
$ P_(RR v) (u) = (⟨u, v⟩)/(⟨v, v⟩) v = (⟨u, v⟩)/(||v||^2) v. $

#question[
Give two more proofs of Cauchy-Schwarz: one using the projection, and one reducing to the dot product.
]

_By projection._ Write $u = c v + u'$ with $c = ⟨u, v⟩ \/ ||v||^2$ and $u' perp v$. By Pythagoras ($||x + y||^2 = ||x||^2 + ||y||^2$ when $x perp y$, by expanding),
$ ||u||^2 = c^2 ||v||^2 + ||u'||^2 >= c^2 ||v||^2 = ⟨u, v⟩^2 \/ ||v||^2, $
with equality exactly when $u' = 0$, that is, $u in RR v$.

_By the dot product._ The vectors $u, v$ lie in a subspace of dimension at most $2$, which has an orthonormal basis $e_1, e_2$ by @cor:onb-exists. In coordinates with respect to it, bilinearity and $⟨e_i, e_j⟩ = delta_(i j)$ give $⟨x, y⟩ = x_1 y_1 + x_2 y_2$, so the inequality becomes the one for the dot product on $RR^2$. That one can be checked directly: $(x_1 y_1 + x_2 y_2)^2 <= (x_1^2 + x_2^2)(y_1^2 + y_2^2)$ is equivalent to $0 <= (x_1 y_2 - x_2 y_1)^2$.

#question[
Find $P$ such that $P^(-1) mat(a, b; b, d) P$ is diagonal.
]

If $b = 0$, take $P = I$. Otherwise the characteristic polynomial $x^2 - (a + d) x + (a d - b^2)$ has discriminant $(a - d)^2 + 4 b^2 > 0$, so there are two distinct real eigenvalues $lambda_1, lambda_2$. From the first row of $A - lambda I$, an eigenvector for $lambda$ is $(b, lambda - a)^T$, so we may take
$ P = mat(b, b; lambda_1 - a, lambda_2 - a). $
Something more is true. The two eigenvectors are orthogonal:
$ b^2 + (lambda_1 - a)(lambda_2 - a) = b^2 + lambda_1 lambda_2 - a (lambda_1 + lambda_2) + a^2 = b^2 + (a d - b^2) - a(a + d) + a^2 = 0. $
So after scaling them to norm $1$, the columns of $P$ are orthonormal. This is the $2 times 2$ case of the spectral theorem, which says that a symmetric matrix can be diagonalised by an orthonormal basis (@sec:orthogonal-ops).

#exc[
  #exercise[Find the orthogonal complement of $"span"((1, 1, 1)^T)$ in $RR^3$, and an orthonormal basis of it.][It is the plane $x + y + z = 0$. An orthonormal basis: $(1, -1, 0)^T \/ sqrt(2)$ and $(1, 1, -2)^T \/ sqrt(6)$.]
  #exercise[With $⟨f, g⟩ = integral_(-1)^1 f g dif x$, find an orthonormal basis of the polynomials of degree at most $2$.][Applying Gram-Schmidt (@sec:gram-schmidt) to $1, x, x^2$ gives $1\/sqrt(2)$, $sqrt(3\/2) thin x$, $sqrt(5\/8) (3 x^2 - 1)$. Up to scaling these are the Legendre polynomials $1$, $x$, $(3 x^2 - 1)\/2$.]
  #exercise[Show that $P_W$ is the identity on $W$ and zero on $W^perp$, and that $⟨P_W u, v⟩ = ⟨u, P_W v⟩$.][The first two follow from the uniqueness of the decomposition. For the last, write $u = u_1 + u_2$, $v = v_1 + v_2$; both sides equal $⟨u_1, v_1⟩$.]
]
