// course: Algebra 1, lecture: 23, date: 2026-10-07
// Source: Board work/2026-10-07.pdf.
#import "../style.typ": *

== Triangular form <sec:triangular>
#lecture(23)[Wednesday 7 October 2026]

To test whether an operator $T$ on $V$ is diagonalisable, we find the roots of $p_T (x) = det(x I - T)$ and then a basis of $ker(lambda I - T)$ for each root $lambda$. By @cor:diag-criterion and @thm:indep-eigen, $T$ is diagonalisable exactly when
+ $p_T (x)$ factors into linear factors over $F$, and
+ $dim V = sum_(lambda in F) dim ker(lambda I - T)$.

(Condition (b) implies (a): in an eigenbasis the matrix is diagonal and $p_T$ is the product of the $x - lambda_i$. It is listed separately because it is the first thing that can fail.) So diagonalisation can fail for two different reasons.

- _Not enough eigenvalues_: $p_T$ does not factor fully. This is a defect of the field, and it is cured by enlarging the field, as for the rotation over $CC$ in @comp:rotation-C. Over $CC$ every polynomial factors fully.
- _Not enough eigenvectors_: some eigenvalue has an eigenspace that is too small, so the dimensions add up to less than $dim V$. Enlarging the field does not help: $N = mat(0, 1; 0, 0)$ is diagonalisable over no field.

From now on we assume that $p_T$ factors fully, and study the second kind of failure. If a diagonal matrix is out of reach, a triangular one is the next best thing, and the first result says that it is always within reach.

=== The triangular form

#theorem[
$p_T (x)$ factors into linear factors over $F$ if and only if $T$ has an upper triangular matrix in some basis. The diagonal entries of such a matrix are then the roots of $p_T$, each repeated as often as it occurs in $p_T$.
] <thm:triangular>

#proof[
If the matrix of $T$ is upper triangular with diagonal $a_11, dots, a_(n n)$, then $p_T (x) = product_i (x - a_(i i))$, as $x I - A$ is triangular.

Conversely, suppose $p_T (x) = (x - lambda_1) dots.c (x - lambda_n)$; we argue by induction on $n = dim V$, the case $n = 1$ being clear. Since $lambda_1$ is a root of $p_T$, it is an eigenvalue; let $v_1$ be a $lambda_1$-eigenvector, and extend it to a basis $v_1, v_2, dots, v_n$ of $V$. Since $T v_1 = lambda_1 v_1$, the first column of the matrix of $T$ in this basis is $(lambda_1, 0, dots, 0)^T$:
$ A = mat(lambda_1, *; 0, B; augment: #(hline: 1, vline: 1)), $
where $*$ is a row of $n - 1$ entries and $B$ is $(n - 1) times (n - 1)$. Expanding $det(x I - A)$ along the first column,
$ (x - lambda_1) dots.c (x - lambda_n) = p_A (x) = (x - lambda_1) p_B (x), $
and cancelling $x - lambda_1$ (polynomials over a field have no zero divisors) gives $p_B (x) = (x - lambda_2) dots.c (x - lambda_n)$. By induction, applied to the operator $y |-> B y$ on $F^(n - 1)$, there is an invertible $Q$ with $Q^(-1) B Q$ upper triangular, with diagonal $lambda_2, dots, lambda_n$. Let
$ P = mat(1, 0; 0, Q; augment: #(hline: 1, vline: 1)), quad P^(-1) = mat(1, 0; 0, Q^(-1); augment: #(hline: 1, vline: 1)). $
Multiplying in blocks,
$ P^(-1) A P = mat(1, 0; 0, Q^(-1); augment: #(hline: 1, vline: 1)) mat(lambda_1, *; 0, B; augment: #(hline: 1, vline: 1)) mat(1, 0; 0, Q; augment: #(hline: 1, vline: 1)) = mat(lambda_1, * Q; 0, Q^(-1) B Q; augment: #(hline: 1, vline: 1)), $
which is upper triangular with diagonal $lambda_1, lambda_2, dots, lambda_n$.
]

#remark[
What is $B$? It is not the restriction of $T$ to $"span"(v_2, dots, v_n)$, since $T$ need not map that span into itself; the row $*$ records how much of $T v_j$ lies along $v_1$. It is the matrix of "apply $T$, then forget the $v_1$-component", an operator on $"span"(v_2, dots, v_n)$. The proof only needs it as a matrix.
]

Over $CC$, then, every operator has a triangular matrix. With $lambda_i = 0$ for all $i$, the theorem gives (ii) $<==>$ (iii) of claim (B) in @sec:nilpotent: $p_T = x^n$ exactly when $T$ has a triangular matrix with $0$'s on the diagonal.

=== Nilpotent operators

The remaining implication of (B) is that a nilpotent $T$ has such a matrix. It is now a consequence of @thm:triangular, if we can show $p_T = x^n$; but it is more instructive to construct the basis directly, and the construction will give $T^n = 0$ as well.

For any operator $T$, the kernels of its powers increase:
$ 0 subset ker T subset ker T^2 subset ker T^3 subset dots.c, $
since $T^k v = 0$ implies $T^(k + 1) v = T(T^k v) = 0$. If $T$ is nilpotent, the chain eventually reaches $V$.

#lemma[
If $ker T^k = ker T^(k + 1)$, then $ker T^k = ker T^(k + j)$ for every $j >= 0$: once the chain stops growing, it stops for good.
] <lem:kernel-chain>

#proof[
By induction on $j$; the cases $j = 0, 1$ are given. Suppose $ker T^k = ker T^(k + j)$ and let $v in ker T^(k + j + 1)$. Then $T^(k + 1) (T^j v) = 0$, so $T^j v in ker T^(k + 1) = ker T^k$, so $T^(k + j) v = 0$, that is $v in ker T^(k + j) = ker T^k$.
]

So the dimensions $dim ker T^i$ strictly increase as long as the chain grows, and then stay constant. They cannot exceed $n = dim V$, so they increase at most $n$ times, and the chain is constant from $ker T^n$ on. If $T$ is nilpotent the final value is $V$, so $ker T^n = V$:

#corollary[
If $T$ is nilpotent on $V$, then $T^(dim V) = 0$.
] <cor:nilpotent-power>

This is (i) $==>$ (iv) of (B). For (i) $==>$ (ii), build a basis along the chain: take a basis of $ker T$, extend it to a basis of $ker T^2$, extend that to a basis of $ker T^3$, and so on, up to $ker T^n = V$. Since $T$ maps $ker T^(i + 1)$ into $ker T^i$, a vector added at stage $i + 1$ is sent to a combination of vectors from stages $i$ and earlier, all of which come earlier in the list. So the matrix of $T$ in this basis is strictly upper triangular. This completes the proof of (B):

#theorem[
For an operator $T$ on $V$ with $dim V = n$, the following are equivalent:
#enum(numbering: "(i)",
  [$T$ is nilpotent;],
  [$T$ has a strictly upper triangular matrix in some basis;],
  [$p_T (x) = x^n$;],
  [$T^n = 0$.])
] <thm:nilpotent-equiv>

#computation[A basis along the kernel chain][
Let $T$ act on $RR^3$ by $A = mat(0, 1, 1; 0, 0, 1; 0, 0, 0)$. Then $A^2 = mat(0, 0, 1; 0, 0, 0; 0, 0, 0)$ and $A^3 = 0$. The chain is
$ ker A = "span"(e_1) subset ker A^2 = "span"(e_1, e_2) subset ker A^3 = RR^3. $
The standard basis already runs along the chain, and the matrix is strictly upper triangular, as it should be. For a less obvious case, take $A' = mat(1, 1; -1, -1)$: $A'^2 = 0$, $ker A' = "span"((1, -1)^T)$, and extending by $e_1$ gives the basis $((1, -1)^T, e_1)$, in which $A' e_1 = (1, -1)^T$ is the first basis vector, so the matrix is $mat(0, 1; 0, 0)$.
]

#exc[
  #exercise[Find an upper triangular matrix similar to $mat(3, 1; -1, 1)$.][$p(x) = x^2 - 4 x + 4 = (x - 2)^2$. An eigenvector is $(1, -1)^T$. In the basis $(1, -1)^T, e_1$: $A e_1 = (3, -1)^T = (1, -1)^T + 2 e_1$, so the matrix is $mat(2, 1; 0, 2)$.]
  #exercise[Show that the trace of a nilpotent matrix is $0$, and give a $2 times 2$ matrix of trace $0$ that is not nilpotent.][Its characteristic polynomial is $x^n$, whose $x^(n - 1)$ coefficient $-tr A$ is $0$ (@prop:charpoly-coeffs). $"diag"(1, -1)$.]
]
