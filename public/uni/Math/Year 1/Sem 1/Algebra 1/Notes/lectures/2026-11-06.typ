// course: Algebra 1, lecture: 32, date: 2026-11-06
// Source: Board work/2026-11-06.pdf.
#import "../style.typ": *

== The spectral theorem <sec:spectral>
#lecture(32)[Friday 6 November 2026]

The lecture opened with the table of @prop:good-operators, adding to the unitary column the equivalent forms $T^* T = I <==> T^* = T^(-1) <==> T T^* = I$, and for the matrix, $M^* M = I$ if and only if the columns of $M$ are orthonormal, if and only if the rows are. Recall also that $T^*$ is the operator with matrix $M^*$ in any orthonormal basis, or equivalently the one with $⟨T v, w⟩ = ⟨v, T^* w⟩$ for all $v, w$ (@thm:adjoint).

The theorem of this lecture, in a slogan:

#slogan[Good operators are diagonal in an orthonormal basis, with good eigenvalues.]

=== The key lemma

#lemma[
Let $T$ be normal. If $T v = lambda v$, then $T^* v = overline(lambda) v$.
] <lem:normal-eigen>

The idea is to compare two lengths. $T v = lambda v$ says that $(T - lambda I) v$ has length $0$, and we want $(T^* - overline(lambda) I) v$ to have length $0$. For a normal operator these two lengths are always equal.

#proof[
Let $S = T - lambda I$. Its adjoint is $S^* = T^* - overline(lambda) I$, by the rules $(A + B)^* = A^* + B^*$ and $(c I)^* = overline(c) I$. $S$ is normal: expanding,
$ S S^* = T T^* - lambda T^* - overline(lambda) T + |lambda|^2 I, quad S^* S = T^* T - overline(lambda) T - lambda T^* + |lambda|^2 I, $
and these agree because $T T^* = T^* T$. By the normal column of @prop:good-operators, with $w = v$, $||S v|| = ||S^* v||$ for every $v$. So $S v = 0$ implies $S^* v = 0$, which is the claim.
]

=== The theorem

#theorem[Spectral theorem over $CC$][
Let $T$ be an operator on a Hermitian space $V$.
+ $T$ is normal if and only if $V$ has an orthonormal basis of eigenvectors of $T$.
+ $T$ is unitary if and only if $V$ has such a basis and every eigenvalue has $|lambda| = 1$.
+ $T$ is Hermitian if and only if $V$ has such a basis and every eigenvalue is real.
] <thm:spectral>

#proof[
(a) "$<==$": in an orthonormal eigenbasis the matrix of $T$ is diagonal, $D$, and $D D^* = D^* D$ because diagonal matrices commute.

"$==>$", by induction on $dim V$. Over $CC$, $T$ has an eigenvector; let $v$ be one of norm $1$, with $T v = lambda v$, and let $W = CC v$. Extend $v$ by an orthonormal basis of $W^perp$ to an orthonormal basis of $V$. We claim that the matrix of $T$ in this basis is
$ M = mat(lambda, 0; 0, A; augment: #(hline: 1, vline: 1)). $
The first column is $(lambda, 0, dots, 0)^T$ because $T v = lambda v$. The rest of the first row is $0$ because $W^perp$ is $T$-stable: for $u in W^perp$,
$ ⟨v, T u⟩ = ⟨T^* v, u⟩ = ⟨overline(lambda) v, u⟩ = lambda ⟨v, u⟩ = 0 $
by @lem:normal-eigen. Then $M^* = mat(overline(lambda), 0; 0, A^*; augment: #(hline: 1, vline: 1))$, and $M M^* = M^* M$ gives $A A^* = A^* A$. So the restriction of $T$ to $W^perp$, whose matrix is $A$, is normal, and by induction $W^perp$ has an orthonormal eigenbasis. Adding $v$ to it gives one of $V$.

(b) and (c): unitary and Hermitian operators are normal, so (a) gives the orthonormal eigenbasis, and the eigenvalues are as stated by @prop:unitary(a) and @prop:hermitian(a). Conversely, if the matrix in an orthonormal basis is diagonal with $|lambda_i| = 1$, then $D^* D = I$; if it is diagonal with real entries, then $D^* = D$.
]

The zero in the first row can also be found without the lemma. Write the matrix as $M = mat(lambda, m; 0, A; augment: #(hline: 1, vline: 1))$, with $m$ a row vector, and compare the $(1, 1)$ entries of $M M^*$ and $M^* M$. They are $|lambda|^2 + m m^*$ and $|lambda|^2$. So $m m^* = sum_j |m_j|^2 = 0$, and $m = 0$.

#para[Matrix form.] Changing to an orthonormal basis is conjugating by a unitary matrix, as in @sec:adjoint. So: if $M$ is normal, unitary or Hermitian, there is a unitary $P$, with $P^* = P^(-1)$, such that
$ P^* M P = mat(lambda_1, , 0; , dots.down, ; 0, , lambda_n), $
with the $lambda_i$ arbitrary, on the unit circle, or real, respectively.

#computation[A normal matrix that is neither unitary nor Hermitian][
Let $M = mat(1, -1; 1, 1)$. Then $M^* M = M M^* = 2 I$, so $M$ is normal, but $M^* != M$ and $M^* M != I$. Its characteristic polynomial is $(x - 1)^2 + 1$, with roots $1 plus.minus i$. Eigenvectors: $M (1, -i)^T = (1 + i, 1 - i)^T = (1 + i)(1, -i)^T$, and $M (1, i)^T = (1 - i)(1, i)^T$. They are orthogonal, $overline((1, -i))^T (1, i) = 1 + i dot i = 0$, and with
$ P = 1/sqrt(2) mat(1, 1; -i, i), quad P^* M P = mat(1 + i, 0; 0, 1 - i). $
Geometrically, $M$ is $sqrt(2)$ times the rotation by $pi\/4$, and the eigenvalues $sqrt(2) e^(plus.minus i pi \/ 4)$ say exactly this.
]

=== Over $RR$

For real operators, (a) and (b) fail as stated, since a rotation of the plane has no real eigenvector, but they come close. The board left the details as an exercise.

- _Real normal operators_: there is an orthonormal basis in which the matrix is block diagonal, with blocks of size $1 times 1$ and $2 times 2$, the $2 times 2$ blocks being of the form $mat(a, -b; b, a)$ with $b != 0$, that is, $r mat(cos theta, -sin theta; sin theta, cos theta)$ with $r > 0$: a rotation followed by a scaling.
- _Orthogonal operators_: the same, with blocks $[plus.minus 1]$ and rotations $mat(cos theta, -sin theta; sin theta, cos theta)$ (@sec:hermitian).
- _Symmetric operators_: an orthonormal eigenbasis exists, which is @thm:spectral-symmetric.

Why the $2 times 2$ blocks have that form: a real normal $2 times 2$ matrix $mat(p, q; s, t)$ satisfies $M M^T = M^T M$, which works out to $q^2 = s^2$ and $(p - t)(q - s) = 0$. Either $q = s$, and the matrix is symmetric, with real eigenvalues; or $q = -s != 0$ and $p = t$, which is the form $mat(a, -b; b, a)$. The blocks come from pairs of conjugate complex eigenvalues $a plus.minus i b$, as in the orthogonal case at the end of @sec:hermitian. For orthogonal $T$ the blocks must themselves be orthogonal, so $r = 1$.

The symmetric case is proved through a matrix, as @sec:orthogonal-ops suggested. Take the matrix $M$ of $T$ in an orthonormal basis. Regarded as a complex matrix, $M$ is Hermitian, so it has an eigenvalue, which is real by @prop:hermitian. Then $M - lambda I$ is a real matrix that is not invertible, so it has a nonzero real vector in its kernel. Back in $RR^n$, the orthogonal complement of this eigenvector is stable (@prop:hermitian(b)), and induction finishes the proof.

=== Positive operators

Among Hermitian operators, some deserve to be called positive. They play the role of positive numbers: they have square roots, and they define inner products.

#definition[
A Hermitian (or symmetric) operator $T$, or matrix $M$, is _positive definite_ if $⟨v, T v⟩ > 0$ for all $v != 0$, and _positive semidefinite_ if $⟨v, T v⟩ >= 0$ for all $v$. In coordinates, $⟨v, T v⟩ = [v]^* M [v]$.
] <def:positive>

(For a Hermitian $T$, $⟨v, T v⟩ = ⟨T v, v⟩ = overline(⟨v, T v⟩)$ is automatically real.)

#theorem[
For a Hermitian $T$ with matrix $M$ in an orthonormal basis, the following are equivalent:
+ $T$ is positive definite (resp. semidefinite);
+ every eigenvalue of $T$ is $> 0$ (resp. $>= 0$);
+ $M = P^* P$ for an invertible matrix $P$ (resp. for some matrix $P$).
] <thm:positive>

#proof[
(a) $==>$ (b). If $T v = lambda v$ with $v != 0$, then $⟨v, T v⟩ = lambda ||v||^2$, which is $> 0$, so $lambda > 0$.

(b) $==>$ (a). Let $e_1, dots, e_n$ be an orthonormal eigenbasis, $T e_i = lambda_i e_i$ (@thm:spectral). For $v = sum c_i e_i$,
$ ⟨v, T v⟩ = sum_(i, j) overline(c_i) c_j lambda_j ⟨e_i, e_j⟩ = sum_i lambda_i |c_i|^2, $
which is $> 0$ for $v != 0$ when every $lambda_i > 0$.

(b) $==>$ (c). By the spectral theorem $M = U D U^*$ with $U$ unitary and $D = "diag"(lambda_1, dots, lambda_n)$. Let $sqrt(D) = "diag"(sqrt(lambda_1), dots, sqrt(lambda_n))$ and $P = sqrt(D) U^*$. Then $P^* P = U sqrt(D) sqrt(D) U^* = M$, and $P$ is invertible when every $lambda_i > 0$.

(c) $==>$ (a). $[v]^* M [v] = [v]^* P^* P [v] = (P [v])^* (P [v]) = ||P [v]||^2 >= 0$, and if $P$ is invertible it is $> 0$ for $v != 0$.
]

A positive definite operator is invertible: its eigenvalues are nonzero, and $det M = product lambda_i > 0$.

#example[Every inner product is the dot product in disguise][
An inner product on $RR^n$ is exactly $⟨v, w⟩ = v^T M w$ for a positive definite symmetric $M$ (@sec:jordan). By the theorem, $M = P^T P$ with $P$ invertible, so
$ ⟨v, w⟩ = v^T P^T P w = (P v) dot (P w). $
After the change of coordinates $v |-> P v$, the inner product becomes the dot product. Finding such a $P$ is finding an orthonormal basis for $⟨,⟩$, so this is Gram-Schmidt once more, in matrix form.
]

#knowcold[
- The adjoint: $⟨T v, w⟩ = ⟨v, T^* w⟩$; its matrix in an orthonormal basis is $M^*$.
- Unitary $T^* T = I$, Hermitian $T^* = T$, normal $T^* T = T T^*$; the three forms of each condition.
- For normal $T$, $T v = lambda v$ implies $T^* v = overline(lambda) v$, because $||S v|| = ||S^* v||$ for normal $S$.
- Spectral theorem over $CC$: normal $<==>$ orthonormal eigenbasis; unitary adds $|lambda| = 1$, Hermitian adds $lambda in RR$. Matrix form $P^* M P = D$.
- Over $RR$: symmetric matrices are orthogonally diagonalisable; orthogonal and normal ones have $2 times 2$ rotation blocks.
- Positive definite $<==>$ all eigenvalues positive $<==>$ $M = P^* P$ with $P$ invertible.
]

#exc[
  #exercise[Is $mat(2, -1; -1, 2)$ positive definite? Find $P$ with $M = P^T P$.][Eigenvalues $1$ and $3$, both positive. With $U = 1/sqrt(2) mat(1, 1; 1, -1)$ ($U$ is symmetric and orthogonal), $M = U "diag"(3, 1) U^T$, so $P = "diag"(sqrt(3), 1) U^T$. A triangular choice also works: $P = mat(sqrt(2), -1\/sqrt(2); 0, sqrt(3\/2))$.]
  #exercise[Show that a positive semidefinite $T$ has a unique positive semidefinite square root.][Existence: $U sqrt(D) U^*$. Uniqueness: a positive semidefinite $R$ with $R^2 = T$ preserves each eigenspace of $T$ (it commutes with $T$), and on the $lambda$-eigenspace $R$ is diagonalisable with eigenvalues whose squares are $lambda$, all $>= 0$, so $R = sqrt(lambda)$ there.]
  #exercise[Show that $A^* A$ is positive semidefinite for every matrix $A$, and positive definite exactly when the columns of $A$ are independent.][$[v]^* A^* A [v] = ||A [v]||^2 >= 0$, with equality only for $A [v] = 0$.]
]
