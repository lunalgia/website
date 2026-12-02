// course: Algebra 1, lecture: 20, date: 2026-09-29
// Source: Board work/2026-09-29.pdf.
#import "../style.typ": *

== Eigenvalues and the characteristic polynomial <sec:eigen>
#lecture(20)[Tuesday 29 September 2026]

From now on $V$ is a finite dimensional vector space over a field $F$, and $T$ is an operator on $V$. We want a basis $B = (v_1, dots, v_n)$ in which the matrix of $T$ is diagonal, $"diag"(lambda_1, dots, lambda_n)$. Since the $i$-th column of the matrix is $[T v_i]_B$, this means exactly
$ T v_1 = lambda_1 v_1, quad dots, quad T v_n = lambda_n v_n. $
If such a basis exists, $T$ is called _diagonalisable_. For $V = F^n$ and $T v = A v$ this is the computation at the end of @sec:fields: with $P = [v_1 dots.c v_n]$,
$ A P = [A v_1 dots.c A v_n], quad P D = [v_1 dots.c v_n] mat(lambda_1, , 0; , dots.down, ; 0, , lambda_n) = [lambda_1 v_1 dots.c lambda_n v_n], $
so $P^(-1) A P = D$ exactly when $A v_i = lambda_i v_i$ for each $i$. So to diagonalise $T$ we must solve the equation $T v = lambda v$, for the scalar $lambda$ and for a _nonzero_ vector $v$, and hope to find enough solutions to make a basis.

=== Eigenvectors

#definition[
A vector $v in V$ is an _eigenvector_ of $T$ if $v != 0$ and $T v = lambda v$ for some $lambda in F$. The scalar $lambda$ is then the _eigenvalue_ of $T$ belonging to $v$, and $v$ is a $lambda$-eigenvector.
] <def:eigen>

The condition $v != 0$ is there because $T 0 = lambda 0$ for every $lambda$, which tells us nothing. A basis of $V$ made of eigenvectors of $T$ is an _eigenbasis_; so $T$ is diagonalisable exactly when $V$ has an eigenbasis.

How do we find eigenvalues? Here is the key rewriting. Since $lambda v = lambda I v$,
$ T v = lambda v <==> T v - lambda v = 0 <==> (T - lambda I) v = 0 <==> v in ker(T - lambda I). $
So the eigenvectors with eigenvalue $lambda$ are the nonzero vectors of a kernel, and we know how to find kernels.

#definition[
For $lambda in F$, the _$lambda$-eigenspace_ of $T$ is $ker(T - lambda I)$.
]

It is a subspace, being a kernel; it is nonzero exactly when $lambda$ is an eigenvalue; and its nonzero vectors are the $lambda$-eigenvectors. The question "is $lambda$ an eigenvalue?" has become a question about whether a matrix is invertible, which the determinant answers.

#theorem[
The following are equivalent:
+ $lambda$ is an eigenvalue of $T$;
+ $ker(T - lambda I) != 0$;
+ $T - lambda I$ is not invertible;
+ $det(lambda I - T) = 0$.
] <thm:eigen-det>

#proof[
(a) $<==>$ (b) is the rewriting above. (b) $<==>$ (c) because an operator on a finite dimensional space is invertible exactly when it is injective (@sec:fields). (c) $<==>$ (d) is @thm:det-invertible, together with $det(lambda I - T) = (-1)^n det(T - lambda I)$.
]

So to find the eigenvalues, treat $lambda$ as an unknown, write down the matrix of $lambda I - T$, compute its determinant, and find the values of $lambda$ that make it zero. The determinant is a polynomial in $lambda$, by the formula of @def:det.

#definition[
The _characteristic polynomial_ of $T$ is $p_T (x) = det(x I - T)$, a polynomial in the variable $x$. Its roots in $F$ are the eigenvalues of $T$.
] <def:charpoly>

#remark[
The two conventions $det(x I - A)$ and $det(A - x I)$ differ by the sign $(-1)^n$ and have the same roots; $det(x I - A)$ has leading coefficient $1$. For a $2 times 2$ matrix,
$ det(x I - A) = x^2 - (tr A) x + det A, $
where $tr A = a_11 + a_22$ is the _trace_. The characteristic polynomial does not depend on the basis used to compute it, since $x I - P^(-1) A P = P^(-1) (x I - A) P$ has the same determinant as $x I - A$ (@sec:fields).
]

=== Two examples

#example[The Fibonacci matrix][
For $A = mat(1, 1; 1, 0)$,
$ det(x I - A) = det mat(x - 1, -1; -1, x) = x(x - 1) - 1 = x^2 - x - 1. $
The roots are $(1 plus.minus sqrt(5))\/2$, the numbers $phi$ and $psi$ of @sec:fibonacci-det. The eigenvectors are the nonzero vectors of $ker(A - phi I)$ and $ker(A - psi I)$, which we found there: $(phi, 1)^T$ and $(psi, 1)^T$.
]

#example[A rotation][
Let $T$ be the rotation of $RR^2$ by $pi\/2$, with matrix $R = mat(0, -1; 1, 0)$. Then
$ det(x I - R) = det mat(x, 1; -1, x) = x^2 + 1, $
which has no root in $RR$. This is what the picture predicts: a rotation by $pi\/2$ moves every nonzero vector off its own line, so no line is mapped to itself, and there is no eigenvector.
] <ex:rotation>

The failure in the last example is a failure of the field. Let the same matrix act on $CC^2$. Then $x^2 + 1 = (x - i)(x + i)$, and $T$ has the eigenvalues $i$ and $-i$.

#computation[The rotation, diagonalised over $CC$][
$R - i I = mat(-i, -1; 1, -i)$. Its second row is $i$ times its first, so its kernel is given by the single equation $-i x - y = 0$, that is $y = -i x$, and $w_1 = (1, -i)^T$ is an $i$-eigenvector. Similarly $R + i I = mat(i, -1; 1, i)$ has kernel given by $y = i x$, and $w_2 = (1, i)^T$ is a $(-i)$-eigenvector.

_Check._ $R w_1 = (i, 1)^T = i (1, -i)^T$.

$w_1$ and $w_2$ are not proportional, so they form a basis of $CC^2$, and with $P = mat(1, 1; -i, i)$,
$ P^(-1) mat(0, -1; 1, 0) P = mat(i, 0; 0, -i). $
] <comp:rotation-C>

Why could $w_1$ and $w_2$ not be proportional? If $w_2 = c w_1$, then $T w_2 = c T w_1 = c i w_1 = i w_2$, while also $T w_2 = -i w_2$; so $2 i w_2 = 0$ and $w_2 = 0$, which is impossible. The argument used only that the two eigenvalues are different, and it generalises.

#question[
Show that eigenvectors with distinct eigenvalues are linearly independent, and more generally that eigenspaces for distinct eigenvalues are independent subspaces in the sense of @def:independent-subspaces.
]

This is proved in @sec:diagonalise (@thm:indep-eigen). With it we can redo the oblique reflection of @comp:oblique and see where its basis came from.

#computation[The oblique reflection, found][
For $A = mat(-3, 2, 2; -2, 2, 1; -2, 1, 2)$ one computes $det(x I - A) = (x - 1)^2 (x + 1)$.

_Check._ The trace is $1 = 1 + 1 - 1$ and the determinant is $-1 = 1 dot 1 dot (-1)$, as the factorisation requires.

The matrix $A - I = mat(-4, 2, 2; -2, 1, 1; -2, 1, 1)$ has rank $1$: every row is a multiple of $(2, -1, -1)$. So the $1$-eigenspace is the plane $2 x - y - z = 0$, of dimension $2$, spanned by $v_1$ and $v_2$. The matrix $A + I = mat(-2, 2, 2; -2, 3, 1; -2, 1, 3)$ has rank $2$, and its kernel is spanned by $v_3 = (2, 1, 1)^T$. The two eigenspaces are independent and their dimensions add to $3$, so $RR^3 = ("plane") plus.o ("line")$ by @prop:two-of-three, as found in @sec:internal-sums.
]
