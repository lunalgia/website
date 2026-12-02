// course: Algebra 1, lecture: 10, date: 2026-08-26
// Source: Board work/2026-08-26.pdf.
#import "../style.typ": *

== Dimension <sec:dimension>
#lecture(10)[Wednesday 26 August 2026]

Recall the situation. A vector space over $RR$ is an abelian group $(V, +)$ with a scalar multiplication satisfying four rules (@def:vector-space), and the formal consequences, such as $0 v = 0$ and $(-1) v = -v$, were proved in @prop:axioms-consequences. Linear combinations, spans, independence, bases, subspaces and linear maps are defined as in $RR^n$. Collecting what we know about bases (@prop:basis-indep-span and @prop:min-max-basis):

#theorem[
For a subset $B$ of a vector space $V$, the following are equivalent:
+ $B$ is independent and spans $V$ (the definition of a basis);
+ $B$ is a minimal spanning set of $V$;
+ $B$ is a maximal independent subset of $V$;
+ every vector of $V$ can be written in exactly one way as a linear combination of vectors of $B$.
] <thm:basis-equiv>

The weights in (d) are the coordinates of $v$ with respect to $B$. (We have shown that (b) and (c) imply (a). Conversely, a basis is a minimal spanning set because removing any $v in B$ leaves a set whose span misses $v$, by independence; and it is a maximal independent set because adding any $w$ produces a dependent set, since $w$ is already in the span.)

From now on $V$ is _finite dimensional_: it has a finite spanning set $S$. We have seen that $V$ has a basis, by deleting vectors from $S$ (strategy (B) of @sec:table). What remains is to show that all bases have the same size.

=== The key inequality

Let us finish the example at the end of @sec:row-col-rank. There ${v_1, v_2}$ and ${w_1, w_2, w_3}$ were bases of $V$ and
$ [w_1, w_2, w_3] = [v_1, v_2] A, quad A = mat(a_1, b_1, c_1; a_2, b_2, c_2). $
The idea is to use this to find a relation among the $w$'s. The matrix $A$ is $2 times 3$, so its REF cannot have a pivot in every column, and by @thm:table there is a nonzero $x in RR^3$ with $A x = 0$. Multiply both sides of the equation on the right by $x$ and use associativity:
$ x_1 w_1 + x_2 w_2 + x_3 w_3 = [w_1, w_2, w_3] x = ([v_1, v_2] A) x = [v_1, v_2] (A x) = [v_1, v_2] vec(0, 0) = 0. $
This is a nontrivial relation among the $w$'s, which contradicts their independence.

Notice what the argument used. It never used that the $v$'s are independent, nor that the $w$'s span. It used only that $v_1, v_2$ _span_ $V$ (to write the $w$'s in terms of them) and that $w_1, w_2, w_3$ are _independent_. So the same argument proves much more.

#theorem[
If $V$ is spanned by $m$ vectors, then every linearly independent subset of $V$ has at most $m$ elements.
] <thm:indep-span>

#proof[
Let $v_1, dots, v_m$ span $V$, and suppose $w_1, dots, w_k$ are independent with $k > m$. Since the $v$'s span, $w_j = sum_i a_(i j) v_i$ for some scalars, that is,
$ [w_1, dots, w_k] = [v_1, dots, v_m] A, quad A = (a_(i j)) "of size" m times k. $
Since $k > m$, the REF of $A$ has a free variable, and there is a nonzero $x in RR^k$ with $A x = 0$. Then
$ sum_j x_j w_j = [w_1, dots, w_k] x = [v_1, dots, v_m] (A x) = 0, $
a nontrivial relation among the $w$'s. This contradicts their independence, so $k <= m$.
]

There is a second way to find the relation, by row reducing the transpose. For the example, the $3 times 2$ matrix $A^T$ has at most $2$ pivots, so its REF $E A^T$ has a zero last row, for some invertible $E$. The last row $y^T$ of $E$ is nonzero and $y^T A^T = 0$, that is, $y_1 (a_1, a_2) + y_2 (b_1, b_2) + y_3 (c_1, c_2) = 0$. Reading this coefficient by coefficient on $v_1, v_2$ gives $y_1 w_1 + y_2 w_2 + y_3 w_3 = 0$. It is the same argument with rows and columns exchanged.

#corollary[
Let $V$ be finite dimensional.
+ Any two bases of $V$ have the same number of elements.
+ Every linearly independent subset of $V$ can be extended to a basis.
] <cor:dimension>

#proof[
(a) If $B$ and $B'$ are bases, then $B$ spans and $B'$ is independent, so $|B'| <= |B|$ by @thm:indep-span. By symmetry $|B| <= |B'|$.

(b) This is strategy (A) of @sec:table. Let $I$ be independent. If $"span"(I) != V$, pick $w in.not "span"(I)$; then $I union {w}$ is independent by @lem:dependent(b). Repeat. By @thm:indep-span an independent set has at most $|S|$ elements, for a finite spanning set $S$, so the process stops, and it stops exactly when the set spans $V$, that is, at a basis.
]

#definition[
The _dimension_ $dim V$ of a finite dimensional vector space $V$ is the number of elements of any basis of $V$.
] <def:dimension>

#example[
$dim RR^n = n$, with the standard basis. The polynomials of degree at most $2$ have dimension $3$, with basis $1, x, x^2$. The $r times c$ matrices have dimension $r c$, with the matrix units as a basis. The zero space has dimension $0$: its basis is the empty set.
]

Once the dimension is known, half of the work of checking a basis can be skipped.

#corollary[
Let $dim V = n$. Then any $n$ linearly independent vectors of $V$ form a basis, and any $n$ vectors that span $V$ form a basis.
] <cor:n-vectors>

#proof[
$n$ independent vectors can be extended to a basis by @cor:dimension(b), and the basis has $n$ elements, so nothing was added. $n$ spanning vectors contain a basis (strategy (B)), and the basis has $n$ elements, so nothing was removed.
]

#corollary[
A subspace $W$ of a finite dimensional $V$ is finite dimensional, with $dim W <= dim V$, and $dim W = dim V$ only if $W = V$.
] <cor:subspace-dim>

#proof[
An independent subset of $W$ is independent in $V$, so it has at most $dim V$ elements by @thm:indep-span. So strategy (A), run inside $W$, stops after at most $dim V$ steps, at a basis of $W$. If $dim W = dim V$, this basis of $W$ is $n$ independent vectors in $V$, hence a basis of $V$ by @cor:n-vectors, and $W = V$.
]

This finally settles the question of @sec:rref: a subspace of $RR^3$ has dimension $0, 1, 2$ or $3$, and is ${0}$, a line, a plane or $RR^3$ accordingly.

=== Isomorphisms

When are two vector spaces "the same"? When there is a dictionary between them that respects the operations.

#definition[
An _isomorphism_ is a linear map $f : V -> W$ that has an inverse linear map $g : W -> V$, that is, $f compose g = "id"_W$ and $g compose f = "id"_V$. If one exists, $V$ and $W$ are _isomorphic_, $V tilde.equiv W$.
]

The definition asks for the inverse to be linear. In fact this is automatic.

#proposition[
If $f : V -> W$ is a bijective linear map, then its inverse $f^(-1)$ is linear, so $f$ is an isomorphism.
] <prop:bijective-iso>

#proof[
Let $a, b in W$. Since $f$ is linear,
$ f(f^(-1)(a) + f^(-1)(b)) = f(f^(-1)(a)) + f(f^(-1)(b)) = a + b, $
and applying $f^(-1)$ to both sides gives $f^(-1)(a) + f^(-1)(b) = f^(-1)(a + b)$. Similarly $f(c f^(-1)(a)) = c a$ gives $c f^(-1)(a) = f^(-1)(c a)$.
]

#example[Coordinates][
If $v_1, dots, v_n$ is a basis of $V$, then
$ RR^n -> V, quad vec(a_1, dots.v, a_n) |-> a_1 v_1 + dots.c + a_n v_n $
is an isomorphism. It is linear; it is surjective because the $v_i$ span; it is injective because they are independent. Its inverse takes a vector to its coordinates.
] <ex:coordinate-iso>

This is the precise sense of the remark in @sec:vector-spaces that every finite dimensional space is a copy of some $RR^n$. Notice that the copy depends on the choice of the basis. This is the "violence" of @sec:overview, and @sec:matrix-product and @sec:change-basis are about its consequences.

#exc[
  #exercise[Extend $(1, 1, 0)^T$, $(0, 1, 1)^T$ to a basis of $RR^3$.][$e_1$ works: $(1, 1, 0)$, $(0, 1, 1)$, $(1, 0, 0)$ is independent, since the matrix with these columns has determinant $1$; or row reduce it. By @cor:n-vectors three independent vectors in $RR^3$ form a basis.]
  #exercise[Find the dimension of the space of $n times n$ symmetric matrices, and of the space of $n times n$ matrices with trace $0$.][Symmetric: a basis is $E_(i i)$ and $E_(i j) + E_(j i)$ for $i < j$, so the dimension is $n + n(n - 1)\/2 = n(n + 1)\/2$. Trace zero: $E_(i j)$ for $i != j$ and $E_(i i) - E_(n n)$ for $i < n$, so $n^2 - 1$.]
  #exercise[Show that the polynomials $1, x - 1, (x - 1)^2$ form a basis of the polynomials of degree at most $2$, and find the coordinates of $x^2$.][They are $3$ polynomials of distinct degrees, hence independent (look at the highest degree in a relation), and the space has dimension $3$. $x^2 = ((x - 1) + 1)^2 = (x - 1)^2 + 2(x - 1) + 1$, so the coordinates are $(1, 2, 1)$.]
]
