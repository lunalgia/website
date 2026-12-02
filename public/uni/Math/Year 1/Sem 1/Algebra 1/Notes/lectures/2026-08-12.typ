// course: Algebra 1, lecture: 4, date: 2026-08-12
// Source: Board work/2026-08-12.pdf (no Obsidian note for this lecture).
#import "../style.typ": *

== Reduced row echelon form <sec:rref>
#lecture(4)[Wednesday 12 August 2026]
#note[Quiz 1: Monday 24 August, 2 pm.]

Row reduction has two passes. The forward (downward) pass takes any matrix to an REF, as in @thm:ref-exists. The backward (upward) pass then clears the entries above the pivots:
$ "any matrix" stretch(-->, size: #250%)^("row operations")_("forward pass") "REF" stretch(-->, size: #250%)^("row operations")_("backward pass") "RREF". $

#definition[
A matrix is in _reduced row echelon form_ (RREF) if it is in REF, every pivot is $1$, and every entry above a pivot is $0$.
] <def:rref>

#theorem[
Every matrix can be brought to RREF by row operations.
] <thm:rref-exists>

The backward pass works from the right. Clearing the column of the last pivot uses only the last nonzero row, and that row is zero to the left of its pivot, so the columns to the left are not disturbed.

#proof[
Bring the matrix to REF and scale each pivot to $1$. Let the rightmost pivot be in column $k$ and row $i$. For each row $j < i$ with entry $a$ in column $k$, apply $R_j - a R_i$. This makes column $k$ zero except for the pivot. It changes no column before $k$, because row $i$ is zero there, so the matrix is still in REF with the same pivots. Now do the same with the next pivot to the left, and so on. When a pivot in column $k'$ is cleared, its row is zero in all pivot columns to its right (they have already been cleared), so the columns already cleared are not disturbed either.
]

#example[Clearing from the right][
With pivots in columns $1, 3, 4$ (the last column holds the right-hand side and is not a pivot column),
$ mat(1, a, b, p, x; 0, 0, 1, q, y; 0, 0, 0, 1, z; augment: #4)
& stretch(-->)^(R_1 - p R_3)_(R_2 - q R_3)
mat(1, a, b, 0, x - p z; 0, 0, 1, 0, y - q z; 0, 0, 0, 1, z; augment: #4) \
& stretch(-->)^(R_1 - b R_2)
mat(1, a, 0, 0, (x - p z) - b (y - q z); 0, 0, 1, 0, y - q z; 0, 0, 0, 1, z; augment: #4). $
The entries $p, q$ and then $b$ were killed. Now $x_2$ is free, and $x_1 = (x - p z) - b(y - q z) - a x_2$, $x_3 = y - q z$, $x_4 = z$.
]

#question[
Would the backward pass also work from left to right?
]

It would. Clearing above the pivot in column $k$ uses a row that is zero in every column before $k$, so the columns already cleared stay cleared, and only columns to the right of $k$ change; those are dealt with later. Working from the right is the natural choice by hand because fewer entries change, which is the same reason back substitution starts from the bottom.

=== Uniqueness of the RREF

An REF of a matrix is far from unique: we may scale a row, or add a lower row to a higher one, and stay in REF. The RREF has no such freedom.

#theorem[
Each matrix has exactly one RREF: two sequences of row operations that bring $M$ to RREF end at the same matrix.
] <thm:rref-unique>

Here is the reason, which uses a fact proved in @sec:row-col-rank (@prop:same-relations): row operations do not change the linear relations among the columns. That is, if $M$ is row reduced to $R$, then $sum_j x_j m_j = 0$ for the columns $m_j$ of $M$ exactly when $sum_j x_j r_j = 0$ for the columns $r_j$ of $R$. Now read the RREF $R$ column by column. Column $k$ is a pivot column exactly when it is not a combination of the columns before it, and a non-pivot column has as its entries the coefficients that express it through the earlier pivot columns. Both statements are about the relations among the columns, so they are the same for every RREF of $M$, and two RREFs of $M$ agree column by column.

=== Using the RREF to solve a system

We can now summarise Level 0A as far as solving goes. Given $A x = b$, row reduce $[A | b]$.

- The system is consistent exactly when the REF has no pivot in the last column (@thm:consistent).
- If it is consistent, the solutions are in bijection with the assignments of values to the free variables (@thm:free-vars).
- The RREF writes each pivot variable in terms of the free variables, and so writes down all solutions at once, as in @comp:general.

=== Subspaces, provisionally

In @comp:general the solutions of $A x = 0$ were all combinations of two fixed vectors, and such a set has a special property: sums and multiples of its elements stay in it. Sets with this property will be the main objects of the course.

#definition[Provisional][
A _subspace_ of $RR^n$ is a nonempty subset $U subset RR^n$ that is closed under addition and under multiplication by scalars.
]

@sec:subspaces-rn repeats this with $RR^n$ properly defined, and @sec:vector-spaces gives the general version.

#example[
The set ${0}$ and $RR^n$ itself are subspaces of $RR^n$. For any $r times c$ matrix $A$, the set of solutions of $A x = 0$ is a subspace of $RR^c$: if $A x = 0$ and $A y = 0$ then $A(x + y) = 0$ and $A(a x) = 0$.
]

What are all the subspaces of the plane and of space? Looking at pictures, we expect:

- in $RR^2$: ${0}$, the lines through $0$, and $RR^2$;
- in $RR^3$: ${0}$, the lines ${a v : a in RR}$ for a fixed $v != 0$, the planes ${a v + b w : a, b in RR}$ for fixed $v, w$ that are not proportional, and $RR^3$.

We cannot yet prove that these lists are complete. The proof needs dimension: a subspace of $RR^3$ will turn out to have dimension $0, 1, 2$ or $3$, and a subspace of dimension $d$ is spanned by $d$ independent vectors, which gives exactly the four kinds above. This is done in @sec:dimension.

#exc[
  #exercise[Bring $mat(1, 2, 1, 0; 2, 4, 0, 2; 3, 6, 1, 2)$ to RREF, and give the general solution of $A x = 0$ for this $A$.][The RREF is $mat(1, 2, 0, 1; 0, 0, 1, -1; 0, 0, 0, 0)$. The free variables are $x_2, x_4$, and $x = x_2 (-2, 1, 0, 0)^T + x_4 (-1, 0, 1, 1)^T$.]
  #exercise[Give two different REFs of $mat(1, 1; 1, 2)$, and its RREF.][$mat(1, 1; 0, 1)$ and $mat(2, 2; 0, 1)$ are REFs (the second is the first with row 1 doubled); the RREF is $I_2$.]
  #exercise[Prove @thm:rref-unique for matrices with one row, and then for matrices with two rows, without using @prop:same-relations.][One row: an RREF of a nonzero row $m$ is $m$ divided by its leftmost nonzero entry, and row operations on one row only scale it. Two rows: the row space $"span"(m_1, m_2)$ does not change under row operations. If it is $0$ both RREFs are zero. If it is a line, both RREFs have one nonzero row, which is the unique vector on the line with leading entry $1$. If it is a plane, both RREFs have two pivots; the first row of an RREF is the vector of the plane with a $1$ in the first pivot column and a $0$ in the second, and the second row has $0$ and $1$ there, and these conditions determine the two vectors of the plane.]
]
