// course: Algebra 1, lecture: 31, date: 2026-11-05
// Source: Board work/2026-11-05.pdf.
#import "../style.typ": *

== The adjoint <sec:adjoint>
#lecture(31)[Thursday 5 November 2026]
#note[Test 2 was on Friday 30 October.]

Let $V$ be a finite dimensional inner product space over $F = CC$ (or $RR$, where every conjugation below does nothing). Write $[v]$ for the coordinates of $v$ in an orthonormal basis, and recall from @sec:hermitian that
$ ⟨v, w⟩ = [v]^* [w], quad M^* = overline(M)^T. $
In @sec:hermitian the conditions "unitary" and "Hermitian" became $A^* A = I$ and $A^* = A$ for the matrix of $T$. Both involve $A^*$, which suggests that $A^*$ should be the matrix of an operator in its own right.

#definition[
Let $T$ be any operator on $V$, and $M$ its matrix in an orthonormal basis $B$. The _adjoint_ $T^*$ is the operator whose matrix in the same basis is $M^*$.
] <def:adjoint>

Does this depend on the choice of $B$? Let $B' = B P$ be another orthonormal basis. The columns of $P$ are the coordinates of the new basis vectors in the old orthonormal basis, so they are orthonormal for the standard inner product of $CC^n$, that is, $P^* P = I$, and $P^(-1) = P^*$. By @sec:change-basis, the matrix of $T$ in $B'$ is $P^(-1) M P = P^* M P$. The adjoint defined using $B$ has matrix $M^*$ in $B$, hence $P^* M^* P$ in $B'$. The adjoint defined using $B'$ has matrix $(P^* M P)^*$ in $B'$. These agree, since $(A B)^* = B^* A^*$ and $(A^*)^* = A$ give
$ (P^* M P)^* = P^* M^* P^(**) = P^* M^* P. $
So $T^*$ is well defined.

#theorem[
For every operator $T$ and all $v, w in V$,
$ ⟨T v, w⟩ = ⟨v, T^* w⟩. $
And $T^*$ is the only operator with this property.
] <thm:adjoint>

#proof[
In coordinates,
$ ⟨T v, w⟩ = [T v]^* [w] = (M [v])^* [w] = [v]^* M^* [w] = [v]^* [T^* w] = ⟨v, T^* w⟩. $
If $S$ is another operator with $⟨T v, w⟩ = ⟨v, S w⟩$, then $⟨v, T^* w - S w⟩ = 0$ for all $v, w$. Taking $v = T^* w - S w$ gives $||T^* w - S w||^2 = 0$, so $S w = T^* w$ for every $w$.
]

So the identity $⟨T v, w⟩ = ⟨v, T^* w⟩$ could serve as a definition of $T^*$ that uses no basis at all; the theorem says that it determines $T^*$, and the matrix definition shows that it exists. Applying it twice, and using $T^(**) = T$, also $⟨T^* v, w⟩ = ⟨v, T w⟩$. A Hermitian (or symmetric) operator is one with $T^* = T$, which is why such operators are also called _self-adjoint_.

#example[
On $CC^2$ with the standard inner product, the adjoint of $T(z_1, z_2) = (z_1 + i z_2, 2 z_2)$ has matrix
$ mat(1, i; 0, 2)^* = mat(1, 0; -i, 2), $
so $T^*(z_1, z_2) = (z_1, -i z_1 + 2 z_2)$.
]

=== Three kinds of good operators

In terms of the adjoint, the conditions of @sec:hermitian take a compact form, and a third kind of operator appears next to the first two.

#figure(
  table(
    columns: 4,
    align: left + horizon,
    [], [unitary / orthogonal], [Hermitian / symmetric], [normal],
    [(1) in terms of $⟨,⟩$], [$⟨T v, T w⟩ = ⟨v, w⟩$], [$⟨T v, w⟩ = ⟨v, T w⟩$], [$⟨T v, T w⟩ = ⟨T^* v, T^* w⟩$],
    [(2) in terms of $T^*$], [$T^* T = I$], [$T^* = T$], [$T^* T = T T^*$],
    [(3) matrix in an orthonormal basis], [$M^* M = I$], [$M^* = M$], [$M^* M = M M^*$],
  ),
  kind: table,
)

#proposition[
In each column of the table, (1), (2) and (3) are equivalent.
] <prop:good-operators>

#proof[
(2) $<==>$ (3) because $T^*$ has matrix $M^*$, and a product of operators has the product matrix.

(2) $==>$ (1), using @thm:adjoint. Unitary: $⟨T v, T w⟩ = ⟨v, T^* T w⟩ = ⟨v, w⟩$. Hermitian: $⟨T v, w⟩ = ⟨v, T^* w⟩ = ⟨v, T w⟩$. Normal: $⟨T v, T w⟩ = ⟨v, T^* T w⟩ = ⟨v, T T^* w⟩ = ⟨T^* v, T^* w⟩$.

(1) $==>$ (2). The same computations show that (1) says $⟨v, X w⟩ = 0$ for all $v, w$, where $X$ is $T^* T - I$, $T - T^*$ or $T^* T - T T^*$ respectively. Taking $v = X w$ gives $||X w||^2 = 0$ for every $w$, so $X = 0$.
]

Unitary and Hermitian operators are normal: for a unitary $T$, $T^* = T^(-1)$ commutes with $T$, and for a Hermitian $T$, $T^* = T$.

=== The spectral theorems, and a key claim

The theorems we aim for: on a Hermitian space,
- $T$ is normal if and only if $V$ has an orthonormal basis of eigenvectors of $T$;
- $T$ is unitary if and only if there is such a basis and every eigenvalue has $|lambda| = 1$;
- $T$ is Hermitian if and only if there is such a basis and every eigenvalue is real.

The implications "$<==$" are easy, as we will see. For "$==>$", the strategy is that of @sec:hermitian. Take an eigenvector $v$ of $T$, $T v = lambda v$, and let $W = CC v$. If $W^perp$ is $T$-stable, then the restriction of $T$ to $W^perp$ is again normal (check this with its matrix, as in @sec:spectral), and induction on $dim V$ finishes the proof, with $v$ added to an orthonormal eigenbasis of $W^perp$.

So everything rests on the stability of $W^perp$. Let $u in W^perp$, that is, $⟨v, u⟩ = 0$; we want $⟨v, T u⟩ = 0$. Moving $T$ across,
$ ⟨v, T u⟩ = ⟨T^* v, u⟩. $
If we knew that $v$ is also an eigenvector of $T^*$, with eigenvalue $overline(lambda)$, this would be $⟨overline(lambda) v, u⟩ = lambda ⟨v, u⟩ = 0$, and we would be done.

For unitary and Hermitian $T$ this is immediate. If $T$ is unitary, $T^* v = T^(-1) v = lambda^(-1) v = overline(lambda) v$, since $|lambda| = 1$. If $T$ is Hermitian, $T^* v = T v = lambda v = overline(lambda) v$, since $lambda$ is real. So the proofs of @sec:hermitian are special cases of this argument. For normal $T$ the claim is the subject of @sec:spectral.

#exc[
  #exercise[Show that $(S T)^* = T^* S^*$, $(S + T)^* = S^* + T^*$ and $(c T)^* = overline(c) T^*$.][Use the uniqueness in @thm:adjoint: $⟨S T v, w⟩ = ⟨T v, S^* w⟩ = ⟨v, T^* S^* w⟩$, and similarly for the others; $⟨c T v, w⟩ = overline(c) ⟨T v, w⟩ = ⟨v, overline(c) T^* w⟩$.]
  #exercise[Show that $ker T^* = ("im" T)^perp$.][$w in ker T^*$ exactly when $⟨v, T^* w⟩ = 0$ for all $v$, that is, $⟨T v, w⟩ = 0$ for all $v$.]
  #exercise[Is $mat(1, 1; 0, 1)$ normal? Is $mat(1, 1; -1, 1)$?][For the first, $M^* M = mat(1, 1; 1, 2)$ and $M M^* = mat(2, 1; 1, 1)$: not normal. For the second, $M^* M = M M^* = 2 I$: normal (it is $sqrt(2)$ times a rotation).]
]

#remark[Course matters][
The grades: in-semester $45$, end-semester $45$, and $10$ for the better of the two. In-semester counts the best $45$ of Test 1 ($15$), Test 2 ($15$), the quizzes ($3 times 5$) and the homework ($5$): the lowest of the quizzes and homework is dropped, or one test is weighted $10$. The remaining six classes are optional: next Wednesday to Friday, and Tuesday to Thursday of the last week.
]
