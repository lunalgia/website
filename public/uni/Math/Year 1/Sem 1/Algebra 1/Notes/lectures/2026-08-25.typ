// course: Algebra 1, lecture: 9, date: 2026-08-25
// Source: Board work/2026-08-25.pdf. The lecture began by restating the table
// of Lecture 8; it is not repeated here.
#import "../style.typ": *

== Row rank and column rank <sec:row-col-rank>
#lecture(9)[Tuesday 25 August 2026]

The lecture began by restating @thm:table and its consequence $(ast.op)$: an injective $x |-> A x$ needs $r >= c$ and a surjective one needs $r <= c$, so a basis of $RR^n$ has $n$ elements (@cor:basis-rn). Today we keep two promises: that row operations are left multiplications by invertible matrices, and that they do not change the relations among the columns.

=== Elementary matrices

#theorem[
Let $A$ be an $r times c$ matrix. Doing an elementary row operation to $A$ gives the matrix $E A$, where $E$ is the $r times r$ matrix obtained by doing the same operation to the identity $I_r$. Each such $E$ is invertible, and its inverse is the matrix of the reverse operation.
] <thm:elementary>

The matrices $E$ are called _elementary matrices_. The proof is a computation with the matrix units of @sec:overview, using one observation: $E_(i j) A$ is the matrix whose row $i$ is row $j$ of $A$ and whose other rows are zero. Indeed, by the product formula for units,
$ E_(i j) A = sum_(k, l) A_(k l) E_(i j) E_(k l) = sum_l A_(j l) E_(i l). $

#proof[
By the observation, $(I + a E_(i j)) A = A + a E_(i j) A$ is $A$ with $a$ times row $j$ added to row $i$; this is $R_i + a R_j$. Similarly $(I + (c - 1) E_(i i)) A$ is $A$ with row $i$ multiplied by $c$, and
$ (I - E_(i i) - E_(j j) + E_(i j) + E_(j i)) A $
is $A$ with rows $i$ and $j$ exchanged: the first three terms remove rows $i$ and $j$, and the last two put row $j$ in place $i$ and row $i$ in place $j$. In each case the matrix in brackets is what the operation does to $I$.

The inverses are the matrices of the reverse operations: $(I + a E_(i j))^(-1) = I - a E_(i j)$ for $i != j$ (expand the product and use $E_(i j)^2 = 0$), $(I + (c - 1) E_(i i))^(-1) = I + (c^(-1) - 1) E_(i i)$, and a swap matrix is its own inverse.
]

#proposition[
If $B = E_N dots.c E_2 E_1 A$ is obtained from $A$ by row operations, then
$ A x = 0 <==> B x = 0. $
So the columns of $A$ and the columns of $B$ satisfy exactly the same linear relations. The same holds for any subset of the columns.
] <prop:same-relations>

#proof[
If $A x = 0$ then $B x = E_N dots.c E_1 A x = 0$. Conversely, if $B x = 0$ then $A x = E_1^(-1) dots.c E_N^(-1) B x = 0$. A relation $sum x_j a_j = 0$ among the columns is a solution $x$ of $A x = 0$, by the column picture. A relation among some of the columns is a solution with zeros in the slots of the other columns.
]

=== Bases of the three subspaces

#proposition[
Let $R$ be a matrix in REF. Its pivot columns form a basis of $"Col"(R)$, and its nonzero rows form a basis of $"Row"(R)$.
] <prop:ref-bases>

#proof[
The rows were done in @prop:row-basis. Let $R$ have $p$ pivots. The $k$-th pivot column has its pivot in row $k$ and zeros below it. The pivot columns are independent: in a relation among them, look at row $p$, where only the last pivot column is nonzero, so its coefficient is $0$; then look at row $p - 1$, and so on upwards. They span $"Col"(R)$: every column of $R$ is zero below row $p$, and the pivot columns, cut down to their first $p$ entries, form a $p times p$ upper triangular matrix with nonzero diagonal, whose REF has a pivot in every row; by @thm:table they span $RR^p$.
]

Combining this with @prop:same-relations: the pivot columns of the REF are a basis of its column space, so the same columns of $A$ satisfy the same relations, and they are a basis of $"Col"(A)$. The three answers, side by side:

#figure(
  table(
    columns: 3,
    align: left + horizon,
    [space], [a basis], [name],
    [$"Row"(A)$], [the nonzero rows of an REF of $A$], [$B_R$],
    [$"Nul"(A)$], [the vectors of the free variables, from the RREF], [$B_N$],
    [$"Col"(A)$], [the columns of $A$ in the positions of the pivot columns], [$B_C$],
  ),
  kind: table,
)

#theorem[
For every matrix $A$ with $c$ columns,
$ |B_R| = |B_C| = \#"pivots in an REF of" A quad & ("row rank" = "column rank"), \
|B_C| + |B_N| = c quad & ("the rank-nullity theorem"). $
] <thm:row-col-rank>

#proof[
$B_R$ has one vector for each nonzero row of the REF, that is, one for each pivot, and $B_C$ has one for each pivot column, again one for each pivot. $B_N$ has one vector for each free variable, that is, for each column without a pivot. Every column has a pivot or does not.
]

#remark[
These are equalities between the sizes of particular bases. To read them as $dim "Row"(A) = dim "Col"(A)$ and $dim "Col"(A) + dim "Nul"(A) = c$, we need to know that all bases of a space have the same size, which is the subject of @sec:dimension. Once it is known, the common value is the _rank_ of $A$, and $dim "Nul"(A)$ is its _nullity_. In the language of fibres (@prop:fibres): each nonempty fibre of $x |-> A x$ is a translate of the kernel, so the theorem says that the dimension of the domain is the dimension of the image plus the dimension of each fibre.
]

This also completes the proof of the "Rows" entries of @thm:table. The rows of $A$ span $"Row"(A)$, which has dimension equal to the number $p$ of pivots. The $r$ rows are independent exactly when they form a basis of $"Row"(A)$, which (bases having $p$ elements) happens exactly when $r = p$, a pivot in every row. They span $RR^c$ exactly when $"Row"(A) = RR^c$, which happens exactly when $p = c$, a pivot in every column.

#computation[Three bases from one row reduction][
Let
$ A = mat(1, 2, 0, 3; 2, 4, 1, 7; 1, 2, 1, 4), quad "RREF"(A) = mat(1, 2, 0, 3; 0, 0, 1, 1; 0, 0, 0, 0). $
(Subtract $2 R_1$ and $R_1$ from the second and third rows; the second and third rows become equal, and subtracting one from the other gives the zero row.) The pivots are in columns $1$ and $3$.
- $B_R$: $(1, 2, 0, 3)$ and $(0, 0, 1, 1)$.
- $B_C$: columns $1$ and $3$ of $A$, that is $(1, 2, 1)^T$ and $(0, 1, 1)^T$.
- $B_N$: the free variables are $x_2, x_4$, giving $(-2, 1, 0, 0)^T$ and $(-3, 0, -1, 1)^T$.
So the rank is $2$, the nullity is $2$, and $2 + 2 = 4$ columns.

_Check._ $A (-3, 0, -1, 1)^T = (-3 + 3, -6 - 1 + 7, -3 - 1 + 4)^T = 0$, and column $4$ of $A$ is $3$ times column $1$ plus column $3$, as the RREF predicts.
]

=== Towards the invariance of dimension

Why should two bases of the same space have the same size? Let us try small cases by hand.

Suppose ${v}$ and ${w_1, w_2}$ are both bases of $V$. Then $w_1 = c_1 v$ and $w_2 = c_2 v$ for some scalars, and
$ c_2 w_1 - c_1 w_2 = c_2 c_1 v - c_1 c_2 v = 0. $
This is a nontrivial relation between $w_1$ and $w_2$, unless $c_1 = c_2 = 0$; but then $w_1 = 0$, which is not allowed in an independent set either. So this cannot happen.

Now suppose ${v_1, v_2}$ and ${w_1, w_2, w_3}$ are both bases. Then
$ w_1 & = a_1 v_1 + a_2 v_2, \
w_2 & = b_1 v_1 + b_2 v_2, \
w_3 & = c_1 v_1 + c_2 v_2. $
The board wrote this as one "matrix equation",
$ [v_1, v_2] mat(a_1, b_1, c_1; a_2, b_2, c_2) = [w_1, w_2, w_3]. $

What does it mean? The left factor $[v_1, v_2]$ is a row of _vectors_, not of numbers. The product is defined by the usual rule, row times column: the $j$-th entry of the right side is $v_1$ times the $(1, j)$ entry plus $v_2$ times the $(2, j)$ entry. So the equation says exactly the three equations above. This notation obeys the associativity of matrix multiplication,
$ ([v_1, v_2] M) x = [v_1, v_2] (M x) $
for a column of numbers $x$, as one checks by writing out both sides. How it settles the question is the first thing in @sec:dimension.
