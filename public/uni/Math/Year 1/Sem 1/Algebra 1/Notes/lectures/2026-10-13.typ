// course: Algebra 1, lecture: 25, date: 2026-10-13
// Source: Board work/2026-10-13.pdf. "The napkin" on the board is presumably
// Evan Chen's An Infinitely Large Napkin, which proves the nilpotent case of
// the Jordan form in its chapter on it.
#import "../style.typ": *

== The generalised eigenspace decomposition <sec:gen-eigen>
#lecture(25)[Tuesday 13 October 2026]
#note[Quiz 2 was on Monday 12 October.]

The aim of Level 1, over any field: find a basis of $V$ in which the matrix of $T$ is as simple as possible. The work of the last two weeks shows what can be hoped for, in increasing order of strength.

- A $T$-stable subspace $W$ gives a block triangular matrix $mat(T|_W, *; 0, *; augment: #(hline: 1, vline: 1))$.
- Two $T$-stable subspaces with $V = W plus.o W'$ give a block diagonal matrix $mat(T|_W, 0; 0, T|_(W'); augment: #(hline: 1, vline: 1))$, and $T$ breaks up into two separate operators.
- The ultimate in this direction is an eigenbasis: $T$ is diagonalisable exactly when $V = plus.o.big_(lambda in F) V_lambda$, where $V_lambda = ker(T - lambda I)$ is the $lambda$-eigenspace.

When there are not enough eigenvectors, we settle for three statements, which together are the Jordan canonical form (@thm:jordan).

+ _Macro decomposition._ $p_T$ factors fully if and only if $V = plus.o.big_(lambda in F) V_lambda^"gen"$, where $V_lambda^"gen" = ker(T - lambda I)^infinity$ is the generalised $lambda$-eigenspace.
+ _Micro decomposition._ Each $V_lambda^"gen"$ is a direct sum of $T$-stable subspaces $W_i$, each of which has a _Jordan basis_: a basis in which the matrix of $T|_(W_i)$ is a single Jordan block $J_(lambda, d)$.
+ _Uniqueness._ If $p_T (x) = product_i (x - lambda_i)^(m_i)$, then $dim V_(lambda_i)^"gen" = m_i$, and the sizes of the Jordan blocks in each $V_(lambda_i)^"gen"$ are determined by $T$.

The uniqueness has a useful reformulation: two matrices in Jordan form are similar exactly when they have the same blocks, for each eigenvalue the same multiset of block sizes, perhaps in a different order.

Statement (b) reduces at once to nilpotent operators. On $V_lambda^"gen"$ the operator $S = T - lambda I$ is nilpotent, by the definition of $V_lambda^"gen"$, and $T = lambda I + S$ there. A basis is a Jordan basis for $T$ (blocks $J_(lambda, d)$) exactly when it is one for $S$ (blocks $J_(0, d)$, shifts), since $lambda I$ has the same matrix $lambda I$ in every basis. So (b) says: _every nilpotent operator has a basis in which it is a direct sum of shifts_. This is proved in @sec:jordan.

=== Tools

Let us list what we have.
- $p_T (x) = (x - mu_1) dots.c (x - mu_n)$ if and only if $T$ has an upper triangular matrix with diagonal $mu_1, dots, mu_n$ (@thm:triangular).
- The chains $0 subset ker T subset ker T^2 subset dots.c$ and $V supset "im" T supset "im" T^2 supset dots.c$ consist of $T$-stable subspaces and become constant as soon as a term repeats, so certainly from the $n$-th term on (@lem:kernel-chain).
- Fitting: $V = ker T^n plus.o "im" T^n$, with $T$ nilpotent on the first summand and invertible on the second (@thm:fitting).
- $T$ is nilpotent on a space of dimension $n$ exactly when $T^n = 0$, exactly when $p_T = x^n$, exactly when $T$ has a strictly upper triangular matrix (@thm:nilpotent-equiv).
- For any scalar $lambda$, a subspace is $T$-stable exactly when it is $(T - lambda I)$-stable.

=== Proof of the macro decomposition

We prove @thm:gen-eigen: if $p_T (x) = product_(i = 1)^k (x - lambda_i)^(m_i)$ with distinct $lambda_i$, then $V = plus.o.big_i V_(lambda_i)^"gen"$ and $dim V_(lambda_i)^"gen" = m_i$. (The converse in (a) is easy: if $V$ is the direct sum of the generalised eigenspaces, a triangular basis of each, which exists by @thm:nilpotent-equiv applied to $T - lambda I$, gives a triangular matrix of $T$, so $p_T$ factors fully.)

The idea is to split off one eigenvalue at a time with Fitting, applied to $T - lambda_1 I$.

#proof[
By induction on $k$, the number of distinct eigenvalues; for $k = 0$, $V = 0$. Let $S = T - lambda_1 I$. By @thm:fitting,
$ V = ker S^infinity plus.o "im" S^infinity = U plus.o W. $
Both $U$ and $W$ are $S$-stable, hence $T$-stable, so the matrix of $T$ in a basis adapted to $U plus.o W$ is block diagonal, and
$ p_T (x) = p_(T|_U) (x) thin p_(T|_W) (x). $
On $U$, $S$ is nilpotent, so it has a strictly upper triangular matrix there, and $T|_U = lambda_1 I + S|_U$ has an upper triangular matrix with every diagonal entry $lambda_1$. So $p_(T|_U) (x) = (x - lambda_1)^(dim U)$. On $W$, $S$ is invertible, so $lambda_1$ is not an eigenvalue of $T|_W$, and $p_(T|_W)$ does not have $lambda_1$ as a root. Comparing with the factorisation of $p_T$, which is unique (@sec:fitting),
$ dim U = m_1, quad p_(T|_W) (x) = product_(i >= 2) (x - lambda_i)^(m_i). $
By induction, applied to $T|_W$, which has $k - 1$ distinct eigenvalues,
$ W = plus.o.big_(i >= 2) ker(T|_W - lambda_i I_W)^infinity, quad dim ker(T|_W - lambda_i I_W)^infinity = m_i. $
]

#caution[
The proof is not finished. We have found subspaces $ker(T|_W - lambda_i I_W)^infinity$, computed inside $W$, and we need the generalised eigenspaces $ker(T - lambda_i I)^infinity$ of $T$ on all of $V$. Why should they be equal? The board raised this objection itself.
]

Here is the answer. Clearly $ker(T|_W - lambda_i I_W)^infinity subset ker(T - lambda_i I)^infinity$, since a vector of $W$ killed by a power of $T - lambda_i I$ is such a vector of $V$. For equality, compare dimensions. The first part of the proof, applied with $lambda_i$ in the role of $lambda_1$, shows that $dim ker(T - lambda_i I)^infinity = m_i$; and the induction gives $dim ker(T|_W - lambda_i I_W)^infinity = m_i$. A subspace of the same finite dimension is the whole space, so the two are equal, and
$ V = U plus.o W = V_(lambda_1)^"gen" plus.o plus.o.big_(i >= 2) V_(lambda_i)^"gen", quad dim V_(lambda_i)^"gen" = m_i. $

#computation[A generalised eigenspace decomposition][
Let
$ A = mat(2, 1, 1; 0, 2, 1; 0, 0, 3), quad p_A (x) = (x - 2)^2 (x - 3). $
For $lambda = 2$: $A - 2 I = mat(0, 1, 1; 0, 0, 1; 0, 0, 1)$ has rank $2$, so the eigenspace $ker(A - 2 I) = "span"(e_1)$ has dimension $1 < 2$, and $A$ is not diagonalisable. But
$ (A - 2 I)^2 = mat(0, 0, 2; 0, 0, 1; 0, 0, 1), $
whose kernel is $"span"(e_1, e_2)$, of dimension $2 = m_1$. For $lambda = 3$: $A - 3 I = mat(-1, 1, 1; 0, -1, 1; 0, 0, 0)$ has kernel spanned by $(2, 1, 1)^T$. So
$ RR^3 = "span"(e_1, e_2) plus.o "span"((2, 1, 1)^T). $

_Check._ $A (2, 1, 1)^T = (4 + 1 + 1, 2 + 1, 3)^T = (6, 3, 3)^T = 3 (2, 1, 1)^T$.
]
