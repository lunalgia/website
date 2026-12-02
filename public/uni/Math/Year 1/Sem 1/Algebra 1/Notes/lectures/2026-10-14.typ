// course: Algebra 1, lecture: 26, date: 2026-10-14
// Source: Board work/2026-10-14.pdf. The board had "w = (c_1 v_1 + ... + c_n v_n)
// . v_i" on one line; the dot belongs to the next line.
#import "../style.typ": *

== Jordan form, and the dot product <sec:jordan>
#lecture(26)[Wednesday 14 October 2026]

Let $p_T (x) = (x - lambda_1)^(m_1) dots.c (x - lambda_r)^(m_r)$ for an operator $T$ on a finite dimensional $V$. The Jordan form is reached in three steps.

+ By @sec:gen-eigen, $V = plus.o.big_(i = 1)^r V_(lambda_i)^"gen"$ with $V_(lambda_i)^"gen" = ker(T - lambda_i I)^(m_i)$: the macro decomposition into $T$-stable subspaces.
+ For a nilpotent operator $N$ on any finite dimensional $W$, there is a decomposition $W = plus.o.big_(j = 1)^k W_j$ into $N$-stable subspaces such that each $W_j$ has a basis $e_1, dots, e_t$ forming a _chain_
  $ e_t stretch(|->)^N e_(t - 1) stretch(|->)^N dots.c stretch(|->)^N e_2 stretch(|->)^N e_1 stretch(|->)^N 0. $
  In this basis $N|_(W_j)$ is the shift of @ex:shift.
+ Applying (b) to $W = V_(lambda_i)^"gen"$ and $N = (T - lambda_i I)|_W$ splits each macro summand into micro summands, and gives a basis of $V$ in which $T$ is block diagonal with Jordan blocks $J_(lambda_i, d)$.

What remains is to prove (b), and to show that the block sizes are determined by $T$.

=== The block sizes are determined

#theorem[
Let $N$ be nilpotent, with a basis in which it is a direct sum of shifts, $k_d$ of them of size $d$ for each $d$. Then for every $i >= 1$,
$ dim ker N^i - dim ker N^(i - 1) = k_i + k_(i + 1) + dots.c = \#{"blocks of size" >= i}. $
In particular the numbers $k_d$ are determined by $N$.
] <thm:jordan-unique>

#proof[
The kernel of a block diagonal matrix is the direct sum of the kernels of the blocks, so $dim ker N^i$ is the sum over the blocks. A shift of size $t$ kills, after $i$ applications, the bottom $min(i, t)$ vectors of its chain $e_t |-> dots.c |-> e_1 |-> 0$. So
$ dim ker N & = k_1 + k_2 + k_3 + dots.c, \
dim ker N^2 & = k_1 + 2 (k_2 + k_3 + dots.c), \
dim ker N^3 & = k_1 + 2 k_2 + 3 (k_3 + k_4 + dots.c), $
and in general a block of size $t$ contributes $min(i, t)$ to $dim ker N^i$. Subtracting consecutive lines, a block of size $t$ contributes $1$ to $dim ker N^i - dim ker N^(i - 1)$ exactly when $t >= i$. Then $k_i$ is the difference of two consecutive such counts. The left side depends only on $N$, not on the basis, so the $k_d$ do not either.
]

Applied to $N = T - lambda I$ on $V_lambda^"gen"$, this gives the uniqueness of the Jordan form. In particular, the number of blocks for $lambda$ is $dim ker(T - lambda I)$, the geometric multiplicity.

=== Existence for nilpotent operators

The idea suggested on the board is induction on $dim W$, assuming the result for $"im" N$. Here is how it goes.

#theorem[
Every nilpotent operator $N$ on a finite dimensional space $W$ has a basis made of chains, that is, a basis in which its matrix is a direct sum of shifts.
] <thm:nilpotent-jordan>

#proof[
By induction on $dim W$; if $W = 0$ there is nothing to prove. Otherwise $N$ has a nonzero kernel (its only eigenvalue is $0$), so $"im" N != W$ by rank-nullity. The image is $N$-stable and $N$ is nilpotent on it, so by induction $"im" N$ has a basis made of chains
$ u_(j, t_j) |-> dots.c |-> u_(j, 1) |-> 0, quad j = 1, dots, k. $

_Lengthen each chain at the top._ The top vector $u_(j, t_j)$ lies in $"im" N$, so we may choose $w_j in W$ with $N w_j = u_(j, t_j)$.

_Add chains of length one at the bottom._ The bottom vectors $u_(1, 1), dots, u_(k, 1)$ are independent and lie in $ker N$. Extend them to a basis of $ker N$ by vectors $z_1, dots, z_s$; each $z$ is a chain of length $1$.

_Count._ The lengthened chains contain $dim "im" N + k$ vectors, and $s = dim ker N - k$. In all there are $dim "im" N + dim ker N = dim W$ vectors.

_Independence._ Take a relation among all these vectors and apply $N$. The $z$'s and the bottom vectors $u_(j, 1)$ are killed, and every other vector moves one step down its chain: $w_j |-> u_(j, t_j)$ and $u_(j, h) |-> u_(j, h - 1)$. The result is a relation among the basis of $"im" N$, so the coefficients of all the vectors that were not killed are $0$. What remains is a relation among the $u_(j, 1)$ and the $z$'s, which form a basis of $ker N$, so those coefficients are $0$ too.

So we have $dim W$ independent vectors, a basis of $W$, and it is made of chains.
]

#computation[A Jordan basis][
For $A = mat(2, 1, 1; 0, 2, 1; 0, 0, 3)$ of @sec:gen-eigen, on $V_2^"gen" = "span"(e_1, e_2)$ the operator $N = A - 2 I$ acts by $N e_2 = e_1$, $N e_1 = 0$. So $e_2 |-> e_1 |-> 0$ is a chain of length $2$. With $v_3 = (2, 1, 1)^T$ and $P = [e_1 thin e_2 thin v_3]$,
$ P^(-1) A P = mat(2, 1, 0; 0, 2, 0; 0, 0, 3), $
the Jordan form, with blocks $J_(2, 2)$ and $J_(3, 1)$.

_Check_ with @thm:jordan-unique: $dim ker(A - 2 I) = 1$ block for the eigenvalue $2$, and $dim ker (A - 2 I)^2 - dim ker(A - 2 I) = 2 - 1 = 1$ block of size at least $2$.
]

=== A new world: lengths and angles

We now turn to Level 2. We work over $RR$, and later over $CC$, and our vector spaces get more structure: a way to measure lengths and angles, modelled on the dot product. The questions are the familiar ones. What is a good basis? How do we find one? Which operators are interesting? The answers will be the Gram-Schmidt process, the orthogonal and unitary, self-adjoint and normal operators, and the spectral theorems for them. The key tool is the orthogonal complement.

#definition[
The _dot product_ of $v, w in RR^n$ is
$ v dot w = sum_(i = 1)^n v_i w_i = v^T w. $
The _length_ or _norm_ of $v$ is $||v|| = sqrt(v dot v)$, and $v$ and $w$ are _orthogonal_, $v perp w$, if $v dot w = 0$. For nonzero $v, w$, the _angle_ $theta in [0, pi]$ between them is defined by
$ cos theta = (v dot w)/(||v|| ||w||). $
] <def:dot>

For the angle to make sense, the right side must lie in $[-1, 1]$; this is the Cauchy-Schwarz inequality $|v dot w| <= ||v|| ||w||$, proved below. And in $RR^2$ and $RR^3$ this is the angle of geometry. Indeed, by the law of cosines in the triangle with sides $v$, $w$ and $v - w$,
$ ||v - w||^2 = ||v||^2 + ||w||^2 - 2 ||v|| ||w|| cos theta, $
where lengths are geometric lengths (which are the norms, by Pythagoras). Expanding the left side with the dot product gives $||v||^2 + ||w||^2 - 2 v dot w$, and comparing the two, $v dot w = ||v|| ||w|| cos theta$.

#proposition[
The dot product is
+ _bilinear_: $(alpha v + v') dot w = alpha (v dot w) + v' dot w$, and similarly in the second slot;
+ _symmetric_: $v dot w = w dot v$;
+ _positive definite_: $v dot v >= 0$ for every $v$, with equality only for $v = 0$.
] <prop:dot-properties>

#proof[
(a) and (b) are visible in the formula $sum v_i w_i$, and (c) holds because $v dot v = sum v_i^2$.
]

#definition[
An _inner product_ on a real vector space $V$ is a function $V times V -> RR$, $(v, w) |-> ⟨v, w⟩$, that is bilinear, symmetric and positive definite. A real vector space with an inner product is an _inner product space_.
] <def:inner-real>

Norms, orthogonality and angles are defined from $⟨,⟩$ exactly as from the dot product.

#theorem[Cauchy-Schwarz][
In an inner product space, $|⟨v, w⟩| <= ||v|| ||w||$, with equality if and only if $v$ and $w$ are dependent.
] <thm:cauchy-schwarz>

#proof[
If $w = 0$ both sides are $0$. Otherwise, for every $t in RR$,
$ 0 <= ⟨v - t w, v - t w⟩ = ||v||^2 - 2 t ⟨v, w⟩ + t^2 ||w||^2. $
A quadratic in $t$ that is never negative has discriminant at most $0$: $4 ⟨v, w⟩^2 - 4 ||v||^2 ||w||^2 <= 0$. Equality means that the quadratic has a real root $t$, that is, $v - t w = 0$.
]

Two more proofs are in @sec:inner and @sec:gram-schmidt.

#example[Inner products other than the dot product][
+ On polynomials, or on continuous functions on $[0, 1]$: $⟨f, g⟩ = integral_0^1 f(x) g(x) dif x$.
+ On $RR^n$: $⟨v, w⟩ = v^T M w$, for a symmetric matrix $M$ with $v^T M v > 0$ for all $v != 0$. For instance $M = "diag"(1, 2)$ gives $⟨v, w⟩ = v_1 w_1 + 2 v_2 w_2$.
]

=== Orthonormal bases

What is a good basis for an inner product space?

#definition[
A basis $v_1, dots, v_n$ is _orthonormal_ if $⟨v_i, v_j⟩ = delta_(i j)$: every $v_i$ has norm $1$, and $v_i perp v_j$ for $i != j$.
]

The standard basis of $RR^n$ is orthonormal for the dot product. The reason to want an orthonormal basis is that coordinates become easy. If $w = c_1 v_1 + dots.c + c_n v_n$, take the inner product of both sides with $v_i$:
$ ⟨w, v_i⟩ = sum_j c_j ⟨v_j, v_i⟩ = c_i. $
So the $i$-th coordinate is $⟨w, v_i⟩$, a single inner product, where for a general basis we had to solve a linear system (@comp:coordinates). The same computation with $w = 0$ shows that an orthonormal set is automatically independent.
