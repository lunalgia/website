// course: Algebra 1, lecture: 6, date: 2026-08-18
// Sources: Board work/2026-08-18.pdf and the Obsidian note "Algebra Lect 6.md".
// The lecture opened with problems 1 and 4 of Tutorial 2.
#import "../style.typ": *

== Linear maps, kernels and bases <sec:bases>
#lecture(6)[Tuesday 18 August 2026]

=== The product $A x$, column by column

How should we picture the vector $A x$? Write it out for a $4 times 3$ matrix:
$ A = mat(a_1, b_1, c_1; a_2, b_2, c_2; a_3, b_3, c_3; a_4, b_4, c_4), quad
A x = vec(a_1 x_1 + b_1 x_2 + c_1 x_3, a_2 x_1 + b_2 x_2 + c_2 x_3, a_3 x_1 + b_3 x_2 + c_3 x_3, a_4 x_1 + b_4 x_2 + c_4 x_3)
= x_1 vec(a_1, a_2, a_3, a_4) + x_2 vec(b_1, b_2, b_3, b_4) + x_3 vec(c_1, c_2, c_3, c_4). $
The same regrouping works for any size: if $a_1, dots, a_n$ are the columns of $A$, then
$ A x = x_1 a_1 + x_2 a_2 + dots.c + x_n a_n. $

#slogan[$A x$ is the linear combination of the columns of $A$ with the entries of $x$ as weights.]

This is the first slogan of @sec:overview, now proved. It says at once that the system $A x = b$ asks whether $b$ is a combination of the columns of $A$, and in how many ways.

=== Every linear map is a matrix

#theorem[
Every linear map $L : RR^c -> RR^r$ is of the form $L(x) = A x$ for exactly one $r times c$ matrix $A$, namely the matrix whose columns are $L(e_1), dots, L(e_c)$.
] <thm:linear-is-matrix>

Here $e_i$ is the column with $1$ in slot $i$ and $0$ elsewhere, and $e_1, dots, e_c$ is the _standard basis_ of $RR^c$.

#proof[
Every $x in RR^c$ is $x = x_1 e_1 + dots.c + x_c e_c$. Since $L$ is linear,
$ L(x) = x_1 L(e_1) + dots.c + x_c L(e_c) = mat(L(e_1), dots.c, L(e_c)) vec(x_1, dots.v, x_c), $
where the second equality is the column picture of $A x$ just proved. So $A = [L(e_1) dots.c L(e_c)]$ works. It is the only one, because the $i$-th column of any matrix $A$ is $A e_i$, so a matrix with $A x = L(x)$ for all $x$ has $i$-th column $L(e_i)$.
]

#example[The case $c = 1$][
A linear map $L : RR -> RR^r$ is determined by the single vector $L(1) = v$, since $L(x) = L(x dot 1) = x v$. Its matrix is the column $v$, and $L(x) = v [x]$.
]

So the passage between linear maps and matrices goes both ways:
$ {"linear maps" RR^c -> RR^r} & stretch(<-->)^"bijection" {r times c "matrices"} \
(x |-> A x) & arrow.l.bar A \
f & arrow.r.bar [f(e_1) dots.c f(e_c)]. $
The two assignments are inverse to each other. Starting from $A$, the matrix with columns $A e_i$ is $A$ again; starting from $f$, the theorem says $f(x) = [f(e_1) dots.c f(e_c)] x$.

=== Kernel and image

Two subspaces come with every linear map, and they answer the two questions of @sec:subspaces-rn.

#definition[
Let $f : RR^c -> RR^r$ be linear with matrix $A$.
+ The _kernel_, or _null space_, is $ker f = "Nul"(A) = {x in RR^c : A x = 0}$.
+ The _image_, or _column space_, is $"im" f = "Col"(A) = {A x : x in RR^c} subset RR^r$.
] <def:ker-im>

The kernel is a subspace of the domain by @prop:two-subspaces(b), since it is the solution set of a homogeneous system. The image is a subspace of the codomain: by the column picture it is the span of the columns of $A$, which is why it is also called the column space. (Directly: $f(x) + f(y) = f(x + y)$ and $a f(x) = f(a x)$ are again in the image.) In these words, $f$ is injective exactly when $ker f = {0}$, and surjective exactly when $"im" f = RR^r$.

=== Bases and coordinates

In @comp:homogeneous every solution of $A x = 0$ was written as a combination of four vectors, and each solution in only one way, since the weights were the values of the free variables. A set of vectors with this property is what we want in general.

#definition[
A _basis_ of a subspace $W$ is a subset $B subset W$ such that every $w in W$ can be written in exactly one way as a linear combination of vectors of $B$.
] <def:basis>

(We will soon define vector spaces in general, in @sec:vector-spaces, and the definition will be the same; for now $W$ is a subspace of some $RR^n$.) If $B = (w_1, dots, w_n)$ is a finite basis, taken in a fixed order, each $w in W$ is
$ w = c_1 w_1 + dots.c + c_n w_n $
for a unique column $(c_1, dots, c_n)^T$, called the _coordinates_ of $w$ with respect to $B$. Two facts about bases will be proved in @sec:dimension: every subspace (of $RR^n$, and every finite dimensional vector space) has a basis, and any two bases have the same number of elements, its _dimension_.

The definition asks for two things: that every $w$ can be written as a combination (existence), and in only one way (uniqueness). Let us look at what a failure of uniqueness means. Two different expressions
$ a_1 w_1 + dots.c + a_n w_n = b_1 w_1 + dots.c + b_n w_n, quad a_i != b_i "for some" i, $
give, by subtraction, $sum c_i w_i = 0$ with $c_i = a_i - b_i$ not all zero. And conversely, such a relation gives two different expressions for $0$ (the other being $0 = sum 0 dot w_i$). So uniqueness for every vector is the same as uniqueness for the vector $0$.

#definition[
A set $S$ of vectors is _linearly independent_ if the only way to write $0$ as a linear combination of finitely many distinct vectors of $S$ is with all weights zero:
$ c_1 v_1 + dots.c + c_k v_k = 0, thin v_i in S "distinct" quad ==> quad c_1 = dots.c = c_k = 0. $
Otherwise $S$ is _linearly dependent_.
] <def:independent>

#proposition[
A subset $B$ of $W$ is a basis of $W$ if and only if it is linearly independent and spans $W$.
] <prop:basis-indep-span>

#proof[
"Spans $W$" is the existence half of the definition of a basis. By the discussion above, "linearly independent" is the uniqueness half.
]

How do we find a basis? There are two natural ways to try: start with a set that spans and throw vectors away, or start with an independent set and add vectors. The next proposition says where each of them should stop. "Minimal" and "maximal" are meant with respect to inclusion: a minimal spanning set spans, but no proper subset of it does.

#proposition[
Let $W$ be a subspace.
+ A minimal spanning set of $W$ is a basis.
+ A maximal linearly independent subset of $W$ is a basis.
] <prop:min-max-basis>

#proof[
(a) Let $S$ span $W$, and suppose $S$ is dependent: $sum c_i v_i = 0$ with some $c_j != 0$. Then
$ v_j = -c_j^(-1) sum_(i != j) c_i v_i $
is in the span of $S without {v_j}$, so every combination of vectors of $S$ is also a combination of vectors of $S without {v_j}$, and this smaller set still spans $W$. So $S$ was not minimal. Hence a minimal spanning set is independent, and it is a basis by @prop:basis-indep-span.

(b) Let $S$ be independent, and suppose $S$ does not span $W$: there is $w in W$ outside $"span"(S)$. Then $S union {w}$ is still independent. Indeed, in a relation $a w + sum c_i v_i = 0$, if $a != 0$ then $w = -a^(-1) sum c_i v_i in "span"(S)$, which is false; so $a = 0$, and then all $c_i = 0$ because $S$ is independent. So $S$ was not maximal. Hence a maximal independent set spans $W$, and it is a basis.
]

Both proofs contain a useful fact, which we record for later use in @sec:table.

#lemma[
Let $S$ be a set of vectors.
+ $S$ is dependent if and only if some $v in S$ lies in the span of $S without {v}$.
+ If $S$ is independent and $w in.not "span"(S)$, then $S union {w}$ is independent.
] <lem:dependent>

#exc[
  #exercise[Find the matrix of the linear map $RR^3 -> RR^2$, $(x, y, z) |-> (x - z, 2 y + z)$.][Its columns are the images of $e_1, e_2, e_3$: $mat(1, 0, -1; 0, 2, 1)$.]
  #exercise[Is ${(1, 2, 3)^T, (2, 3, 4)^T, (3, 4, 5)^T}$ linearly independent? Is ${(1, 0, 0)^T, (1, 1, 0)^T, (1, 1, 1)^T}$?][The first is dependent: $(1, 2, 3) - 2(2, 3, 4) + (3, 4, 5) = 0$. The second is independent: in $a(1, 0, 0) + b(1, 1, 0) + c(1, 1, 1) = 0$ the third entry gives $c = 0$, then the second $b = 0$, then $a = 0$.]
  #exercise[Show that a set containing $0$ is dependent, and that a set ${v, w}$ of two nonzero vectors is dependent exactly when $v$ and $w$ are proportional.][$1 dot 0 = 0$ is a nontrivial relation. If $a v + b w = 0$ with $(a, b) != 0$, both $a$ and $b$ are nonzero (otherwise $v$ or $w$ would be $0$), so $w = -a b^(-1) v$; conversely $w = c v$ gives $c v - w = 0$.]
]
