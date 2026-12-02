// course: Algebra 1, lecture: 14, date: 2026-09-08
// Source: Board work/2026-09-08.pdf. The determinant remarks (board 5) were
// reorganised after class. The board's first line of the 2 x 2 computation had
// the columns as a e_1 + b e_2, c e_1 + d e_2; the version below is consistent
// with column 1 = (a, c)^T.
#import "../style.typ": *

== Change of basis for a linear map <sec:change-basis>
#lecture(14)[Tuesday 8 September 2026]

Bases give us a dictionary between abstract linear maps and matrices (@def:matrix-of-map). We now ask how the matrix of a map changes when the bases do.

Let $f : V -> W$ be linear. Let $V$ have ordered bases $B$ and $B' = B P$, and $W$ have ordered bases $C$ and $C' = C Q$, and write $A = M_(B, C)(f)$, so that $[f(v)]_C = A [v]_B$. We want the matrix $A'$ with $[f(v)]_(C') = A' [v]_(B')$. Using @thm:change-coordinates twice,
$ [f(v)]_(C') = Q^(-1) [f(v)]_C = Q^(-1) A [v]_B = Q^(-1) A P [v]_(B'). $

#theorem[
$ M_(B', C')(f) = Q^(-1) thin M_(B, C)(f) thin P. $
] <thm:change-matrix>

Read from right to left, the formula is a route through the dictionary: convert new coordinates in $V$ to old ones ($P$), apply $f$ in the old bases ($A$), and convert the result from old to new coordinates in $W$ ($Q^(-1)$).

=== Operators and similarity

A linear map $T : V -> V$ from a space to itself is called an _operator_ on $V$. For an operator we use the same basis on both sides, so $Q = P$ and the formula becomes
$ M_(B', B')(T) = P^(-1) thin M_(B, B)(T) thin P. $

#definition[
Two square matrices $A$ and $A'$ are _similar_ if $A' = P^(-1) A P$ for some invertible $P$.
]

Similar matrices are the same operator written in two bases. This is where eigenanalysis, Level 1 of @sec:overview, begins: given $A$, find $P$ making $P^(-1) A P$ as simple as possible.

=== The normal form of a linear map

When the bases on the two sides may be chosen independently, much more simplification is possible, and the formula $Q^(-1) A P$ draws together several threads of the course: row and column operations, the rank-nullity theorem in both its forms, and change of basis. Let us see how.

Take the bases from the first proof of @thm:rank-nullity. In $V$, choose a basis $k_1, dots, k_n$ of $ker f$ and extend it by $v_1, dots, v_r$; list the $v$'s first:
$ B = (v_1, dots, v_r, k_1, dots, k_n). $
In $W$, the vectors $f(v_1), dots, f(v_r)$ are a basis of $"im" f$; extend them in any way to a basis $C$ of $W$. Since $f(v_i)$ is the $i$-th vector of $C$ and $f(k_j) = 0$, the matrix of $f$ is
$ M_(B, C)(f) = mat(I_r, 0; 0, 0; augment: #(hline: 1, vline: 1)), $
with $r$ the rank of $f$ and $n$ zero columns.

#theorem[
For every $k times n$ matrix $A$ of rank $r$ there are invertible matrices $Q$ ($k times k$) and $P$ ($n times n$) with
$ Q^(-1) A P = mat(I_r, 0; 0, 0; augment: #(hline: 1, vline: 1)). $
] <thm:rank-normal-form>

#proof[
Apply the construction above to $f(x) = A x$, whose matrix in the standard bases is $A$, and use @thm:change-matrix; $P$ and $Q$ are the change of basis matrices from the standard bases to $B$ and $C$.
]

There is also a computational way to see this. Left multiplication by invertible matrices is doing row operations; right multiplication by invertible matrices is doing column operations (the same operations on the columns, as one sees by transposing). Row reduce $A$ to its RREF. Then use column operations to clear every entry to the right of a pivot, which is possible since each pivot is a $1$ with zeros above and below it, and move the pivot columns to the front. What remains is the normal form.

So, up to the choice of bases on both sides, a linear map is described by a single number, its rank. The number $n - r$ of zero columns is the nullity, and the rank-nullity theorem is the count of the columns of the normal form.

#note[The board marked this point with "Here endeth Linear Algebra 0 (sort of, at least for now)."]

=== Determinants

We now begin the determinant, which will be our main tool for eigenvalues. The theorem it rests on is a characterisation.

#theorem[
There is exactly one function $det : M_n (RR) -> RR$ that, regarded as a function of the $n$ columns of the matrix, has the following properties:
+ it is _multilinear_: linear in column $i$ when the other columns are fixed, for each $i$;
+ it is _alternating_: $det A = 0$ whenever two adjacent columns of $A$ are equal;
+ $det I = 1$.
] <thm:det-characterised>

It will turn out that "column" can be replaced everywhere by "row", and that "adjacent" can be dropped. The proof takes the next two lectures. First, why these three properties?

#para[Volume.] Think of $det(c_1, c_2, c_3)$ as the volume of the box (parallelepiped) spanned by the columns $c_1, c_2, c_3$ of a $3 times 3$ matrix. Property (c) says that the unit cube has volume $1$. Property (b) says that a box with two equal edges is flat and has volume $0$. Property (a) is the interesting one: it says, for example, that
$ det(c_1, c_2, c_3) + det(c'_1, c_2, c_3) = det(c_1 + c'_1, c_2, c_3). $
Why should volume do this? Fix $c_2$ and $c_3$. They span a parallelogram, the base of the box, of some area $a$. The volume is $a$ times the height of $c_1$ above the plane of the base, and the height is a linear function of $c_1$: it is the component of $c_1$ along the unit normal to that plane. So volume is linear in $c_1$, provided we let it be _signed_, negative when $c_1$ is on the other side of the plane. The determinant is a signed volume.

#para[The formula for $2 times 2$.] Let us see how the three properties force the familiar formula. Write the columns of $mat(a, b; c, d)$ as $a e_1 + c e_2$ and $b e_1 + d e_2$. By linearity in the first column and then in the second,
$ det(a e_1 + c e_2, b e_1 + d e_2) & = a det(e_1, b e_1 + d e_2) + c det(e_2, b e_1 + d e_2) \
& = a b det(e_1, e_1) + a d det(e_1, e_2) + c b det(e_2, e_1) + c d det(e_2, e_2). $
The first and last terms vanish by (b), and $det(e_1, e_2) = det I = 1$. What is $det(e_2, e_1)$? Again by (b) and multilinearity,
$ 0 = det(e_1 + e_2, e_1 + e_2) = det(e_1, e_1) + det(e_1, e_2) + det(e_2, e_1) + det(e_2, e_2) = 1 + det(e_2, e_1), $
so $det(e_2, e_1) = -1$, and
$ det mat(a, b; c, d) = a d - b c. $

The same computation with any two adjacent columns $u, w$, expanding $det(dots, u + w, u + w, dots) = 0$, shows that _exchanging two adjacent columns changes the sign_. Now suppose two columns are equal but not adjacent. Moving one of them next to the other by adjacent exchanges changes only the sign, and the result has two equal adjacent columns, so its determinant is $0$; hence so is the original. This is why "adjacent" can be dropped from (b). Consequently exchanging _any_ two columns changes the sign, by the same expansion of $det(dots, u + w, dots, u + w, dots) = 0$.

#caution[
One might try to define "alternating" as "exchanging two columns changes the sign". From that, two equal columns give $det A = -det A$, that is, $2 det A = 0$, and to conclude $det A = 0$ we must divide by $2$. Over a number system in which $1 + 1 = 0$, such as the integers modulo $2$ of @sec:fields, this step fails. The version with equal columns is the right one in every field.
]
