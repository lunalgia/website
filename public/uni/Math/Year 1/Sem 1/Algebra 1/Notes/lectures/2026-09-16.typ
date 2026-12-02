// course: Algebra 1, lecture: 17, date: 2026-09-16
// Source: Board work/2026-09-16.pdf (boards 2 and 3 overlap; the overlap is
// written once). The board wrote "W_alpha != 0" in the definition of the direct
// sum of infinitely many spaces; the components w_alpha are meant.
#import "../style.typ": *

== Building maps, and direct sums <sec:direct-sums>
#lecture(17)[Wednesday 16 September 2026]
#note[Test 1 was on Tuesday 15 September.]

How do we define a linear map? So far we have written down formulas. But there is a much more economical way: say what the map does to a basis, and nothing more.

=== The universal property of a basis

#theorem[
Let $(v_alpha)_(alpha in I)$ be a basis of $V$, let $U$ be any vector space, and let $(u_alpha)_(alpha in I)$ be any vectors of $U$, indexed by the same set. There is exactly one linear map $f : V -> U$ with $f(v_alpha) = u_alpha$ for every $alpha$.
] <thm:universal-basis>

#proof[
_At most one._ A linear map with $f(v_alpha) = u_alpha$ must satisfy
$ f(c_1 v_(alpha_1) + dots.c + c_n v_(alpha_n)) = c_1 u_(alpha_1) + dots.c + c_n u_(alpha_n), $
and every vector of $V$ is such a combination, since the $v_alpha$ span.

_At least one._ Use this formula as the definition. It defines $f(v)$ for every $v$, since the $v_alpha$ span, and it defines it without ambiguity, since each $v$ is a combination of the $v_alpha$ in only one way (this is where independence is used). It is linear: if $v = sum c_alpha v_alpha$ and $v' = sum c'_alpha v_alpha$, then $v + v' = sum (c_alpha + c'_alpha) v_alpha$ is the expansion of $v + v'$, so $f(v + v') = sum (c_alpha + c'_alpha) u_alpha = f(v) + f(v')$; and similarly for multiples.
]

#slogan[A linear map may be defined by saying what it does to a basis, with no conditions at all.]

This is the abstract form of @thm:linear-is-matrix, where a linear map $RR^c -> RR^r$ was determined by the images $f(e_i)$, and of @prop:list-map, where a list of vectors gave a map out of $RR^n$.

=== External direct sums

Given vector spaces $W_1, dots, W_n$, we can make a new space from them.

#definition[
The _(external) direct sum_ $W_1 plus.o W_2 plus.o dots.c plus.o W_n$ is the set $W_1 times dots.c times W_n$ of lists $(w_1, dots, w_n)$ with $w_i in W_i$, added and multiplied by scalars slot by slot.
]

For example $RR^n = RR plus.o dots.c plus.o RR$, with $n$ summands. A basis of the direct sum is obtained by putting together bases of the summands, each placed in its own slot:
$ ("basis of" W_1) times 0 times dots.c times 0 quad union quad 0 times ("basis of" W_2) times 0 times dots.c times 0 quad union quad dots.c $
Indeed $(w_1, dots, w_n) = (w_1, 0, dots, 0) + dots.c + (0, dots, 0, w_n)$, and each piece is in one way a combination of the basis of its own slot. So
$ dim(W_1 plus.o dots.c plus.o W_n) = dim W_1 + dots.c + dim W_n. $

The direct sum has a universal property of its own. Let $iota_i : W_i -> W_1 plus.o dots.c plus.o W_n$ be the inclusion of the $i$-th slot, $iota_i (w) = (0, dots, w, dots, 0)$.

#proposition[
For any vector space $U$ and any linear maps $f_i : W_i -> U$ there is exactly one linear map $f : W_1 plus.o dots.c plus.o W_n -> U$ with $f compose iota_i = f_i$ for each $i$, namely
$ f(w_1, dots, w_n) = f_1(w_1) + dots.c + f_n (w_n). $
] <prop:universal-sum>

#proof[
Since $(w_1, dots, w_n) = sum_i iota_i (w_i)$, a linear $f$ with $f compose iota_i = f_i$ must be given by the formula. Conversely the formula is linear, being a sum of linear maps applied slot by slot, and $f(iota_i (w)) = f_i (w)$.
]

So a linear map out of a direct sum is the same thing as a linear map out of each summand, chosen independently.

#remark[
For an infinite family $(W_alpha)_(alpha in I)$ there are two candidates. The _product_ $product_alpha W_alpha$ consists of all families $(w_alpha)$, and the _direct sum_ $plus.o.big_alpha W_alpha$ of those families in which only finitely many $w_alpha$ are nonzero. The inclusion $plus.o.big W_alpha subset product W_alpha$ is strict as soon as infinitely many $W_alpha$ are nonzero. For example $RR^infinity = plus.o.big_(n in NN) RR$ is strictly smaller than $RR^omega = product_(n in NN) RR$ (@sec:vector-spaces). @prop:universal-sum holds for the direct sum, where the sum $sum_alpha f_alpha (w_alpha)$ has finitely many nonzero terms, but not for the product, where it would be an infinite sum of vectors, which has no meaning. This is why the direct sum is the right construction.
]

=== Sums and independence of subspaces

Now the internal version. Let $(W_alpha)_(alpha in I)$ be a family of subspaces of one space $W$. The union of subspaces is usually not a subspace (the two axes in $RR^2$), so we take its span.

#definition[
+ The _sum_ of the family is
  $ sum_(alpha in I) W_alpha = "span"(union.big_(alpha in I) W_alpha) = {w_1 + dots.c + w_n : n >= 0, thin w_i in W_(alpha_i)}. $
+ The family is _independent_ if
  $ w_1 + dots.c + w_n = 0, quad w_i in W_(alpha_i), thin alpha_1, dots, alpha_n "distinct" quad ==> quad w_1 = dots.c = w_n = 0. $
] <def:independent-subspaces>

The second description of the sum holds because a combination of vectors from the same $W_alpha$ lies in $W_alpha$, so a combination of vectors from the union can be grouped into one term for each subspace that occurs.

The old definition of independence of vectors is the special case in which each $W_alpha$ is a line: nonzero vectors $v_1, dots, v_n$ are independent exactly when the lines $RR v_1, dots, RR v_n$ are, since a vector of $RR v_i$ is $c_i v_i$.

#caution[
For two subspaces, independence is the familiar condition $W_1 inter W_2 = 0$: a vector $w$ in the intersection gives $w + (-w) = 0$ with $w in W_1$ and $-w in W_2$, and conversely. For three or more subspaces it is _not_ enough that every two meet only in $0$. Three distinct lines through $0$ in $RR^2$ meet pairwise in $0$, but they are dependent: a vector on the third line is a sum of vectors on the first two.
]

Putting the two notions together, sum and independence, gives the internal direct sum, the subject of @sec:internal-sums.

#exc[
  #exercise[Is there a linear map $RR^2 -> RR^2$ with $f(1, 0) = (1, 1)$, $f(0, 1) = (2, 0)$, $f(1, 1) = (3, 2)$? With $f(1, 1) = (3, 1)$?][$(1, 1) = (1, 0) + (0, 1)$, so linearity forces $f(1, 1) = (3, 1)$. The first is impossible, the second is the map of @thm:universal-basis.]
  #exercise[Let $W_1, W_2, W_3$ be the lines spanned by $(1, 0, 0)$, $(0, 1, 0)$ and $(1, 1, 0)$ in $RR^3$. Are they independent? What is their sum?][They are dependent: $(1, 0, 0) + (0, 1, 0) - (1, 1, 0) = 0$. Their sum is the plane $z = 0$.]
]
