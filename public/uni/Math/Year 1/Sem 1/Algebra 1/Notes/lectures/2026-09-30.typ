// course: Algebra 1, lecture: 21, date: 2026-09-30
// Source: Board work/2026-09-30.pdf. The proof of the independence of
// eigenvectors was written on the board at the start of Lecture 22; it is
// placed here, next to the statement.
#import "../style.typ": *

== Diagonalisation <sec:diagonalise>
#lecture(21)[Wednesday 30 September 2026]

Let $T$ be an operator on a finite dimensional $V$ over $F$. By @sec:eigen,
$ T "is diagonalisable" & <==> "the matrix of" T "is diagonal in some basis" \
& <==> V "has a basis of eigenvectors of" T. $
For a square matrix $A$, regarded as the operator $v |-> A v$ on $F^n$, this reads: $A$ is diagonalisable exactly when there is an invertible $P$ with $P^(-1) A P$ diagonal, and then the columns of $P$ are an eigenbasis.

=== The recipe

+ Find the eigenvalues: the roots of the characteristic equation $det(x I - T) = 0$.
+ For each eigenvalue $lambda$, find a basis of the $lambda$-eigenspace $ker(lambda I - T)$ by row reduction.
+ Put all these bases together. If the result is a basis of $V$, it is an eigenbasis, and $T$ is diagonalisable.

Step 3 hides a question: when are the vectors collected in step 3 independent, and when are there enough of them? The theorem of this lecture answers the first part completely.

#theorem[
Let $v_1, dots, v_k$ be eigenvectors of $T$ with distinct eigenvalues $lambda_1, dots, lambda_k$. Then $v_1, dots, v_k$ are linearly independent. More generally, if $w_i in ker(T - lambda_i I)$ for each $i$ and
$ w_1 + dots.c + w_k = 0, $
then every $w_i = 0$: eigenspaces for distinct eigenvalues are independent subspaces.
] <thm:indep-eigen>

The idea is the one we used for the rotation in @sec:eigen: apply $T$, which multiplies each piece by its own eigenvalue, and compare with the original relation to eliminate one piece.

#proof[
We prove the second statement, by induction on $k$; the first follows because a nontrivial relation $sum c_i v_i = 0$ would give pieces $w_i = c_i v_i$, not all zero. For $k = 1$ there is nothing to prove. Suppose
$ w_1 + w_2 + dots.c + w_k = 0. quad (1) $
Applying $T$ gives
$ lambda_1 w_1 + lambda_2 w_2 + dots.c + lambda_k w_k = 0. quad (2) $
Subtracting $lambda_1$ times (1) from (2) removes $w_1$:
$ (lambda_2 - lambda_1) w_2 + dots.c + (lambda_k - lambda_1) w_k = 0. $
Each $(lambda_j - lambda_1) w_j$ still lies in the $lambda_j$-eigenspace, so by induction $(lambda_j - lambda_1) w_j = 0$ for $j = 2, dots, k$. Since $lambda_j != lambda_1$, every $w_j = 0$ for $j >= 2$, and then $w_1 = 0$ by (1).
]

(Applying $T - lambda_1 I$ to (1) does the subtraction in one step.)

#corollary[
Let $E_1, dots, E_k$ be the eigenspaces of $T$ for its distinct eigenvalues. Then $T$ is diagonalisable if and only if
$ dim E_1 + dots.c + dim E_k = dim V. $
] <cor:diag-criterion>

#proof[
By @thm:indep-eigen the sum $E_1 + dots.c + E_k$ is direct, so its dimension is $sum dim E_i$, and the union of bases of the $E_i$ is a basis of it (@sec:direct-sums). If $sum dim E_i = dim V$, this sum is all of $V$ (@cor:subspace-dim), and the union of the bases is an eigenbasis. Conversely, an eigenbasis lies in $E_1 + dots.c + E_k$, so this sum is $V$ and the dimensions add up to $dim V$.
]

#corollary[
If $dim V = n$ and $T$ has $n$ distinct eigenvalues, then $T$ is diagonalisable.
] <cor:distinct-diag>

#proof[
Each of the $n$ eigenspaces has dimension at least $1$, and their dimensions add up to at most $n$, so each has dimension exactly $1$ and the sum is $n$.
]

#caution[
The converse of @cor:distinct-diag is false. The identity and the zero operator are diagonal, with a single eigenvalue. Repeated eigenvalues are allowed; what can go wrong with them is that the eigenspace is too small, as in the examples below.
]

A useful special case: the eigenvalues of a triangular matrix are its diagonal entries $a_11, dots, a_(n n)$, because $x I - A$ is again triangular, and the determinant of a triangular matrix is the product of its diagonal entries (@sec:det-exist), so $p_A (x) = product_i (x - a_(i i))$.

=== Examples

#example[A reflection][
$A = mat(0, 1; 1, 0)$ has $det(x I - A) = x^2 - 1$, eigenvalues $1$ and $-1$, and eigenbasis $(1, 1)^T, (1, -1)^T$. Geometrically, it is the reflection in the line $y = x$: it fixes that line and reverses the perpendicular line $y = -x$.
]

#computation[Five matrices to diagonalise][
_(i)_ $A = mat(2, 2; 1, 3)$: $det(x I - A) = x^2 - 5 x + 4 = (x - 1)(x - 4)$. For $x = 1$, $A - I = mat(1, 2; 1, 2)$ and the eigenvector is $(2, -1)^T$. For $x = 4$, $A - 4 I = mat(-2, 2; 1, -1)$ and the eigenvector is $(1, 1)^T$. Two distinct eigenvalues: diagonalisable over $RR$.

_(ii)_ $R = mat(c, s; -s, c)$ with $c = cos theta$, $s = sin theta$, $theta != 0, pi$, the rotation by $-theta$: $det(x I - R) = x^2 - 2 c x + 1$, with discriminant $4(c^2 - 1) = -4 s^2 < 0$. No real eigenvalues, so not diagonalisable over $RR$. Over $CC$ the eigenvalues are $c plus.minus i s = e^(plus.minus i theta)$, distinct, so it is diagonalisable over $CC$, with eigenvectors $(1, plus.minus i)^T$.

_(iii)_ $B = mat(-2, 0, 1; -5, 3, 1; 4, -2, -1)$: $det(x I - B) = x (x - 3)(x + 3)$. Eigenvectors: $(1, 1, 2)^T$ for $0$, $(1, -8, 5)^T$ for $3$, $(-1, -1, 1)^T$ for $-3$. Three distinct eigenvalues: diagonalisable.

_(iv)_ $U = mat(1, 4, 5; 0, 2, 6; 0, 0, 3)$ is triangular, with $det(x I - U) = (x - 1)(x - 2)(x - 3)$. Three distinct eigenvalues: diagonalisable.

_(v)_ $U' = mat(1, 4, 5; 0, 1, 6; 0, 0, 3)$ has eigenvalues $1, 1, 3$. Now $U' - I = mat(0, 4, 5; 0, 0, 6; 0, 0, 2)$ has rank $2$, so the $1$-eigenspace has dimension $1$ (it is spanned by $e_1$), and the $3$-eigenspace has dimension $1$. The dimensions add up to $2 < 3$, so $U'$ is not diagonalisable.

_Check_ of (iii): $B (1, 1, 2)^T = (-2 + 2, -5 + 3 + 2, 4 - 2 - 2)^T = 0$, and $B(-1, -1, 1)^T = (2 + 1, 5 - 3 + 1, -4 + 2 - 1)^T = (3, 3, -3)^T = -3 (-1, -1, 1)^T$.
] <comp:five>

Compare (iv) and (v). They have the same shape, and differ only in that (v) has a repeated eigenvalue, whose eigenspace is too small. A repeated eigenvalue is what makes this failure possible.

=== Nilpotent operators

#definition[
An operator or square matrix $N$ is _nilpotent_ if $N^k = 0$ for some $k >= 1$.
]

The matrix of @nex:N is nilpotent, and we saw that it is not diagonalisable. Its only eigenvalue is $0$, so a diagonal form would be $"diag"(0, 0) = 0$, and $N != 0$. This is a general fact.

#proposition[
A nilpotent operator that is diagonalisable is $0$.
] <prop:nilpotent-diag>

#proof[
Let $N^k = 0$ and suppose $P^(-1) N P = D$ is diagonal. Then $D^k = P^(-1) N^k P = 0$, so each diagonal entry $d$ of $D$ has $d^k = 0$, and $d = 0$ since a field has no nonzero nilpotent elements. So $D = 0$ and $N = P D P^(-1) = 0$.
]

Nilpotent operators are, in a sense, the opposite of diagonalisable ones, and @sec:nilpotent studies them.

#exc[
  #exercise[Diagonalise $mat(4, -2; 1, 1)$, that is, find $P$ and $D$ with $P^(-1) A P = D$.][$det(x I - A) = x^2 - 5 x + 6 = (x - 2)(x - 3)$. Eigenvectors: $(1, 1)^T$ for $2$, $(2, 1)^T$ for $3$. $P = mat(1, 2; 1, 1)$, $D = "diag"(2, 3)$.]
  #exercise[For which $a$ is $mat(1, a; 0, 1)$ diagonalisable?][Only for $a = 0$: the eigenvalue $1$ is repeated, and $A - I = mat(0, a; 0, 0)$ has a $2$-dimensional kernel only when $a = 0$.]
  #exercise[Show that $A$ and $A^T$ have the same characteristic polynomial, but give an example where their eigenspaces for the same eigenvalue differ.][$det(x I - A^T) = det((x I - A)^T) = det(x I - A)$. For $A = mat(0, 1; 0, 0)$ the $0$-eigenspace of $A$ is spanned by $e_1$ and that of $A^T$ by $e_2$.]
]
