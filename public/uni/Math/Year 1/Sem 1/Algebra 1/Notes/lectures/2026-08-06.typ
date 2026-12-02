// course: Algebra 1, lecture: 2, date: 2026-08-06
// Sources: Board work/2026-08-06.pdf and the Obsidian note "Algebra Lect 3.md"
// (filed under 11 August; the board shows it belongs here).
#import "../style.typ": *

== Row operations and echelon form <sec:rowops>
#lecture(2)[Thursday 6 August 2026]
#note[Analysis and algebra tutorials: 2 pm on Mondays and Fridays. This week the tutorial was moved to Saturday at 2 pm.]

Let us solve a system in the way we were taught at school, and watch what we do.

#example[Two equations, four unknowns][
Consider
$ 2 x + 4 y + 6 z + 8 w & = 1, & quad (1) \
3 x #h(2.6em) + 7 z + #h(0.6em) w & = 10. & quad (2) $
In matrix form this is $A v = b$ with
$ mat(2, 4, 6, 8; 3, 0, 7, 1) vec(x, y, z, w) = vec(1, 10). $
Dividing (1) by $2$ gives $x + 2 y + 3 z + 4 w = 1/2$. Subtracting $3$ times this from (2) removes $x$ from the second equation:
$ -6 y - 2 z - 11 w = 17/2. $
We could go on, dividing by $-6$ and then removing $y$ from the first equation. The new pair of equations has the same solutions as the old pair: every solution of (1) and (2) satisfies the new equations, since they are combinations of (1) and (2), and (2) can be recovered from the new pair by adding back $3$ times the first.
] <ex:school>

Notice what we did. At each step we replaced the system by another one, with the same solutions and easier to solve, until the solutions could be read off. The whole of this chapter is an examination of that procedure. Which steps are allowed, and why do they keep the solutions? What is the simple system we are aiming for, and do we always reach it?

=== Elementary operations

#definition[
Two systems of linear equations in the same variables are _equivalent_ if they have the same set of solutions.
]

Three operations on a system obviously produce an equivalent system. Since the names of the variables play no part in them, we may as well record the system by the table of its coefficients, the _augmented matrix_ $[A | b]$, in which rows correspond to equations and the columns, except the last, to variables. Each operation on equations is then an operation on the rows of $[A | b]$.

#figure(
  table(
    columns: 3,
    align: (left, left, left),
    [], [Operation on the equations], [Elementary row operation],
    [1], [replace equation $i$ by equation $i$ plus $a$ times equation $j$ ($j != i$)], [$R_i + a R_j$],
    [2], [multiply equation $i$ by $c != 0$], [$c R_i$],
    [3], [swap equations $i$ and $j$], [$R_i <-> R_j$],
  ),
  kind: table,
)

Why do these keep the solutions? Each of them is _reversible_: $R_i + a R_j$ is undone by $R_i - a R_j$, $c R_i$ by $c^(-1) R_i$, and a swap by the same swap. A solution of the old system satisfies every equation of the new one, because each new equation is a combination of old ones. And since the old system is obtained back from the new one by an operation of the same kind, a solution of the new system satisfies the old one too.

#caution[
The two conditions in the table are needed. With $c = 0$, operation 2 replaces an equation by $0 = 0$, and with $j = i$ and $a = -1$, operation 1 does the same. In both cases the information in the equation is lost and the operation cannot be reversed.
]

#remark[
Hoffman and Kunze call two systems equivalent when each equation of either system is a linear combination of the equations of the other. Two such systems have the same solutions, by the argument just given. The converse is also true for consistent systems, but it is harder, and we will not need it.
]

#computation[The example, on the augmented matrix][
Here is @ex:school carried to the end, one row operation at a time:
$ mat(2, 4, 6, 8, 1; 3, 0, 7, 1, 10; augment: #4)
& stretch(->)^(1/2 R_1) mat(1, 2, 3, 4, 1\/2; 3, 0, 7, 1, 10; augment: #4) \
& stretch(->)^(R_2 - 3 R_1) mat(1, 2, 3, 4, 1\/2; 0, -6, -2, -11, 17\/2; augment: #4) \
& stretch(->)^(-1/6 R_2) mat(1, 2, 3, 4, 1\/2; 0, 1, 1\/3, 11\/6, -17\/12; augment: #4) \
& stretch(->)^(R_1 - 2 R_2) mat(1, 0, 7\/3, 1\/3, 10\/3; 0, 1, 1\/3, 11\/6, -17\/12; augment: #4). $
The last matrix says $x = 10/3 - 7/3 z - 1/3 w$ and $y = -17/12 - 1/3 z - 11/6 w$, with $z$ and $w$ free.

_Check._ Take $z = w = 0$: then $(x, y) = (10\/3, -17\/12)$, and $2 dot 10/3 + 4 dot (-17/12) = 20/3 - 17/3 = 1$, $3 dot 10/3 = 10$.
] <comp:school>

=== Echelon form

What is the simple shape we are aiming for? In the last matrix of @comp:school each row starts with a $1$, further to the right than the $1$ of the row above, and that is what made the solutions easy to read off.

#definition[
The _pivot_ of a nonzero row is its leftmost nonzero entry. A matrix is in _row echelon form_ (REF) if the pivots move strictly to the right as we go down the rows, and all zero rows are at the bottom.
] <def:ref>

@sec:ref-solve states this more carefully. It is usual, though not part of the definition, to scale each pivot to $1$. In general an REF of an augmented matrix looks like a staircase,
$ mat(0, dots.c, 0, 1, *, dots.c, *, *, *, dots.c, *; 0, dots.c, 0, 0, 0, dots.c, 0, 1, *, dots.c, *; , , , , , , , , dots.down, ; 0, dots.c, 0, 0, 0, dots.c, 0, 0, 0, dots.c, 0), $
and the point of the shape is that it can be solved from the bottom up. The last nonzero row is one equation, which gives its pivot variable in terms of the variables to its right. Substituting this into the row above gives that row's pivot variable in terms of later variables, and so on to the top. A zero row says $0 = 0$, which every choice of the variables satisfies, unless its last entry is a nonzero $c$, in which case it says $0 = c$ and the system has no solution.

#theorem[
Every matrix can be brought to row echelon form by a sequence of elementary row operations.
] <thm:ref-exists>

The idea of the proof is the school method. Find the first column that is not zero, swap a row with a nonzero entry in that column to the top, and use operation 1 to kill every other entry of that column. The first row is now finished. Forget it, and do the same to the rows below it.

#proof[
By induction on the number of rows. A matrix with one row is in REF already. Suppose the theorem holds for matrices with $k$ rows, and let $M$ have $k + 1$ rows. If $M = 0$ there is nothing to do. Otherwise let column $j$ be the first column with a nonzero entry. Swap a row with a nonzero entry $c$ in column $j$ to the top and scale it by $1\/c$. If the entry of row $i$ in column $j$ is now $a_i$, apply $R_i - a_i R_1$ for each $i >= 2$. Now column $j$ is $(1, 0, dots, 0)^T$ and the columns before it are zero.

By induction, rows $2$ to $k + 1$ can be brought to REF by row operations among themselves. These operations do not change row $1$, and they keep columns $1, dots, j$ zero in rows $2$ to $k + 1$, since a swap moves zeros to zeros and a combination of zeros is zero. So every pivot of rows $2$ to $k + 1$ lies to the right of column $j$, and the whole matrix is in REF.
]

=== Row operations are multiplications

The last slogan of @sec:overview promised that row operations are left multiplications by invertible matrices. Let us see this in @comp:school. Each of the four steps is the left multiplication by a $2 times 2$ matrix, obtained by doing the same step to the identity matrix:

#figure(
  table(
    columns: 3,
    align: (center, left, center),
    [Step], [Operation], [Matrix $E_i$],
    [1], [$R_1 -> 1/2 R_1$], [$mat(1\/2, 0; 0, 1)$],
    [2], [$R_2 -> R_2 - 3 R_1$], [$mat(1, 0; -3, 1)$],
    [3], [$R_2 -> -1/6 R_2$], [$mat(1, 0; 0, -1\/6)$],
    [4], [$R_1 -> R_1 - 2 R_2$], [$mat(1, -2; 0, 1)$],
  ),
  kind: table,
)

Their product is
$ E = E_4 E_3 E_2 E_1 = mat(0, 1\/3; 1\/4, -1\/6), $
and indeed
$ E A = mat(0, 1\/3; 1\/4, -1\/6) mat(2, 4, 6, 8; 3, 0, 7, 1) = mat(1, 0, 7\/3, 1\/3; 0, 1, 1\/3, 11\/6), quad E b = vec(10\/3, -17\/12). $
Multiplying the augmented matrix by $E$ treats both parts alike, $E [A | b] = [E A | E b]$, and $A x = b$ holds exactly when $E A x = E b$ does, because $E$ is invertible. So the reduced system has the same solutions, and we have a second proof of what was argued above. The general statement, that each row operation is a multiplication by an invertible matrix, is @thm:elementary.

#question[
Suppose a system $A x = b$ has no solution. Must the REF of $[A | b]$ contain a row $(0 space 0 space dots.c space 0 | c)$ with $c != 0$?
]

It must. If there were no such row, the back substitution described above would produce a solution. This is made precise in @thm:consistent.
