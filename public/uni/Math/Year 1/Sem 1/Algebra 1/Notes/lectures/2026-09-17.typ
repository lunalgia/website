// course: Algebra 1, lecture: 18, date: 2026-09-17
// Source: Board work/2026-09-17.pdf (board 1 was corrected after class).
#import "../style.typ": *

== Internal direct sums <sec:internal-sums>
#lecture(18)[Thursday 17 September 2026]

Let $W_1, dots, W_n$ be subspaces of $V$, and recall from @sec:direct-sums their sum
$ W_1 + dots.c + W_n = {w_1 + dots.c + w_n : w_i in W_i}, $
the span of their union. When is $V$ "made of" the $W_i$, in the way that $RR^3$ is made of the three coordinate axes?

#definition[
$V$ is the _internal direct sum_ of $W_1, dots, W_n$, written $V = W_1 plus.o dots.c plus.o W_n$, if the following equivalent conditions hold:
+ $W_1, dots, W_n$ are independent and $W_1 + dots.c + W_n = V$;
+ the map $s : W_1 times dots.c times W_n -> V$, $s(w_1, dots, w_n) = w_1 + dots.c + w_n$, is an isomorphism, where $W_1 times dots.c times W_n$ is the external direct sum.
] <def:internal-sum>

The two conditions are equivalent because $s$ is always linear, it is surjective exactly when $sum W_i = V$, and it is injective exactly when the $W_i$ are independent: its kernel is ${(w_1, dots, w_n) : sum w_i = 0}$, which is $0$ exactly when the $W_i$ are independent. In words, (b) says that every $v in V$ can be written as $w_1 + dots.c + w_n$ with $w_i in W_i$, in exactly one way.

Combining (b) with @prop:universal-sum: when $V = W_1 plus.o dots.c plus.o W_n$, a linear map out of $V$ can be given by choosing a linear map on each $W_i$, independently, and the map on $V$ is the sum of these.

#remark[Two direct sums, one symbol][
Why may the internal and external direct sums share a symbol? The inclusion $W_1 -> V$ factors as
$ W_1 stretch(->)^(iota_1) W_1 times dots.c times W_n stretch(->)^s V, $
since $s(iota_1 (w)) = s(w, 0, dots, 0) = w$, and similarly for the other summands. When $s$ is an isomorphism, the external sum and $V$ are identified by $s$ in a way that matches the inclusions of the summands, so nothing is lost by identifying them.
]

The same definition works for an infinite family $(W_alpha)$: $V$ is their internal direct sum if they are independent and span $V$, equivalently if $s : plus.o.big_alpha W_alpha -> V$ is an isomorphism, with the direct sum (finitely many nonzero components) on the left. The product would not do, since an infinite sum of vectors has no meaning.

While we are discussing operations on subspaces: the intersection $inter.big_alpha W_alpha$ of any family of subspaces is a subspace, since each $W_alpha$ contains $0$ and is closed under the operations, and then so is the intersection. The union is usually not, which is why the sum is defined through the span.

=== Two subspaces

When $V = W_1 plus.o W_2$ we say that $W_2$ is a _complement_ of $W_1$. By @def:independent-subspaces and the caution after it, this means $W_1 + W_2 = V$ and $W_1 inter W_2 = 0$. A subspace has many complements: in $RR^2$, every line through $0$ other than the $x$-axis is a complement of the $x$-axis.

#theorem[
For subspaces $W_1, W_2$ of a finite dimensional $V$,
$ dim(W_1 + W_2) = dim W_1 + dim W_2 - dim(W_1 inter W_2). $
] <thm:dim-sum>

The formula looks like counting the elements of a union of two finite sets, and the first proof is that count done with bases.

#proof[
Take a basis $a_1, dots, a_k$ of $W_1 inter W_2$. Extend it to a basis $a_1, dots, a_k, b_1, dots, b_l$ of $W_1$, and also to a basis $a_1, dots, a_k, c_1, dots, c_m$ of $W_2$ (@cor:dimension). We claim that the $a$'s, $b$'s and $c$'s together form a basis of $W_1 + W_2$; then
$ dim(W_1 + W_2) = k + l + m = (k + l) + (k + m) - k. $
They span $W_1 + W_2$, since every vector of $W_1$ and every vector of $W_2$ is a combination of them. Suppose
$ sum alpha_i a_i + sum beta_j b_j + sum gamma_h c_h = 0. $
Then $sum gamma_h c_h = -(sum alpha_i a_i + sum beta_j b_j)$ lies in $W_2$ and in $W_1$, so it is in $W_1 inter W_2$ and equals $sum delta_i a_i$ for some $delta_i$. The $a$'s and $c$'s are independent, so all $gamma_h$ (and $delta_i$) are $0$. Then $sum alpha_i a_i + sum beta_j b_j = 0$, and the independence of the $a$'s and $b$'s gives the rest.
]

The second proof uses rank-nullity and no bases at all.

#proof[Second proof][
Consider $s : W_1 plus.o W_2 -> V$, $s(w_1, w_2) = w_1 + w_2$, on the external direct sum. Its image is $W_1 + W_2$, and its kernel is
$ ker s = {(w, -w) : w in W_1 inter W_2}, $
which is isomorphic to $W_1 inter W_2$ by $(w, -w) |-> w$. By @thm:rank-nullity,
$ dim W_1 + dim W_2 = dim(W_1 plus.o W_2) = dim(W_1 + W_2) + dim(W_1 inter W_2). $
]

In particular the sum $W_1 + W_2$ is direct exactly when $W_1 inter W_2 = 0$, and then the dimensions add.

=== An example looking ahead

#computation[An operator that is simple in the right basis][
Let $f(v) = A v$ on $RR^3$, with
$ A = mat(-3, 2, 2; -2, 2, 1; -2, 1, 2), quad v_1 = vec(1, 2, 0), quad v_2 = vec(0, -1, 1), quad v_3 = vec(2, 1, 1). $
Multiplying out,
$ A v_1 = vec(-3 + 4, -2 + 4, -2 + 2) = v_1, quad A v_2 = vec(-2 + 2, -2 + 1, -1 + 2) = v_2, quad A v_3 = vec(-6 + 2 + 2, -4 + 2 + 1, -4 + 1 + 2) = -v_3. $
So with respect to the basis $B = (v_1, v_2, v_3)$ the matrix of $f$ is
$ M_(B, B)(f) = mat(1, 0, 0; 0, 1, 0; 0, 0, -1). $
] <comp:oblique>

In the language of this lecture, $RR^3 = P plus.o L$, where $P = "span"(v_1, v_2)$ is the plane $2 x - y - z = 0$ and $L = "span"(v_3)$ is a line. The map $f$ is the identity on $P$ and $-1$ on $L$, and by the remark after @def:internal-sum these two pieces determine $f$. So $f$ is the reflection in the plane $P$ along the line $L$. It is not the reflection we would draw first, since $L$ is not perpendicular to $P$: the normal of $P$ is $(2, -1, -1)$, and $v_3$ is not a multiple of it. With $Q = [v_1 v_2 v_3]$, the computation says $Q^(-1) A Q = "diag"(1, 1, -1)$, as in @sec:change-basis.

#question[
How could we have _found_ $v_1, v_2, v_3$ from $A$?
]

This is the same question as for the Fibonacci matrix in @sec:fibonacci-det, and the answer is the subject of @sec:eigen.

=== Fields

Nothing we have done in "Level 0" used anything about the real numbers beyond the four operations of arithmetic and their usual rules. Row reduction adds, subtracts, multiplies and divides by nonzero numbers, and so do all the proofs. Informally, a _field_ is a number system in which these four operations behave well.

#definition[
A _field_ is a set $F$ with two operations, addition and multiplication, such that
+ $(F, +)$ is an abelian group, with neutral element $0$;
+ $(F^times, dot)$ is an abelian group, with neutral element $1$, where $F^times = F without {0}$;
+ $a(b + c) = a b + a c$ for all $a, b, c in F$.
] <def:field>

The usual rules then follow. For instance $0 a = 0$: indeed $0 a = (0 + 0) a = 0 a + 0 a$, and we subtract $0 a$. Note that (b) says nothing about multiplication by $0$, so this needs distributivity. Also (b) forces $1 != 0$, since $1 in F^times$.

#example[Fields][
+ $QQ$, $RR$ and $CC$.
+ $QQ[sqrt(2)] = {a + b sqrt(2) : a, b in QQ}$. It is closed under products, $(a + b sqrt(2))(c + d sqrt(2)) = (a c + 2 b d) + (a d + b c) sqrt(2)$, and under inverses:
  $ (a + b sqrt(2))^(-1) = (a - b sqrt(2))/(a^2 - 2 b^2), $
  where $a^2 - 2 b^2 != 0$ for $(a, b) != (0, 0)$ because $sqrt(2)$ is irrational.
+ $QQ[i] = {a + b i : a, b in QQ} subset CC$, with $(a + b i)^(-1) = (a - b i)\/(a^2 + b^2)$.
+ $FF_p$, the integers modulo a prime $p$; why this is a field is explained in @sec:fields.
+ $RR(x)$, the quotients $p(x)\/q(x)$ of polynomials with $q != 0$.
]

Every definition and theorem so far holds with $RR$ replaced by any field $F$: vector spaces over $F$, linear maps, row reduction, bases, dimension, determinants. Over $FF_2$, where $1 + 1 = 0$, we have $v + v = 0$ for every vector, and $-1 = 1$; the caution at the end of @sec:change-basis is about exactly this.
