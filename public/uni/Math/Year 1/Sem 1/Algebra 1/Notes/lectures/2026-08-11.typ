// course: Algebra 1, lecture: 3, date: 2026-08-11
// Sources: Board work/2026-08-11.pdf and the Obsidian note "Algebra Lect 4.md"
// (filed under 12 August; the board shows it belongs here). The board had 2/6
// and 17/72 in the middle matrix of the example, and -17/6 in the constant
// vector; the values below are the corrected ones.
#import "../style.typ": *

== When a system has solutions <sec:ref-solve>
#lecture(3)[Tuesday 11 August 2026]

Last time we found that a system of linear equations and its augmented matrix carry the same information, and that the "easy" operations on equations are the row operations on the matrix. The board put it as a dictionary:

#align(center, table(
  columns: 3,
  align: (right, center, left),
  stroke: none,
  [system of equations $A x = b$], [$<-->$], [augmented matrix $[A | b]$],
  [equations], [$<-->$], [rows],
  [variables], [$<-->$], [columns of $A$],
  [reversible operations on equations], [$<-->$], [row operations $R_i + a R_j$, $c R_i$, $R_i <-> R_j$],
  [an equivalent system], [$<-->$], [a matrix in REF],
))

We proved in @thm:ref-exists that every matrix can be brought to REF. Today we use the REF to answer the first two questions of Level 0A: does $A x = b$ have a solution, and if so, how many?

First a more careful definition. The informal "pivots move to the right" of @def:ref says nothing about zero rows, and we want them at the bottom.

#definition[
An $r times c$ matrix is in _row echelon form_ if for every $2 <= i <= r$ the following holds: _if_ row $i$ has a nonzero entry, _then_ so does row $i - 1$, and the leftmost nonzero entry of row $i - 1$ is in an earlier column than the leftmost nonzero entry of row $i$. A _pivot column_ is a column that contains a pivot.
] <def:ref-precise>

So a zero row can only be followed by zero rows. Each row contains at most one pivot, by definition, and each column contains at most one, since the pivots of different rows are in different columns. Both remarks will be used constantly.

#example[
For the system of @ex:school,
$ mat(2, 4, 6, 8, 1; 3, 0, 7, 1, 10; augment: #4) --> underbrace(mat(1, 2, 3, 4, 1\/2; 0, 1, 1\/3, 11\/6, -17\/12; augment: #4), "REF"). $
The pivot columns are the first two; the last column, which holds $b$, has no pivot.
]

=== Consistency

A system is _consistent_ if it has at least one solution.

#theorem[
The system $A x = b$ is inconsistent if and only if the REF of $[A | b]$ has a pivot in the last column.
] <thm:consistent>

#proof[
A pivot in the last column is a row $(0, dots, 0 | c)$ with $c != 0$, which is the equation $0 = c$. No $x$ satisfies it, so the system is inconsistent.

Conversely, suppose the last column has no pivot; we find a solution. Let the REF have $r$ rows, of which the first $p$ are nonzero, and let $x_1, dots, x_c$ be the variables. The zero rows say $0 = 0$ and can be ignored. The last nonzero row has its pivot in some column $i <= c$, so it reads
$ a x_i + (text("terms in") x_(i + 1), dots, x_c) = d, quad a != 0. $
Give the variables $x_(i + 1), dots, x_c$ any values; then this row determines $x_i$. The row above has its pivot in some column $j < i$. Give the variables strictly between $x_j$ and $x_i$ any values; since all of $x_(j + 1), dots, x_c$ are now known, this row determines $x_j$. Going up row by row, we reach the first row and obtain $(x_1, dots, x_c)$ satisfying every equation. (If $p = 0$ every $x$ is a solution.)
]

The proof did more than find one solution. The variables we were free to choose are exactly those whose columns have no pivot, and once they are chosen every other variable is determined, uniquely.

#definition[
In an REF of $[A | b]$, the variables corresponding to non-pivot columns of $A$ are the _free variables_, and the others are the _pivot variables_.
]

#theorem[
Suppose the REF of $[A | b]$ has no pivot in its last column. Then each assignment of values to the free variables extends to exactly one solution of $A x = b$, and every solution arises in this way. So the solutions are in bijection with $RR^k$, where $k$ is the number of free variables.
] <thm:free-vars>

#proof[
Existence of the extension is the proof of @thm:consistent. Uniqueness: when the free variables are fixed, the last nonzero row determines its pivot variable, then the row above determines its pivot variable, and so on; at no point was there a choice. Every solution arises, since it is the extension of its own values of the free variables.
]

#corollary[
A consistent system $A x = b$ has a unique solution if and only if it has no free variables, that is, if and only if every column of the REF of $[A | b]$ except the last contains a pivot.
] <cor:unique-solution>

=== The general solution

Back substitution is tedious. It is avoided by going one step further than REF, killing the entries _above_ each pivot as well as those below, and scaling each pivot to $1$. The result is the _reduced row echelon form_ (RREF), defined properly in @sec:rref. In the RREF each pivot variable is given directly in terms of the free variables.

#computation[The general solution of the example][
The RREF found in @comp:school is
$ mat(1, 0, 7\/3, 1\/3, 10\/3; 0, 1, 1\/3, 11\/6, -17\/12; augment: #4), $
so with the free variables $x_3, x_4$,
$ x_1 & = 10/3 - 7/3 x_3 - 1/3 x_4, \
x_2 & = -17/12 - 1/3 x_3 - 11/6 x_4. $
Adding the trivial equations $x_3 = x_3$ and $x_4 = x_4$, we can write the whole solution as one vector equation:
$ vec(x_1, x_2, x_3, x_4) = vec(10\/3, -17\/12, 0, 0) + x_3 vec(-7\/3, -1\/3, 1, 0) + x_4 vec(-1\/3, -11\/6, 0, 1). $

_Check._ The two vectors multiplying $x_3$ and $x_4$ must solve the homogeneous system $A x = 0$. For the first, $2(-7/3) + 4(-1/3) + 6 = 0$ and $3(-7/3) + 7 = 0$.
] <comp:general>

Look at the shape of this answer. The vectors multiplying $x_3$ and $x_4$ span a plane through the origin in $RR^4$, the set of solutions of $A x = 0$; the constant vector is one particular solution of $A x = b$; and the set of all solutions is the plane moved by that vector. This is the "general solution as a translate" from @sec:overview, seen in an example. In general the solutions of $A x = b$ form a _flat_: a translate of a subspace, which passes through the origin exactly when $b = 0$.

#caution[
A plane in $RR^4$ is not a hyperplane. Hyperplanes in $RR^4$ are $3$-dimensional, the solution sets of one nontrivial equation. "Translate of a subspace" is the accurate general term, and such a set is also called an _affine subspace_.
]
