// course: Algebra 1, lecture: 13, date: 2026-09-02
// Source: Board work/2026-09-02.pdf. Board 2 was corrected after class: f(v_i),
// not f(v)_i.
#import "../style.typ": *

== Composition and the matrix product <sec:matrix-product>
#lecture(13)[Wednesday 2 September 2026]

Let us give names to the end of @sec:rank-nullity. For an ordered basis $B = (v_1, dots, v_n)$ of $V$, the map $RR^n -> V$, $c |-> sum c_i v_i$, is an isomorphism, and its inverse $alpha : V -> RR^n$, $alpha(v) = [v]_B$, is the _coordinate map_ of $B$. Take a second space $W$ with ordered basis $C = (w_1, dots, w_k)$ and coordinate map $beta$, and a linear map $f : V -> W$. The square
$ #grid(columns: 7, align: center + horizon, column-gutter: 0.8em, row-gutter: 0.8em,
  $V$, $stretch(->)^f$, $W$, [#h(2em)], $v$, $stretch(|->)^f$, $f(v)$,
  $alpha arrow.b$, [], $arrow.b beta$, [], $arrow.b$, [], $arrow.b$,
  $RR^n$, $stretch(->)$, $RR^k$, [], $[v]_B$, $stretch(|->)$, $[f(v)]_C$,
) $
translates the abstract map in the top row into a concrete map in the bottom row, and the bottom map is multiplication by a unique matrix.

#definition[
The _matrix of $f$ with respect to $B$ and $C$_ is the $k times n$ matrix $M_(B, C)(f)$ whose $i$-th column is $[f(v_i)]_C$. It is the unique matrix with
$ [f(v)]_C = M_(B, C)(f) [v]_B quad "for all" v in V. $
] <def:matrix-of-map>

So once bases are chosen we have a dictionary,
$ "vector" & <--> "column of coordinates", \
"linear map" & <--> "matrix", $
and the question is what the dictionary does to composition.

=== Discovering the product

Let $f : V -> W$ and $g : W -> U$ be linear, and choose bases $B, C, D$ of $V, W, U$. The composite $g compose f$ has a matrix $M_(B, D)(g compose f)$, and we want to find it from the matrices of $f$ and $g$. For every $v in V$,
$ [g(f(v))]_D = M_(C, D)(g) [f(v)]_C = M_(C, D)(g) (M_(B, C)(f) [v]_B) = (M_(C, D)(g) M_(B, C)(f)) [v]_B, $
where the last step is the associativity $A (B x) = (A B) x$ for a column $x$ (Tutorial 3, problem 8). But $[g(f(v))]_D = M_(B, D)(g compose f) [v]_B$ too. Two matrices that agree on every $[v]_B$ agree on every column, since $alpha$ is onto, and so they are equal.

#theorem[
$ M_(B, D)(g compose f) = M_(C, D)(g) thin M_(B, C)(f). $
] <thm:matrix-of-composition>

#slogan[Composition of linear maps $<-->$ multiplication of matrices.]

Read backwards, this explains the definition of the product: $A B$ is the matrix of "first $B$, then $A$". Its $j$-th column is $A$ applied to the $j$-th column of $B$, which is the rule row times column, and the product is defined only when the inner sizes agree because the maps must be composable. Two consequences:

+ Matrix multiplication is associative, $(A B) C = A (B C)$, because composition of functions is: both sides are the matrix of the composite of three maps.
+ Inverse matrices correspond to inverse linear maps.

=== Inverse matrices

#definition[
An _inverse_ of a matrix $A$ is a matrix $B$ with $A B = I$ and $B A = I$. If one exists, $A$ is _invertible_, and the inverse is unique (if $B$ and $B'$ are inverses, $B = B A B' = B'$); it is written $A^(-1)$.
]

#proposition[
+ An invertible matrix is square.
+ For square matrices, $A B = I$ implies $B A = I$.
] <prop:inverse-square>

#proof[
(a) Let $A$ be $r times c$. If $A B = I_r$, every $y = A (B y)$ is in the image of $x |-> A x$, so the map is onto and $r <= c$ by @thm:table. If $B A = I_c$, then $A x = 0$ implies $x = B A x = 0$, so the map is injective and $r >= c$.

(b) If $A$ is $n times n$ and $A B = I$, then $x |-> A x$ is onto. Its REF has a pivot in each of its $n$ rows, hence in each of its $n$ columns, so the map is also injective. A bijective linear map has a linear inverse (@prop:bijective-iso), which is multiplication by some matrix $A'$ with $A A' = A' A = I$. Then $B = (A' A) B = A' (A B) = A'$.
]

How do we compute an inverse? If $A$ is invertible, then $x |-> A x$ is injective and $A$ is square, so its RREF has a pivot in every column and is the identity. Conversely, if the RREF of $A$ is $I$, row operations $E_1, dots, E_N$ take $A$ to $I$:
$ A -> E_1 A -> E_2 E_1 A -> dots.c -> (E_N dots.c E_1) A = I. $
So $E_N dots.c E_1$ is a left inverse of $A$, hence its inverse by @prop:inverse-square. And it is what the same operations do to $I$:
$ I -> E_1 -> E_2 E_1 -> dots.c -> E_N dots.c E_1 = A^(-1). $

#proposition[
A square matrix $A$ is invertible if and only if its RREF is $I$. To find $A^(-1)$, row reduce $[A | I]$; if the left half becomes $I$, the right half is $A^(-1)$, and if not, $A$ is not invertible.
] <prop:inverse-algorithm>

#computation[An inverse][
For $A = mat(1, 3; 2, 4)$ from @comp:coordinates:
$ mat(1, 3, 1, 0; 2, 4, 0, 1; augment: #2)
& stretch(->)^(R_2 - 2 R_1) mat(1, 3, 1, 0; 0, -2, -2, 1; augment: #2) \
& stretch(->)^(-1/2 R_2) mat(1, 3, 1, 0; 0, 1, 1, -1\/2; augment: #2)
stretch(->)^(R_1 - 3 R_2) mat(1, 0, -2, 3\/2; 0, 1, 1, -1\/2; augment: #2). $
So $A^(-1) = mat(-2, 3\/2; 1, -1\/2)$, which agrees with the formula used in @comp:coordinates.

_Check._ $mat(1, 3; 2, 4) mat(-2, 3\/2; 1, -1\/2) = mat(-2 + 3, 3\/2 - 3\/2; -4 + 4, 3 - 2) = I$.
]

=== Change of basis in one space

Now the "penitence" of @sec:overview. Let $B = (v_1, dots, v_n)$ and $B' = (v'_1, dots, v'_n)$ be two ordered bases of $V$; think of $B$ as old and $B'$ as new. Write each new vector in terms of the old ones,
$ v'_j = p_(1 j) v_1 + p_(2 j) v_2 + dots.c + p_(n j) v_n, quad j = 1, dots, n. $
With the row-of-vectors notation of @sec:row-col-rank, these $n$ equations are one:
$ [v'_1 dots.c v'_n] = [v_1 dots.c v_n] P, quad "that is," quad B' = B P, $
where the _change of basis matrix_ $P$ has as its $j$-th column $[v'_j]_B$, the old coordinates of the $j$-th new vector. $P$ is invertible: writing the old vectors in terms of the new gives $B = B' P'$ for some $P'$, so $B = B P P'$, and since coordinates with respect to $B$ are unique, $P P' = I$. So $B = B' P^(-1)$.

How do coordinates change?

#theorem[
If $B' = B P$, then for every $v in V$
$ [v]_(B') = P^(-1) [v]_B, quad [v]_B = P [v]_(B'). $
] <thm:change-coordinates>

#proof[
In the row notation, a vector is its basis times its coordinates: $v = B [v]_B = B' [v]_(B')$. Substituting $B = B' P^(-1)$,
$ B' (P^(-1) [v]_B) = B [v]_B = v = B' [v]_(B'), $
and since coordinates with respect to $B'$ are unique, $P^(-1) [v]_B = [v]_(B')$.
]

#caution[
The matrix $P$ expresses the new basis vectors in old coordinates, but coordinates are converted from old to new by $P^(-1)$. Basis vectors and coordinates change in opposite directions; they are said to transform _contragrediently_. When a formula seems to come out with $P$ where $P^(-1)$ is expected, check which way $P$ was defined.
]

#example[
In $RR^2$ with old basis $B = (e_1, e_2)$ and new basis $B' = ((1, 2)^T, (3, 4)^T)$, the matrix $P$ has the new vectors as columns, $P = mat(1, 3; 2, 4)$, and $[v]_B$ is just $v$. The theorem says $[v]_(B') = P^(-1) v$, which is what we found by row reduction in @comp:coordinates.
]

The same question for a linear map $f : V -> W$, where $W$ also changes basis from $C$ to $C' = C Q$, has the answer
$ M_(B', C')(f) = Q^(-1) M_(B, C)(f) P. $
It was left to us to prove, and it is the first thing in @sec:change-basis.

#exc[
  #exercise[Let $f, g : RR^2 -> RR^2$ be the rotation by $pi\/2$ and the reflection in the $x$-axis. Find the matrices of $f compose g$ and $g compose f$, and describe these maps.][$f = mat(0, -1; 1, 0)$, $g = mat(1, 0; 0, -1)$. $f g = mat(0, 1; 1, 0)$, the reflection in $y = x$; $g f = mat(0, -1; -1, 0)$, the reflection in $y = -x$.]
  #exercise[Invert $mat(1, 1, 0; 0, 1, 1; 0, 0, 1)$.][$mat(1, -1, 1; 0, 1, -1; 0, 0, 1)$.]
  #exercise[Show that if $A$ and $B$ are invertible $n times n$ matrices, so is $A B$, with $(A B)^(-1) = B^(-1) A^(-1)$. Why is the order reversed?][$(A B)(B^(-1) A^(-1)) = A A^(-1) = I$. To undo "first $B$, then $A$", undo $A$ first.]
]
