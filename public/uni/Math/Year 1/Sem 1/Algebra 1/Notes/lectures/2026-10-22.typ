// course: Algebra 1, lecture: 30, date: 2026-10-22
// Source: Board work/2026-10-22.pdf. Convention: conjugate-linear in the first
// slot, as on the board ("opposite to LADR") and as in the companion book.
#import "../style.typ": *

== Inner products over $CC$ <sec:hermitian>
#lecture(30)[Thursday 22 October 2026]

The proof of the spectral theorem in @sec:orthogonal-ops went through $CC$, where eigenvalues always exist. To work there properly we need inner products on complex vector spaces. The dot product will not do: on $CC^2$, $(1, i) dot (1, i) = 1 + i^2 = 0$, so a nonzero vector would have length $0$. The cure is the one we used at the end of @sec:orthogonal-ops, to conjugate one of the two vectors: $overline(z)^T z = sum |z_i|^2 > 0$.

#definition[
Let $F = RR$ or $CC$. An _inner product_ on a vector space $V$ over $F$ is a function $V times V -> F$, $(v, w) |-> ⟨v, w⟩$, such that
+ $⟨v, v⟩$ is real and $>= 0$, and $⟨v, v⟩ = 0$ only for $v = 0$;
+ $⟨v, w⟩ = overline(⟨w, v⟩)$;
+ $⟨v, c w_1 + w_2⟩ = c ⟨v, w_1⟩ + ⟨v, w_2⟩$ and $⟨c v_1 + v_2, w⟩ = overline(c) ⟨v_1, w⟩ + ⟨v_2, w⟩$.
A complex vector space with an inner product is a _Hermitian space_ when it is finite dimensional.
] <def:inner-complex>

So the inner product is linear in the second slot and conjugate-linear in the first. This is the convention of physics, and of the companion book; Axler's _Linear Algebra Done Right_ uses the opposite one. Over $RR$ all the conjugations do nothing, and the definition is that of a Euclidean space (@def:euclidean). The reality of $⟨v, v⟩$ in (a) is in fact implied by (b), which gives $⟨v, v⟩ = overline(⟨v, v⟩)$.

#example[
+ $F^n$ with $⟨v, w⟩ = overline(v)^T w = sum_i overline(v_i) w_i$. Positivity: $overline(v)^T v = sum |v_i|^2$.
+ Any subspace of an inner product space.
]

Almost everything from the real case carries over unchanged, and it is worth checking each item.

- _Orthogonality_ is symmetric: $⟨v, w⟩ = 0$ exactly when $⟨w, v⟩ = 0$, by (b).
- For $S subset V$, $S^perp = {v : ⟨s, v⟩ = 0 "for all" s in S}$ is a subspace. (Since $⟨s, v⟩$ is linear in $v$, these are linear conditions.)
- $||v|| = sqrt(⟨v, v⟩)$ is real, and positive unless $v = 0$.
- $V = W plus.o W^perp$ for every subspace $W$ of a finite dimensional $V$, so $(W^perp)^perp = W$. The proof of @thm:orth-complement works: $W inter W^perp = 0$ by positivity, and $W^perp$ is the solution space of the $dim W$ homogeneous linear equations $⟨w_i, v⟩ = 0$, one for each vector of a basis of $W$; after choosing a basis of $V$ these are equations in the coordinates of $v$, and so $dim W^perp >= n - dim W$, as there are at least $n - dim W$ free variables.
- Mutually orthogonal nonzero vectors are independent, and Pythagoras holds: if $v perp w$ then $||v + w||^2 = ||v||^2 + ||w||^2$.

=== Orthonormal bases and formulas

An orthonormal basis $e_1, dots, e_n$, with $⟨e_i, e_j⟩ = delta_(i j)$, gives coordinates by inner products:
$ v = sum_i ⟨e_i, v⟩ e_i = sum_i overline(⟨v, e_i⟩) e_i. $
The order now matters: the coefficient is $⟨e_i, v⟩$, because the inner product is linear in the second slot, so that $⟨e_j, sum_i c_i e_i⟩ = c_j$. Every orthonormal list can be completed to an orthonormal basis, using $V = W plus.o W^perp$, or explicitly by Gram-Schmidt.

#figure(
  table(
    columns: 2,
    align: (left, left),
    [formula], [statement],
    [projection onto $F v$], [$P_v (u) = (⟨v, u⟩)/(||v||^2) v$, and $u - P_v (u) perp v$],
    [Cauchy-Schwarz], [$|⟨v, u⟩| <= ||u|| ||v||$, with equality exactly when $u, v$ are dependent],
    [triangle inequality], [$||u + v|| <= ||u|| + ||v||$, with equality exactly when $u in RR_(>= 0) v$ or $v = 0$],
    [Gram-Schmidt], [$e_(k + 1) = (v_(k + 1) - sum_(i <= k) ⟨e_i, v_(k + 1)⟩ e_i)/(||dots.c||)$, unchanged],
  ),
  kind: table,
)

The proofs are those of @sec:gram-schmidt, with one change in the triangle inequality. Cauchy-Schwarz: by Pythagoras, $||u||^2 >= ||P_v (u)||^2 = |⟨v, u⟩|^2 \/ ||v||^2$. Triangle inequality: now
$ ||u + v||^2 = ||u||^2 + ||v||^2 + 2 "Re" ⟨u, v⟩ <= ||u||^2 + ||v||^2 + 2 |⟨u, v⟩|, $
and then Cauchy-Schwarz. Equality needs $"Re" ⟨u, v⟩ = |⟨u, v⟩| = ||u|| ||v||$, so $u$ and $v$ are dependent with a coefficient that is real and nonnegative.

=== Interesting operators

The two kinds of operators of @sec:orthogonal-ops have complex versions.

#figure(
  table(
    columns: 3,
    align: left + horizon,
    [condition on $T$], [$F = RR$], [$F = CC$],
    [$⟨T v, T w⟩ = ⟨v, w⟩$], [orthogonal], [unitary],
    [$⟨T v, w⟩ = ⟨v, T w⟩$], [symmetric], [Hermitian],
  ),
  kind: table,
)

Each kind has two basic properties, one about eigenvalues and one about stable subspaces.

#proposition[
Let $T$ be unitary (or orthogonal).
+ Every eigenvalue $lambda$ of $T$ has $|lambda| = 1$.
+ If $W$ is $T$-stable, then so is $W^perp$.
] <prop:unitary>

#proof[
(a) If $T v = lambda v$ with $v != 0$, then $⟨v, v⟩ = ⟨T v, T v⟩ = ⟨lambda v, lambda v⟩ = overline(lambda) lambda ⟨v, v⟩$, so $|lambda|^2 = 1$.

(b) $T$ preserves norms, so it is injective, and $T(W) subset W$ with equal dimensions gives $T(W) = W$. Let $u in W^perp$ and $w in W$; write $w = T w'$ with $w' in W$. Then $⟨w, T u⟩ = ⟨T w', T u⟩ = ⟨w', u⟩ = 0$.
]

#proposition[
Let $T$ be Hermitian (or symmetric).
+ Every eigenvalue of $T$ is real.
+ If $W$ is $T$-stable, then so is $W^perp$.
] <prop:hermitian>

#proof[
(a) If $T v = lambda v$ with $v != 0$, then
$ overline(lambda) ⟨v, v⟩ = ⟨T v, v⟩ = ⟨v, T v⟩ = lambda ⟨v, v⟩, $
so $lambda = overline(lambda)$.

(b) Let $u in W^perp$. For every $w in W$, $⟨T u, w⟩ = ⟨u, T w⟩ = 0$, since $T w in W$. So $T u in W^perp$.
]

=== Matrices

In an orthonormal basis, the inner product is the standard one on the coordinates: expanding as in @sec:orthogonal-ops,
$ ⟨v, w⟩ = overline([v])^T [w]. $
For a complex matrix $M$ write $M^* = overline(M)^T$, the _conjugate transpose_. If $A$ is the matrix of $T$ in an orthonormal basis, then $[T v] = A [v]$, and
$ ⟨T v, T w⟩ = [v]^* A^* A [w], quad ⟨T v, w⟩ = [v]^* A^* [w], quad ⟨v, T w⟩ = [v]^* A [w]. $
Comparing with $⟨v, w⟩ = [v]^* [w]$ as in @prop:orthogonal:
$ T "unitary" & <==> A^* A = I quad ("a unitary matrix; orthogonal if" F = RR), \
T "Hermitian" & <==> A^* = A quad ("a Hermitian matrix; symmetric if" F = RR). $

=== The spectral theorems over $CC$

The pattern of the theorems: a "good" operator on a finite dimensional inner product space has an _orthonormal_ basis of _eigenvectors_, with "good" eigenvalues. Over $CC$ every operator has an eigenvector, and this makes the proofs short.

#theorem[Spectral theorem, unitary and Hermitian cases][
Let $T$ be an operator on a Hermitian space $V$. If $T$ is unitary, then $V$ has an orthonormal basis of eigenvectors of $T$, and every eigenvalue has $|lambda| = 1$. If $T$ is Hermitian, then $V$ has an orthonormal basis of eigenvectors of $T$, and every eigenvalue is real.
] <thm:spectral-unitary-hermitian>

#proof[
By induction on $dim V$. Over $CC$, $p_T$ has a root by the fundamental theorem of algebra, so $T$ has an eigenvector $v$; scale it to $||v|| = 1$. The line $W = CC v$ is $T$-stable, so $W^perp$ is $T$-stable by part (b) of @prop:unitary or @prop:hermitian. The restriction of $T$ to $W^perp$ is again unitary or Hermitian, since the defining identity holds for all vectors. As $dim W^perp = dim V - 1$, by induction $W^perp$ has an orthonormal basis of eigenvectors, and adding $v$ gives one of $V = W plus.o W^perp$. The eigenvalues are good by part (a).
]

=== Questions for later

The board ended with a list of questions.
- What happens when $F = RR$? Prove the spectral theorem for symmetric operators, through a matrix (hint: regard it as a Hermitian matrix). For orthogonal operators, find an orthonormal basis in which the matrix is "as diagonal as possible", with blocks of size $1$ or $2$.
- Write matrix versions of all the spectral theorems.
- Are their converses true?
- A complex matrix $M$ is _normal_ if $M^* M = M M^*$. Unitary matrices ($M^* = M^(-1)$) and Hermitian ones ($M^* = M$) are normal. Is there a spectral theorem for normal matrices? Can one define a normal operator on an inner product space?

The normal case and the matrix versions are done in @sec:adjoint and @sec:spectral, and the real case at the end of @sec:spectral. Here are the other two answers.

#para[Orthogonal operators.] There is an orthonormal basis in which the matrix is block diagonal, with blocks $[1]$, $[-1]$ and rotation blocks $mat(cos theta, -sin theta; sin theta, cos theta)$. If $T$ has a real eigenvector, split it off as in the proof above. If not, regard the matrix $A$ as complex and take an eigenvector $z = x + i y$ with eigenvalue $lambda = e^(i theta)$, $x, y in RR^n$. Taking real and imaginary parts of $A z = lambda z$ shows that $"span"(x, y)$ is a $2$-dimensional real $T$-stable subspace. On it $T$ is orthogonal with no real eigenvalue, hence a rotation by @thm:O2. Its orthogonal complement is stable by @prop:unitary(b); induct.

#para[Converses.] All four theorems have true converses. If $A = U D U^*$ with $U$ unitary and $D$ diagonal with $|d_i| = 1$, then $A^* A = U D^* D U^* = I$. If $D$ is real, $A^* = U D^* U^* = A$. Over $RR$, $P D P^T$ is symmetric, and the block form for orthogonal operators is visibly orthogonal.

#knowcold[
- Gram-Schmidt: subtract the components along the earlier vectors, then normalise; the spans of the first $k$ vectors are unchanged.
- $V = W plus.o W^perp$, $P_W (v) = sum_(i <= k) ⟨e_i, v⟩ e_i$, and the projection onto a line $(⟨v, u⟩ \/ ||v||^2) v$.
- Cauchy-Schwarz with its equality case, and three proofs.
- In an orthonormal basis $⟨v, w⟩ = [v]^* [w]$; orthogonal/unitary means $A^* A = I$, symmetric/Hermitian means $A^* = A$.
- $O_2$: rotations $mat(a, -b; b, a)$ and reflections $mat(a, b; b, -a)$.
- Unitary: $|lambda| = 1$; Hermitian: $lambda$ real; for both, $W$ stable implies $W^perp$ stable; hence the spectral theorem by induction.
]

#exc[
  #exercise[Show that $mat(1, i; -i, 1)$ is Hermitian, and find an orthonormal eigenbasis.][$A^* = A$. $p(x) = (x - 1)^2 - 1 = x(x - 2)$. Eigenvectors: for $0$, $(1, i)^T \/ sqrt(2)$ (check $1 + i dot i = 0$ and $-i + i = 0$); for $2$, $(1, -i)^T \/ sqrt(2)$. They are orthogonal: $overline((1, i)) dot (1, -i) = 1 + (-i)(-i) = 1 - 1 = 0$.]
  #exercise[Show that a matrix that is both unitary and Hermitian has $A^2 = I$, and describe it geometrically.][$A^2 = A A^* = I$. Its eigenvalues are real of absolute value $1$, so $plus.minus 1$, and by the spectral theorem $V = E_1 plus.o E_(-1)$ orthogonally: $A$ is the orthogonal reflection in $E_1$.]
]
