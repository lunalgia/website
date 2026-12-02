// course: Algebra 1, lecture: 11, date: 2026-08-27
// Source: Board work/2026-08-27.pdf.
#import "../style.typ": *

== Coordinates <sec:coordinates>
#lecture(11)[Thursday 27 August 2026]

A linear map $f : V -> W$ is a function with $f(v_1 + v_2) = f(v_1) + f(v_2)$ and $f(a v) = a f(v)$. Geometrically, it sends lines to lines together with their parametrisation: the line $t |-> p + t v$ goes to $t |-> f(p) + t f(v)$, which is again a line traversed at the matching speed, unless $f(v) = 0$, in which case the whole line collapses to the point $f(p)$.

=== The map defined by a list of vectors

Every list of vectors gives a linear map out of $RR^n$, and the properties of the list are properties of the map. This is the most useful observation of the week.

Let $v_1, dots, v_n$ be a list of vectors of $V$, in order, possibly with repetitions, and define
$ f : RR^n -> V, quad vec(c_1, dots.v, c_n) |-> c_1 v_1 + dots.c + c_n v_n, $
so that $f(e_i) = v_i$.

#proposition[
+ $f$ is linear.
+ $f$ is surjective if and only if $v_1, dots, v_n$ span $V$.
+ $f$ is injective if and only if $v_1, dots, v_n$ are distinct and ${v_1, dots, v_n}$ is linearly independent.
] <prop:list-map>

#proof[
(a) $f(c + c') = sum (c_i + c'_i) v_i = f(c) + f(c')$, and similarly for multiples.

(b) The image of $f$ is the set of all combinations of the $v_i$, which is their span.

(c) $f$ is injective exactly when $ker f = 0$, that is, when $sum c_i v_i = 0$ only for $c = 0$. A repetition $v_i = v_j$ with $i != j$ gives $f(e_i - e_j) = 0$, which is why the vectors must be distinct when we speak of the _set_ ${v_1, dots, v_n}$.
]

#theorem[
The map $f : RR^n -> V$, $c |-> sum c_i v_i$, is an isomorphism if and only if $(v_1, dots, v_n)$ is a basis of $V$.
] <thm:coord-iso>

When it is, its inverse is the _coordinate map_ with respect to the _ordered_ basis $B = (v_1, dots, v_n)$, and we write
$ [v]_B = f^(-1)(v) = vec(c_1, dots.v, c_n) quad "where" quad v = c_1 v_1 + dots.c + c_n v_n. $
Order matters: listing the same basis vectors in another order permutes the coordinates.

#computation[Two questions about bases of $RR^n$][
_Is $(1, 2, 3)^T, (4, 5, 6)^T, (7, 8, 9)^T$ a basis of $RR^3$?_ By @thm:table we ask whether the columns of
$ mat(1, 4, 7; 2, 5, 8; 3, 6, 9) $
are independent. They are not: column $3$ is $2$ times column $2$ minus column $1$. So this is not a basis.

_Find the coordinates of $(5, 7)^T$, and of a general $(p, q)^T$, with respect to the basis $B = ((1, 2)^T, (3, 4)^T)$ of $RR^2$._ We want $x_1 (1, 2)^T + x_2 (3, 4)^T = (5, 7)^T$, which is the system
$ mat(1, 3; 2, 4) vec(x_1, x_2) = vec(5, 7), quad mat(1, 3, 5; 2, 4, 7; augment: #2) stretch(->)^(R_2 - 2 R_1) mat(1, 3, 5; 0, -2, -3; augment: #2). $
So $x_2 = 3\/2$ and $x_1 = 5 - 3 dot 3\/2 = 1\/2$.

_Check._ $1/2 (1, 2)^T + 3/2 (3, 4)^T = (1\/2 + 9\/2, 1 + 6)^T = (5, 7)^T$.

For a general vector the same system has the matrix $P = mat(1, 3; 2, 4)$, whose columns are the basis vectors, and
$ [vec(p, q)]_B = P^(-1) vec(p, q) = -1/2 mat(4, -3; -2, 1) vec(p, q) = vec((3 q - 4 p)\/2, (2 p - q)\/2). $
] <comp:coordinates>

So taking coordinates with respect to a basis of $RR^n$ is multiplication by $P^(-1)$, where the columns of $P$ are the basis vectors. This is the first instance of the change of basis formula of @sec:matrix-product. (The inverse of a $2 times 2$ matrix used here is computed in @sec:matrix-product, and explained in @sec:det-exist.)

=== Isomorphisms carry everything across

If $f : V -> W$ is an isomorphism, every statement of linear algebra that is true in $V$ becomes a true statement in $W$ after applying $f$. For instance, if $B$ is a basis of $V$ then $f(B)$ is a basis of $W$. This rests on two facts, each of which holds for half of an isomorphism.

#proposition[
Let $f : V -> W$ be linear.
+ If $f$ is injective, it sends independent sets to independent sets.
+ If $f$ is surjective, it sends spanning sets of $V$ to spanning sets of $W$.
] <prop:iso-transport>

#proof[
(a) If $sum c_i f(v_i) = 0$, then $f(sum c_i v_i) = 0$, so $sum c_i v_i = 0$ by injectivity, and all $c_i = 0$ if the $v_i$ are independent.

(b) Every $w in W$ is $f(v)$ for some $v = sum c_i v_i$, so $w = sum c_i f(v_i)$.
]

#remark[
The inverse of an isomorphism is an isomorphism, and the composite of two linear maps is linear: $g(f(v + v')) = g(f(v) + f(v')) = g(f(v)) + g(f(v'))$, and similarly for multiples. So the composite of two isomorphisms is an isomorphism, and $tilde.equiv$ is an equivalence relation on vector spaces.
]

These remarks give a second proof that the dimension is well defined. If $V$ has bases with $n$ and with $k$ elements, then by @thm:coord-iso
$ RR^n tilde.equiv V tilde.equiv RR^k, $
so $RR^n tilde.equiv RR^k$. An isomorphism carries the standard basis of $RR^n$ to a basis of $RR^k$ with $n$ elements, and a basis of $RR^k$ has $k$ elements by @cor:basis-rn, so $n = k$. The first proof (@cor:dimension) worked inside $V$; this one pushes everything into $RR^n$, where row reduction has already done the work.

=== What comes next

The board closed with a list of what we will do with coordinates.
- Convert coordinates with respect to one basis of $V$ into coordinates with respect to another.
- Find the matrix of a linear map $f : V -> W$, once bases $B$ of $V$ and $C$ of $W$ are chosen.
- Translate between the matrix of $f$ with respect to $B, C$ and its matrix with respect to other bases $B', C'$.
- Discover matrix multiplication.
- Prove the rank-nullity theorem for linear maps between abstract spaces.

#knowcold[
- $A x$ is the combination of the columns of $A$ with weights $x$; every linear map $RR^c -> RR^r$ is $x |-> A x$ with columns $f(e_i)$ (@thm:linear-is-matrix).
- The table of @thm:table, and its consequence: injective needs $r >= c$, surjective needs $r <= c$.
- Bases of $"Row"(A)$, $"Nul"(A)$, $"Col"(A)$ from one row reduction; the columns for $"Col"(A)$ are taken from $A$.
- If $m$ vectors span $V$, every independent set in $V$ has at most $m$ elements (@thm:indep-span), and its proof by a matrix with more columns than rows.
- Independent sets extend to bases, spanning sets shrink to bases; $n$ independent or $n$ spanning vectors in an $n$-dimensional space form a basis.
- A bijective linear map is an isomorphism, and a basis is the same thing as an isomorphism $RR^n -> V$.
]

#exc[
  #exercise[Find the coordinates of $(1, 0, 0)^T$ with respect to the basis $(1, 1, 0)^T, (0, 1, 1)^T, (1, 0, 1)^T$ of $RR^3$.][Solve $a(1, 1, 0) + b(0, 1, 1) + c(1, 0, 1) = (1, 0, 0)$: $a + c = 1$, $a + b = 0$, $b + c = 0$, so $a = c = 1\/2$, $b = -1\/2$.]
  #exercise[Show that a linear map $f : V -> W$ between spaces of the same finite dimension is injective if and only if it is surjective.][If $f$ is injective, it sends a basis of $V$ to $n = dim W$ independent vectors of $W$, which form a basis by @cor:n-vectors, so $f$ is onto. If $f$ is surjective, it sends a basis of $V$ to $n$ vectors spanning $W$, hence a basis; a combination $sum c_i v_i$ in the kernel then has $sum c_i f(v_i) = 0$, so all $c_i = 0$.]
]
