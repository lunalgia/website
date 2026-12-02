// course: Algebra 1, lecture: 24, date: 2026-10-08
// Source: Board work/2026-10-08.pdf.
#import "../style.typ": *

== Invariant subspaces and the Fitting decomposition <sec:fitting>
#lecture(24)[Thursday 8 October 2026]

Diagonalising an operator splits $V$ into lines on which $T$ acts by a scalar. When that is impossible, we can still try to split $V$ into larger pieces, each mapped into itself by $T$, so that $T$ becomes several smaller operators.

=== Invariant subspaces

#definition[
A subspace $W$ of $V$ is _$T$-stable_, or _$T$-invariant_, if $T(W) subset W$. Then the restriction $T|_W$ is an operator on $W$.
] <def:invariant>

Let $W$ be $T$-stable, with basis $w_1, dots, w_k$, and extend this to a basis $w_1, dots, w_k, u_1, dots, u_l$ of $V$; let $U$ be the span of the $u$'s, so $V = W plus.o U$. The matrix of $T$ in this basis has the block form
$ mat(A, B; 0, D; augment: #(hline: 1, vline: 1)), $
with $A$ of size $k times k$ (the matrix of $T|_W$). The zero block below $A$ says that $T w_i in W$ has no $u$-components, which is exactly the stability of $W$.

The key question: can we choose $U$ so that $B = 0$ as well? That happens exactly when $U$ is also $T$-stable, and then $T$ splits into two independent operators, $T|_W$ and $T|_U$.

A $1$-dimensional $T$-stable subspace is the same thing as an eigenvector: if $W = F w$ is stable, then $T w = lambda w$ for some $lambda$, and conversely.

#nonexample[A stable subspace with no stable complement][
For $N = mat(0, 1; 0, 0)$, the line $W = F e_1$ is $N$-stable. A complement $U$ that is also stable would be another stable line, spanned by an eigenvector outside $W$. But every eigenvector of $N$ lies in $F e_1$. So $W$ has no $N$-stable complement, and the block $B$ cannot be removed. This is the same obstruction as "not enough eigenvectors" in @sec:triangular.
]

=== The Fitting decomposition

Here is a decomposition that exists for every operator, and splits $T$ into a nilpotent part and an invertible part. It is claim (D) of @sec:nilpotent.

The kernels of the powers of $T$ increase and the images decrease:
$ ker T subset ker T^2 subset dots.c, quad "im" T supset "im" T^2 supset dots.c $
For the images, $T^(k + 1) v = T^k (T v)$ shows $"im" T^(k + 1) subset "im" T^k$. By @lem:kernel-chain the kernel chain is constant from $ker T^n$ on, where $n = dim V$. The image chain is constant from the same point, since $dim "im" T^i = n - dim ker T^i$ by rank-nullity. We write
$ ker T^infinity = ker T^n, quad "im" T^infinity = "im" T^n. $
All these subspaces are $T$-stable, because $T$ commutes with its powers: if $T^i v = 0$ then $T^i (T v) = T (T^i v) = 0$, and $T (T^i w) = T^i (T w)$.

#theorem[Fitting decomposition][
For any operator $T$ on a finite dimensional $V$:
+ $V = ker T^infinity plus.o "im" T^infinity$;
+ $T$ is nilpotent on $ker T^infinity$, and it is the largest $T$-stable subspace on which $T$ is nilpotent;
+ $T$ is invertible on $"im" T^infinity$, and it is the largest $T$-stable subspace on which $T$ is invertible.
] <thm:fitting>

#proof[
(a) By rank-nullity for $T^n$, $dim ker T^n + dim "im" T^n = dim V$, so by @prop:two-of-three it is enough to show that $ker T^n inter "im" T^n = 0$. Let $v$ be in the intersection: $T^n v = 0$ and $v = T^n w$ for some $w$. Then $T^(2 n) w = T^n v = 0$, so $w in ker T^(2 n) = ker T^n$, since the chain is constant from $n$ on. Hence $v = T^n w = 0$.

(b) $T^n$ is zero on $ker T^n$, by definition. If $W$ is $T$-stable and $T|_W$ is nilpotent, then $(T|_W)^(dim W) = 0$ by @cor:nilpotent-power, so $T^n$ kills $W$ and $W subset ker T^n$.

(c) $T$ maps $"im" T^n$ onto $T("im" T^n) = "im" T^(n + 1) = "im" T^n$, so $T$ restricted to $"im" T^n$ is surjective, hence bijective, since the space is finite dimensional. If $W$ is $T$-stable and $T|_W$ is bijective, then $W = T^n (W) subset "im" T^n$.
]

The proof of (a) used @prop:two-of-three. It is instructive to see the spanning directly. Given $v in V$, the vector $T^n v$ lies in $"im" T^n = "im" T^(2 n)$, so $T^n v = T^(2 n) u$ for some $u$. Put $y = T^n u in "im" T^n$ and $x = v - y$. Then $T^n x = T^n v - T^(2 n) u = 0$, so $x in ker T^n$, and $v = x + y$.

=== Generalised eigenspaces

Apply Fitting to $T - lambda I$ instead of $T$. On $ker (T - lambda I)^infinity$, the operator $T - lambda I$ is nilpotent, so $T$ is "$lambda$ plus nilpotent" there. These subspaces are the natural replacement for eigenspaces when there are not enough eigenvectors.

#definition[
The _generalised $lambda$-eigenspace_ of $T$ is $ker (T - lambda I)^infinity = ker (T - lambda I)^n$.
] <def:gen-eigenspace>

It contains the $lambda$-eigenspace, and it is $T$-stable: it is $(T - lambda I)$-stable, as above, and a subspace is $T$-stable exactly when it is $(T - lambda I)$-stable, because $lambda I$ maps every subspace into itself.

Suppose now that the characteristic polynomial factors as
$ p_T (x) = product_(i = 1)^k (x - lambda_i)^(m_i), quad lambda_1, dots, lambda_k "distinct", quad m_1 + dots.c + m_k = n. $
The exponent $m_i$ is the _algebraic multiplicity_ of $lambda_i$, and $dim ker(T - lambda_i I)$ is its _geometric multiplicity_. (The factorisation is unique: each $lambda_i$ is a root of any other factorisation $product (x - mu_j)^(n_j)$, since a product in a field is $0$ only if a factor is, so $lambda_i$ is some $mu_j$; cancel one factor $x - lambda_i$ from both sides and argue by induction on the degree.)

#proposition[
The geometric multiplicity of an eigenvalue is at most its algebraic multiplicity.
] <prop:geom-alg>

#proof[
Let $g = dim ker(T - lambda_j I)$. Extend a basis of this eigenspace to a basis of $V$. The eigenspace is $T$-stable, and $T$ acts on it as $lambda_j$, so the matrix of $T$ has the block form $mat(lambda_j I_g, *; 0, D; augment: #(hline: 1, vline: 1))$. Then $p_T (x) = (x - lambda_j)^g p_D (x)$, and $(x - lambda_j)^g$ divides $p_T$, so $g <= m_j$.
]

So $T$ is diagonalisable exactly when every geometric multiplicity equals the algebraic one: the geometric multiplicities add up to $n = sum m_j$ only if each is as large as it can be. The generalised eigenspaces always have the right size.

#theorem[
If $p_T (x) = product_j (x - lambda_j)^(m_j)$ with distinct $lambda_j$, then
$ V = plus.o.big_j ker(T - lambda_j I)^infinity, quad "and" quad dim ker(T - lambda_j I)^infinity = m_j. $
] <thm:gen-eigen>

The proof, by Fitting and induction, is in @sec:gen-eigen. The power $infinity$ may be taken to be $m_j$, since $T - lambda_j I$ is nilpotent on a space of dimension $m_j$ (@cor:nilpotent-power).

#remark[The polynomial route][
The board also suggested a second proof, using division with remainder for polynomials. As for integers, it gives greatest common divisors: if $p_1$ and $p_2$ have no common factor, then $f_1 p_1 + f_2 p_2 = 1$ for some polynomials $f_1, f_2$. Let $q_j = p_T \/ (x - lambda_j)^(m_j)$. The $q_j$ have no common factor, so $sum_j f_j q_j = 1$ for some polynomials $f_j$. Then $v = sum_j f_j (T) q_j (T) v$ for every $v$, and the $j$-th term lies in $ker(T - lambda_j I)^(m_j)$ provided $(T - lambda_j I)^(m_j) q_j (T) = p_T (T) = 0$. That last fact is the Cayley-Hamilton theorem, which the Fitting route avoids.
]

=== Jordan form, the statement

Inside each generalised eigenspace, how simple can the matrix of $T$ be made? The answer is the main theorem of Level 1.

#theorem[Jordan canonical form][
Suppose $p_T (x) = product_j (x - lambda_j)^(m_j)$. Then each generalised eigenspace $ker(T - lambda I)^infinity$ has a basis in which the matrix of $T$ is block diagonal, each block being a _Jordan block_
$ J_(lambda, d) = mat(lambda, 1, , 0; , dots.down, dots.down, ; , , dots.down, 1; 0, , , lambda)_(d times d). $
The sizes of the blocks are determined by $T$.
] <thm:jordan>

The board asked us only to understand the statement for now; the proof is in @sec:jordan. Notice that $J_(lambda, d) = lambda I + J$, where $J$ is the shift of @ex:shift. So the theorem says that on each generalised eigenspace $T$ is $lambda$ plus a nilpotent operator, and that the nilpotent part can be put into shift form. The sizes of the blocks can be read off from the dimensions $dim ker(T - lambda I)^i$, as @sec:jordan shows. In particular the number of blocks for $lambda$ is its geometric multiplicity, and $T$ is diagonalisable exactly when every block has size $1$.

#example[
$ mat(2, 1, 0, 0; 0, 2, 0, 0; 0, 0, 2, 0; 0, 0, 0, 5) $
is in Jordan form, with blocks $J_(2, 2)$, $J_(2, 1)$ and $J_(5, 1)$. The eigenvalue $2$ has algebraic multiplicity $3$ and geometric multiplicity $2$ (two blocks); the eigenvalue $5$ has both multiplicities $1$.
]

#knowcold[
- An eigenvector is a nonzero $v$ with $T v = lambda v$; the eigenvalues are the roots of $p_T (x) = det(x I - T)$; the $lambda$-eigenspace is $ker(T - lambda I)$.
- $p_T (x) = x^n - (tr T) x^(n - 1) + dots.c + (-1)^n det T$, independent of the basis.
- Eigenspaces for distinct eigenvalues are independent: apply $T$ and subtract.
- $T$ is diagonalisable exactly when the eigenspace dimensions add up to $dim V$; $n$ distinct eigenvalues suffice.
- $p_T$ factors fully exactly when $T$ is triangular in some basis.
- Nilpotent $<==>$ strictly triangular $<==>$ $p_T = x^n$ $<==>$ $T^n = 0$.
- Fitting: $V = ker T^n plus.o "im" T^n$, nilpotent on the first, invertible on the second.
- Geometric multiplicity $<=$ algebraic multiplicity.
]

#exc[
  #exercise[Find the Fitting decomposition of $A = mat(0, 1, 0; 0, 0, 0; 0, 0, 2)$.][$A^2 = "diag"(0, 0, 4)$ and $A^3 = "diag"(0, 0, 8)$, so $ker A^3 = "span"(e_1, e_2)$ and $"im" A^3 = "span"(e_3)$.]
  #exercise[Find the generalised eigenspaces of $mat(1, 1, 0; 0, 1, 0; 0, 0, 2)$ and compare them with the eigenspaces.][For $1$: eigenspace $"span"(e_1)$, generalised eigenspace $"span"(e_1, e_2)$. For $2$: both are $"span"(e_3)$.]
  #exercise[Show that if $W$ is $T$-stable, then $p_(T|_W)$ divides $p_T$.][In a basis extending one of $W$ the matrix is $mat(A, B; 0, D)$, so $p_T = p_A p_D$, and $p_A = p_(T|_W)$.]
]
