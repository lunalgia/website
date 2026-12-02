// course: Algebra 1, lecture: 22, date: 2026-10-06
// Source: Board work/2026-10-06.pdf. The board opened with the proof of the
// independence of eigenspaces, which is placed in Lecture 21 (thm:indep-eigen).
#import "../style.typ": *

== Nilpotent operators <sec:nilpotent>
#lecture(22)[Tuesday 6 October 2026]
#note[Quiz next Monday, 12 October; the syllabus was announced on Thursday.]

Let us collect what we know. $T$ is an operator on $V$, of dimension $n$ over $F$.

- $v$ is an eigenvector of $T$ exactly when $v != 0$ and $v in ker(lambda I - T)$ for some $lambda in F$.
- $lambda$ is an eigenvalue exactly when $ker(lambda I - T) != 0$, exactly when $p_T (lambda) = 0$.
- Eigenspaces for distinct eigenvalues are independent (@thm:indep-eigen), so $T$ is diagonalisable exactly when
  $ V = plus.o.big_(lambda in F) ker(lambda I - T), quad "that is," quad dim V = sum_(lambda in F) dim ker(lambda I - T). $

The characteristic polynomial carries two familiar numbers.

#proposition[
$ p_T (x) = x^n - (tr T) x^(n - 1) + dots.c + (-1)^n det T, $
where $tr T$ is the trace of the matrix of $T$ in any basis. In particular the trace, like the determinant, does not depend on the basis.
] <prop:charpoly-coeffs>

#proof[
We showed in @sec:eigen that $p_T$ does not depend on the basis; here is the computation once more, with all steps:
$ det(x I - P^(-1) A P) = det(P^(-1) (x I - A) P) = det(P)^(-1) det(x I - A) det(P) = det(x I - A). $
Setting $x = 0$ gives the constant term $p_T (0) = det(-A) = (-1)^n det A$. For the coefficient of $x^(n - 1)$, look at the defining sum of $det(x I - A)$. A permutation $sigma != "id"$ moves at least two indices, so its product contains at most $n - 2$ diagonal entries $x - a_(i i)$, and has degree at most $n - 2$. So the two top coefficients come from the identity alone, that is, from $product_i (x - a_(i i)) = x^n - (sum_i a_(i i)) x^(n - 1) + dots.c$.
]

A polynomial of degree $n$ over a field has at most $n$ roots, so $T$ has at most $n$ distinct eigenvalues; and if it has $n$, it is diagonalisable (@cor:distinct-diag), though not conversely.

=== The shift

We saw that nilpotent operators are hardly ever diagonalisable (@prop:nilpotent-diag). Since diagonal form is out of reach for them, what is the simplest form they can take? Here is the basic example.

#definition[
An operator $T$ is _nilpotent_ if $T^N = 0$ for some $N >= 1$.
]

#example[The shift][
Let $J$ be the $n times n$ matrix with $1$'s just above the diagonal and $0$ elsewhere:
$ J = mat(0, 1, , 0; , 0, dots.down, ; , , dots.down, 1; 0, , , 0), quad 0 arrow.l.long^J e_1 arrow.l.long^J e_2 arrow.l.long^J dots.c arrow.l.long^J e_n. $
That is, $J e_1 = 0$ and $J e_i = e_(i - 1)$ for $i >= 2$. Each application of $J$ moves every basis vector one step down the chain, so $J^k e_i = e_(i - k)$ (or $0$ if $i <= k$). Hence $J^n = 0$, while $J^(n - 1) e_n = e_1 != 0$.
] <ex:shift>

=== Four claims

The board set out a programme for the rest of the week. $T$ is an operator on $V$ with $dim V = n$.

- _(A)_ If $T$ is nilpotent and diagonalisable, then $T = 0$.
- _(B)_ The following are equivalent:
  #enum(numbering: "(i)",
    [$T$ is nilpotent;],
    [$T$ has a triangular matrix (upper or lower) with $0$'s on the diagonal, in some basis;],
    [$p_T (x) = x^n$;],
    [$T^n = 0$.])
- _(C)_ $p_T (x)$ factors into linear factors over $F$ if and only if $T$ has a triangular matrix in some basis.
- _(D)_ For any operator $T$ there is the _Fitting decomposition_ $V = ker(T^infinity) plus.o "im"(T^infinity)$, where $T^infinity$ means a high enough power of $T$.

Claim (A) is @prop:nilpotent-diag. Here is another proof, through eigenvalues, which says more: every eigenvalue of a nilpotent operator is $0$. If $T v = lambda v$ with $v != 0$, then $T^k v = lambda^k v$, and for $k = N$ this is $0 = lambda^N v$, so $lambda^N = 0$ and $lambda = 0$. A diagonalisable operator with all eigenvalues $0$ has the diagonal matrix $0$.

In (B), the implication (iv) $==>$ (i) is the definition, and (ii) $==>$ (iii) holds because $x I - A$ is triangular with every diagonal entry equal to $x$, so its determinant is $x^n$. Here is (ii) $==>$ (iv).

#proof[(ii) $==>$ (iv)][
Suppose the matrix of $T$ in the basis $v_1, dots, v_n$ is strictly upper triangular:
$ T v_1 = 0, quad T v_2 = a_12 v_1, quad T v_3 = a_13 v_1 + a_23 v_2, quad dots $
Write $V_i = "span"(v_1, dots, v_i)$, with $V_0 = 0$. Then $T$ maps $V_i$ into $V_(i - 1)$, so $T^i$ maps $V_i$ to $0$. In particular $T^n$ maps $V_n = V$ to $0$.
]

What remains is (i) $==>$ (ii), and this needs an idea: we must construct a good basis for a nilpotent operator. The idea suggested on the board is to look at one of the chains of subspaces that a nilpotent $T$ produces and extend a basis along it,
$ V supset T(V) supset T^2 (V) supset dots.c supset T^N (V) = 0, $
or
$ 0 subset ker T subset ker T^2 subset dots.c subset ker T^N = V. $
We were asked to try (B), (C) and (D) before the next lecture. They are proved in @sec:triangular and @sec:fitting.

#exc[
  #exercise[Find the trace, the determinant and the characteristic polynomial of $mat(1, 2, 0; 0, 1, 3; 1, 0, 1)$.][Trace $3$, determinant $1 dot 1 - 2 dot (0 - 3) = 7$. The coefficient of $x$ is the sum of the principal $2 times 2$ minors, $1 + 1 + 1 = 3$, so $p(x) = x^3 - 3 x^2 + 3 x - 7$.]
  #exercise[Show that $tr(A B) = tr(B A)$, and deduce again that similar matrices have the same trace.][$tr(A B) = sum_(i, j) a_(i j) b_(j i) = tr(B A)$. Then $tr(P^(-1) (A P)) = tr((A P) P^(-1)) = tr A$.]
  #exercise[Show that if $N$ is nilpotent then $I - N$ is invertible, with inverse $I + N + N^2 + dots.c + N^(k - 1)$ when $N^k = 0$.][$(I - N)(I + N + dots.c + N^(k - 1)) = I - N^k = I$.]
]
