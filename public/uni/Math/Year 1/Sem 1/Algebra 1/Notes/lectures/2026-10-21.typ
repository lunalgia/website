// course: Algebra 1, lecture: 29, date: 2026-10-21
// Source: Board work/2026-10-21.pdf.
#import "../style.typ": *

== Orthogonal and symmetric operators <sec:orthogonal-ops>
#lecture(29)[Wednesday 21 October 2026]
#note[Next class: 9 am tomorrow.]

Let $T$ be an operator on a Euclidean space $V$, and let $A$ be its matrix in a chosen orthonormal basis $e_1, dots, e_n$. Two kinds of operators are interesting on an inner product space, and we study them in turn: those that preserve the inner product, and those that can be moved from one side of it to the other.

A computation underlies everything in this lecture. Write $[v]$ for the coordinates of $v$ in the orthonormal basis. Expanding both vectors and using $⟨e_i, e_j⟩ = delta_(i j)$,
$ ⟨v, w⟩ = sum_(i, j) [v]_i [w]_j ⟨e_i, e_j⟩ = sum_i [v]_i [w]_i = [v]^T [w]. $
So in an orthonormal basis every inner product is the dot product of the coordinates.

=== Orthogonal operators

Recall (@def:orthogonal-op) that $T$ is _orthogonal_ if $⟨T v, T w⟩ = ⟨v, w⟩$ for all $v, w$.

#proposition[
+ An orthogonal $T$ preserves norms; hence $T v = 0$ only for $v = 0$, and $T$ is an isomorphism.
+ Conversely, a linear $T$ with $||T v|| = ||v||$ for all $v$ is orthogonal.
+ $T$ is orthogonal if and only if $A^T A = I$, if and only if the columns of $A$ are orthonormal for the dot product.
+ $A^T A = I$ if and only if $A A^T = I$; so the rows of an orthogonal matrix are orthonormal too.
+ $det A = plus.minus 1$.
+ Every real eigenvalue $lambda$ of $T$ has $|lambda| = 1$.
] <prop:orthogonal>

#proof[
(a) Take $w = v$. A vector of norm $0$ is $0$, so $T$ is injective, and an injective operator on a finite dimensional space is invertible.

(b) The inner product can be recovered from norms, by the _polarisation identity_
$ ⟨v, w⟩ = 1/2 (||v + w||^2 - ||v||^2 - ||w||^2), $
which follows by expanding $||v + w||^2$. A linear $T$ that preserves norms preserves the right side, since $T(v + w) = T v + T w$.

(c) $[T v] = A [v]$, so $⟨T v, T w⟩ = (A [v])^T (A [w]) = [v]^T A^T A [w]$. This equals $[v]^T [w]$ for all $v, w$ exactly when $A^T A = I$: take $[v] = e_i$ and $[w] = e_j$ to read off the $(i, j)$ entry. The $(i, j)$ entry of $A^T A$ is the dot product of columns $i$ and $j$ of $A$.

(d) For square matrices a one-sided inverse is two-sided (@prop:inverse-square). The $(i, j)$ entry of $A A^T$ is the dot product of rows $i$ and $j$.

(e) $1 = det(A^T A) = det(A^T) det(A) = det(A)^2$.

(f) If $T v = lambda v$ with $v != 0$, then $||v|| = ||T v|| = |lambda| ||v||$.
]

#definition[
The _orthogonal group_ $O_n$ is the set of $n times n$ real matrices with $A^T A = I$. The _special orthogonal group_ is $S O_n = {A in O_n : det A = 1}$.
]

$O_n$ is closed under products and inverses: if $A, B in O_n$, then $(A B)^T A B = B^T A^T A B = I$, and $A^(-1) = A^T$ is in $O_n$. $S O_n$ is also closed under both, by multiplicativity of $det$; so both are groups. If $M$ is any orthogonal matrix with $det M = -1$, for instance $"diag"(-1, 1, dots, 1)$, then
$ O_n = S O_n union.sq M (S O_n), $
a disjoint union: if $det A = -1$ then $M^(-1) A in S O_n$, so $A in M(S O_n)$, and the two pieces are disjoint because their determinants differ.

#theorem[
$ O_2 = {mat(a, -b; b, a) : a^2 + b^2 = 1} union.sq {mat(a, b; b, -a) : a^2 + b^2 = 1}. $
The first set is $S O_2$, the rotations: with $(a, b) = (cos theta, sin theta)$, it is the rotation by $theta$. The second set consists of reflections: $mat(cos theta, sin theta; sin theta, -cos theta)$ is the reflection in the line at angle $theta \/ 2$, the bisector of the rays through $e_1$ and $(a, b)^T$.
] <thm:O2>

#proof[
The first column $(a, b)^T$ is a unit vector. The second is a unit vector orthogonal to it, and there are exactly two: $plus.minus (-b, a)^T$. The sign $+$ gives determinant $a^2 + b^2 = 1$, the sign $-$ gives $-1$.

For the reflection, let $u = (cos(theta\/2), sin(theta\/2))^T$. Then
$ mat(cos theta, sin theta; sin theta, -cos theta) u = vec(cos theta cos(theta\/2) + sin theta sin(theta\/2), sin theta cos(theta\/2) - cos theta sin(theta\/2)) = vec(cos(theta\/2), sin(theta\/2)) = u $
by the subtraction formulas for $cos$ and $sin$. Similarly the orthogonal vector $(-sin(theta\/2), cos(theta\/2))^T$ is sent to its negative. A map that fixes a line and reverses the perpendicular line is the reflection in that line.
]

In dimension $3$ there is a famous description.

#theorem[Euler][
Every $A in S O_3$ is a rotation about an axis: there is a unit vector $u$ with $A u = u$, the plane $u^perp$ is $A$-stable, and $A$ acts on it as an element of $S O_2$.
] <thm:euler>

#proof[
We show that $1$ is an eigenvalue. Using $A A^T = I$ and $det A = 1$,
$ det(A - I) = det(A - A A^T) = det(A) det(I - A^T) = det((I - A)^T) = det(I - A) = (-1)^3 det(A - I), $
so $det(A - I) = 0$. Let $u$ be a unit eigenvector for $1$. If $w perp u$, then $⟨A w, u⟩ = ⟨A w, A u⟩ = ⟨w, u⟩ = 0$, so $u^perp$ is $A$-stable. On it $A$ is orthogonal. In an orthonormal basis $u, f_1, f_2$ the matrix of $A$ is block diagonal, with blocks $1$ and the $2 times 2$ matrix $B$ of $A$ on $u^perp$, so $det B = det A = 1$, and $B in S O_2$ is a rotation by @thm:O2.
]

=== Symmetric operators

#definition[
An operator $T$ on a Euclidean space is _symmetric_ if $⟨T v, w⟩ = ⟨v, T w⟩$ for all $v, w$.
] <def:symmetric-op>

What does this say about the matrix? The $j$-th coordinate of $T e_i$ is $⟨e_j, T e_i⟩$, so $A_(j i) = ⟨T e_i, e_j⟩$ and $A_(i j) = ⟨e_i, T e_j⟩$. Hence
$ T "is symmetric" <==> A^T = A $
for the matrix in any orthonormal basis. In coordinates, $⟨T v, w⟩ = [v]^T A^T [w]$ and $⟨v, T w⟩ = [v]^T A [w]$, and these agree for all $v, w$ exactly when $A^T = A$ (using $e_i^T M e_j = M_(i j)$).

Symmetric matrices appear everywhere: Hessians of functions, covariance matrices, quadratic forms. The main theorem about them was seen for $2 times 2$ matrices at the end of @sec:inner.

#theorem[Spectral theorem, real symmetric case][
For every symmetric operator $T$ on a Euclidean space $V$ there is an orthonormal basis of $V$ consisting of eigenvectors of $T$. In matrix form: for every real symmetric matrix $A$ there is an orthogonal matrix $P$ with $P^T A P$ diagonal.
] <thm:spectral-symmetric>

(Since $P^T = P^(-1)$, this is $P^(-1) A P = D$ with an orthonormal change of basis. One says that $T$ can be _orthogonally diagonalised_.) The proof has two steps.

+ Find one eigenvector $w$.
+ Show that $(RR w)^perp$ is $T$-stable. Then $T$ restricted to it is again symmetric, since the defining identity holds for all vectors, in particular for those of the subspace; and induction on the dimension finishes the proof.

Step (b) is easy: if $v perp w$ and $T w = lambda w$, then
$ ⟨T v, w⟩ = ⟨v, T w⟩ = lambda ⟨v, w⟩ = 0. $
Step (a) needs an idea. Over $RR$ a characteristic polynomial need not have a root, as the rotation of @ex:rotation showed. The way out is to go to $CC$, where every polynomial has a root, and then show that for a symmetric matrix the root is real. Here is the argument in matrix form. Regard $A$ as a complex matrix; then $p_A$ has a root $lambda in CC$, with an eigenvector $z in CC^n$. With $overline(z)$ the entrywise conjugate,
$ overline(z)^T A z = lambda thin overline(z)^T z. $
The left side is a $1 times 1$ matrix; taking its conjugate transpose, and using that $A$ is real and symmetric, it is unchanged, while the right side becomes $overline(lambda) thin overline(z)^T z$. Since $overline(z)^T z = sum |z_i|^2 > 0$, we get $lambda = overline(lambda)$: the root is real. Then $A - lambda I$ is a real matrix that is not invertible, and it has a nonzero real vector in its kernel, which is the eigenvector we wanted.

The expression $overline(z)^T w$ is the inner product of $CC^n$, and @sec:hermitian develops inner products over $CC$ properly. Then there will be spectral theorems for symmetric operators over $RR$, and for Hermitian, unitary and normal operators over $CC$.

#exc[
  #exercise[Orthogonally diagonalise $mat(2, 1; 1, 2)$.][Eigenvalues $3$ and $1$, with unit eigenvectors $(1, 1)^T \/ sqrt(2)$ and $(1, -1)^T \/ sqrt(2)$. $P = 1/sqrt(2) mat(1, 1; 1, -1)$, $P^T A P = "diag"(3, 1)$.]
  #exercise[Show that the product of two reflections in $O_2$ is a rotation, and find its angle.][The product has determinant $(-1)^2 = 1$, so it is in $S O_2$. Reflecting in the lines at angles $alpha$ and then $beta$ gives the rotation by $2(beta - alpha)$, as one sees by multiplying the matrices.]
  #exercise[Show that eigenvectors of a symmetric operator with distinct eigenvalues are orthogonal.][If $T v = lambda v$, $T w = mu w$, then $lambda ⟨v, w⟩ = ⟨T v, w⟩ = ⟨v, T w⟩ = mu ⟨v, w⟩$, so $⟨v, w⟩ = 0$ when $lambda != mu$.]
]
