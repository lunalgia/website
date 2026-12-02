// course: Algebra 1, lecture: 8, date: 2026-08-20
// Source: Board work/2026-08-20.pdf. Board 3 was inserted after the first two
// lines of board 2, as the photo names say. The table is Tutorial 2, problem 5.
#import "../style.typ": *

== Injective and surjective matrices <sec:table>
#lecture(8)[Thursday 20 August 2026]

We can now answer the question of @sec:subspaces-rn: when is $x |-> A x$ injective, and when is it surjective? The answer is a table, and the lecturer's instruction was that we must be able to justify every entry of it with ease.

#theorem[
Let $A$ be an $r times c$ matrix and $f : RR^c -> RR^r$, $f(x) = A x$. The following are equivalent:
+ $f$ is surjective;
+ $A x = b$ has a solution for every $b in RR^r$;
+ the columns of $A$ span $RR^r$;
+ the rows of $A$ are linearly independent;
+ the REF of $A$ has a pivot in every row.
The following are also equivalent:
+ $f$ is injective;
+ $A x = 0$ has only the trivial solution $x = 0$;
+ the columns of $A$ are linearly independent;
+ the rows of $A$ span $RR^c$;
+ the REF of $A$ has a pivot in every column.
] <thm:table>

Laid out as a table, with "is equivalent to" between any two entries of a row:

#figure(
  table(
    columns: 5,
    align: left + horizon,
    [$f$], [the system], [columns of $A$], [rows of $A$], [REF of $A$],
    [surjective], [$A x = b$ solvable for every $b$], [span $RR^r$], [independent], [pivot in every row],
    [injective], [$A x = 0$ only for $x = 0$], [independent], [span $RR^c$], [pivot in every column],
  ),
  kind: table,
)

Before the proof, a consequence that will matter more than the table. Each row and each column of an REF contains at most one pivot, so
$ \#"pivots" <= min(r, c). $
A pivot in every row needs $r <= c$, and a pivot in every column needs $c <= r$. So a surjective $f$ has $r <= c$, and an injective $f$ has $r >= c$. $quad (ast.op)$

#proof[
_Columns._ By the column picture of @sec:bases, $A x = x_1 a_1 + dots.c + x_c a_c$, where $a_1, dots, a_c$ are the columns. So "$A x = b$ is solvable for every $b$" says that every $b$ is a combination of the columns, which is (c); and "$A x = 0$ only for $x = 0$" says that the only combination of the columns giving $0$ is the trivial one, which is (c) of the second list. Both systems statements are the definitions of surjective and injective, by the remark at the end of @sec:subspaces-rn for injectivity.

_REF, first list._ If the REF of $A$ has a pivot in every row, then the REF of $[A | b]$ cannot have a pivot in its last column, since every row already has its pivot further left; so $A x = b$ is consistent by @thm:consistent. If the REF $E A$ of $A$ has a zero last row (here $E$ is the product of the matrices of the row operations, as in @sec:rowops), take $b = E^(-1) e_r$. Then the same row operations take $[A | b]$ to $[E A | e_r]$, whose last row is $(0, dots, 0 | 1)$, and $A x = b$ has no solution.

_REF, second list._ $A x = 0$ is always consistent, and by @thm:free-vars its solutions correspond to the values of the free variables. So $x = 0$ is the only solution exactly when there are no free variables, that is, when every column has a pivot.

_Rows._ These need dimension and are proved in @sec:row-col-rank, after @thm:row-col-rank: the rows of $A$ span the row space, whose dimension is the number of pivots. Then the $r$ rows are independent exactly when they form a basis of the row space, exactly when there are $r$ pivots; and they span $RR^c$ exactly when the row space has dimension $c$, exactly when there are $c$ pivots.
]

#corollary[
A basis of $RR^n$ has exactly $n$ elements.
] <cor:basis-rn>

#proof[
Let $v_1, dots, v_k$ be a basis and $A$ the $n times k$ matrix with these columns. The columns are independent, so $n >= k$ by $(ast.op)$; they span $RR^n$, so $k >= n$.
]

More precisely, the proof shows that $k$ independent vectors in $RR^n$ have $k <= n$, and that $k$ vectors spanning $RR^n$ have $k >= n$.

=== Looking for a basis

Recall the facts of @sec:bases about a subset $S$ of a vector space $V$ (@lem:dependent and @prop:min-max-basis):
+ $S$ is dependent exactly when some $v in S$ lies in the span of $S without {v}$;
+ if $S$ is independent and $w in.not "span"(S)$, then $S union {w}$ is independent;
+ a maximal independent set is a basis;
+ a minimal spanning set is a basis.

They suggest two strategies for finding a basis of any $V$:
- (A) start from an independent set (the empty set will do) and keep adding vectors outside its span, which keeps it independent by (b);
- (B) start from a spanning set and keep deleting vectors that are in the span of the others, which keeps the span by (a).

Each strategy stops only at a basis, by (c) and (d). But does it stop? If $V$ is finite dimensional, (B) does: start from a finite spanning set, and each deletion makes it smaller. So every finite dimensional vector space has a basis.

#question[
For a finite dimensional $V$, does strategy (A) always stop? And why do any two bases of $V$ have the same number of elements?
]

Both follow from a single inequality, proved in @sec:dimension: _if $V$ is spanned by $m$ vectors, then every independent subset of $V$ has at most $m$ elements_ (@thm:indep-span). Given this, (A) must stop after at most $m$ additions, at a maximal independent set, which is a basis by (c). And if $B$ and $B'$ are two bases, then $B'$ is independent and $B$ spans, so $|B'| <= |B|$, and symmetrically $|B| <= |B'|$. For $V = RR^n$ the inequality is the remark after @cor:basis-rn.

=== The three subspaces of a matrix

For an $r times c$ matrix $A$ there are three subspaces we want bases of:
+ the column space $"Col"(A) = "im"(x |-> A x) subset RR^r$;
+ the null space $"Nul"(A) = {x : A x = 0} subset RR^c$;
+ the _row space_ $"Row"(A)$, the span of the rows of $A$, a subspace of $RR^c$ (rows are written as columns when needed).

For $"Nul"(A)$ we already know a basis: the vectors of the free variables, read off from the RREF as in @comp:homogeneous. They span by construction, and they are independent because each has a $1$ in its own free slot and $0$ in the other free slots. For the other two we need to know what row operations do to them.

#proposition[
Row operations do not change the row space, and the nonzero rows of an REF of $A$ form a basis of $"Row"(A)$.
] <prop:row-basis>

#proof[
Each row operation replaces the rows by combinations of the rows, so the row space can only shrink; since the operation can be reversed by another row operation, it cannot shrink either. So $"Row"(A) = "Row"("REF"(A))$, and the nonzero rows of the REF span it.

They are independent. Let $rho_1, dots, rho_p$ be the nonzero rows of the REF and suppose $sum c_i rho_i = 0$. In the column of the first pivot only $rho_1$ is nonzero, so $c_1 = 0$. In the column of the second pivot only $rho_1$ and $rho_2$ can be nonzero, and $c_1 = 0$ already, so $c_2 = 0$. Continuing, all $c_i = 0$.
]

#question[
Row operations _do_ change the column space: $mat(1; 1)$ becomes $mat(1; 0)$. How, then, do we find a basis of $"Col"(A)$ by row reduction?
]

Row operations change the columns, but not the linear relations among them. A relation $sum x_i a_i = 0$ among the columns of $A$ is a solution of $A x = 0$, and $A x = 0$ exactly when $E A x = 0$ for invertible $E$. In the RREF the pivot columns are independent and every other column is a combination of them; the same relations hold among the columns of $A$. So _the pivot columns of the original matrix $A$_ form a basis of $"Col"(A)$. This is proved carefully in @sec:row-col-rank.

#caution[
Take the columns of $A$, not of its RREF. The pivot columns of the RREF are standard basis vectors $e_1, dots, e_p$, which in general do not lie in $"Col"(A)$ at all.
]

=== The fibres of a linear map

#proposition[
Let $f : V -> W$ be linear and $w = f(v)$ a point of its image. Then
$ f^(-1)(w) = v + ker f = {v + k : k in ker f}, $
and $k |-> v + k$ is a bijection from $ker f$ to $f^(-1)(w)$.
] <prop:fibres>

#proof[
If $f(u) = w$, then $f(u - v) = w - w = 0$, so $u = v + (u - v) in v + ker f$. Conversely $f(v + k) = w + 0 = w$. The inverse of $k |-> v + k$ is $u |-> u - v$.
]

This is the "uniformity of fibres" promised in @sec:overview, and the "general solution as a translate" of @comp:general: with $f(x) = A x$ and $w = b$, the solutions of $A x = b$ are one solution plus the solutions of $A x = 0$. Every nonempty fibre is a copy of the kernel, moved.
