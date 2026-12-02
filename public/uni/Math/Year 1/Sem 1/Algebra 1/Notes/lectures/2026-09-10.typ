// course: Algebra 1, lecture: 16, date: 2026-09-10
// Source: Board work/2026-09-10.pdf. This lecture redid the existence and
// uniqueness proof sketched at the end of Lecture 15, carefully.
#import "../style.typ": *

== The determinant exists <sec:det-exist>
#lecture(16)[Thursday 10 September 2026]

We regard an $n times n$ matrix $A$ as the list $(c_1, dots, c_n)$ of its columns. In @sec:fibonacci-det we saw that a function $D$ that is multilinear and alternating in the columns, with $D(I) = u$, must be
$ D(A) = u sum_(sigma in S_n) "sgn"(sigma) thin a_(sigma(1) 1) dots.c a_(sigma(n) n), $
where $S_n$ is the set of permutations of ${1, dots, n}$ and $"sgn"(sigma) = plus.minus 1$ is the sign obtained by sorting the list $sigma(1), dots, sigma(n)$ by exchanges. For $n = 2$ this is the computation of @sec:change-basis: $D mat(a, b; c, d) = (a d - c b) u$.

To prove existence we would like to use the formula as a definition. For that we need a description of the sign that does not depend on a choice of exchanges.

=== Inversions

#definition[
An _inversion_ of a permutation $sigma in S_n$ is a pair $i < j$ with $sigma(i) > sigma(j)$. Let $l(sigma)$ be the number of inversions, and $"sgn"(sigma) = (-1)^(l(sigma))$.
] <def:sign>

#example[
For $sigma = (3, 1, 2)$, meaning $sigma(1) = 3$, $sigma(2) = 1$, $sigma(3) = 2$, the inversions are the pairs of positions $(1, 2)$ and $(1, 3)$, so $l(sigma) = 2$ and $"sgn"(sigma) = 1$. The identity has no inversions.
]

#lemma[
Exchanging two adjacent entries of the list $sigma(1), dots, sigma(n)$ changes $l(sigma)$ by exactly $1$. Consequently $l(sigma)$ is the least number of adjacent exchanges that sort the list, and every way of sorting it by exchanges uses a number of exchanges with the same parity as $l(sigma)$.
] <lem:inversions>

#proof[
Exchanging the entries in positions $i$ and $i + 1$ changes the order of that pair and of no other pair, so it adds or removes exactly one inversion. Hence at least $l(sigma)$ adjacent exchanges are needed to reach the identity, which has none. And $l(sigma)$ suffice: as long as the list is not sorted, some adjacent pair is out of order, and exchanging it lowers $l$ by one (this is bubble sort). Finally, an arbitrary exchange is an odd number of adjacent ones (@sec:fibonacci-det), so it changes the parity of $l$; a sequence of exchanges that sorts the list must bring $l$ to $0$, so its length has the parity of $l(sigma)$.
]

So the sign $plus.minus 1$ in the uniqueness proof is $(-1)^(l(sigma))$, whatever exchanges were used.

=== Existence

#definition[
For an $n times n$ matrix $A = (a_(i j))$,
$ det(A) = sum_(sigma in S_n) "sgn"(sigma) thin a_(sigma(1) 1) a_(sigma(2) 2) dots.c a_(sigma(n) n). $
] <def:det>

#theorem[
$det$ is multilinear and alternating in the columns, and $det(I) = 1$. Hence for every $u$, the function $D = u det$ is the unique one of @thm:det-unique.
] <thm:det-exists>

#proof[
_Multilinear._ Each product $a_(sigma(1) 1) dots.c a_(sigma(n) n)$ contains exactly one entry from each column, so it is linear in each column when the others are fixed, and a sum of such functions is again such a function.

_$det(I) = 1$._ For $A = I$, a product $a_(sigma(1) 1) dots.c a_(sigma(n) n)$ is nonzero only if $sigma(j) = j$ for all $j$, and the identity has $l = 0$.

_Alternating._ Suppose columns $i$ and $i + 1$ of $A$ are equal. Let $s_i$ be the permutation that exchanges $i$ and $i + 1$, and pair each $sigma$ with $sigma' = sigma compose s_i$, which is $sigma$ with the entries in positions $i$ and $i + 1$ exchanged. Then $sigma'' = sigma$ and $sigma' != sigma$, so this pairing splits $S_n$ into pairs. By @lem:inversions, $l(sigma)$ and $l(sigma')$ differ by $1$, so the two signs are opposite. The two products are equal: they differ only in the factors from columns $i$ and $i + 1$, which are $a_(sigma(i) i) a_(sigma(i + 1), i + 1)$ and $a_(sigma(i + 1) i) a_(sigma(i), i + 1)$, and these agree because the two columns are equal. So the terms of each pair cancel, and $det(A) = 0$.
]

=== Properties

#proposition[
$det(A^T) = det(A)$. Consequently @thm:det-characterised holds with "column" replaced by "row".
] <prop:det-transpose>

#proof[
The $(i, j)$ entry of $A^T$ is $a_(j i)$, so
$ det(A^T) = sum_(sigma in S_n) (-1)^(l(sigma)) a_(1 sigma(1)) dots.c a_(n sigma(n)). $
Reorder each product by columns: the entries $a_(1 sigma(1)), dots, a_(n sigma(n))$ are the entries $a_(tau(1) 1), dots, a_(tau(n) n)$ with $tau = sigma^(-1)$. As $sigma$ runs over $S_n$, so does $tau$, and $l(sigma) = l(sigma^(-1))$. Indeed, writing $k = sigma(i)$ and $m = sigma(j)$, the pair $i < j$ with $sigma(i) > sigma(j)$ corresponds to the pair $m < k$ with $sigma^(-1)(m) > sigma^(-1)(k)$, so the inversions of $sigma$ and of $sigma^(-1)$ are in bijection. Hence $det(A^T) = sum_tau (-1)^(l(tau)) a_(tau(1) 1) dots.c a_(tau(n) n) = det(A)$.
]

Since rows now behave like columns, we can follow the effect of row operations.

#proposition[
#align(center, table(
  columns: 4,
  align: center,
  [row operation], [$c R_i$], [$R_i <-> R_j$], [$R_i + a R_j$],
  [effect on $det$], [multiplied by $c$], [multiplied by $-1$], [unchanged],
))
] <prop:det-rowops>

#proof[
The first is multilinearity in row $i$, and the second is @lem:alternating(c). For the third, by linearity in row $i$, $det(dots, R_i + a R_j, dots, R_j, dots) = det(A) + a det(dots, R_j, dots, R_j, dots) = det(A) + 0$.
]

The determinant of an upper triangular matrix is the product of its diagonal entries: in the defining sum, a product $a_(sigma(1) 1) dots.c a_(sigma(n) n)$ can be nonzero only if $sigma(j) <= j$ for every $j$, and the only permutation with this property is the identity. So to compute a determinant, row reduce to an upper triangular matrix and keep track of the operations.

#computation[A determinant by row reduction][
$ det mat(1, 2, 3; 4, 5, 6; 7, 8, 10)
& stretch(=)^(R_2 - 4 R_1)_(R_3 - 7 R_1) det mat(1, 2, 3; 0, -3, -6; 0, -6, -11) \
& stretch(=)^(R_3 - 2 R_2) det mat(1, 2, 3; 0, -3, -6; 0, 0, 1) = 1 dot (-3) dot 1 = -3. $
Only operations of the third kind were used, so nothing had to be corrected.

_Check_, by expanding along the first row: $1(50 - 48) - 2(40 - 42) + 3(32 - 35) = 2 + 4 - 9 = -3$.
]

#theorem[
A square matrix $A$ is invertible if and only if $det(A) != 0$.
] <thm:det-invertible>

#proof[
Row operations multiply the determinant by nonzero numbers, so $det(A) != 0$ exactly when $det("RREF"(A)) != 0$. For a square matrix there are two cases. If $A$ is invertible, $"RREF"(A) = I$ (@prop:inverse-algorithm), whose determinant is $1$. If not, $"RREF"(A)$ has fewer than $n$ pivots and so a zero row, and its determinant is $0$ by multilinearity in that row.
]

#slogan[A square matrix is invertible $<==>$ $det(A) != 0$.]

This is very useful in theory, as we will see with eigenvalues. Two more properties complete the list of @sec:fibonacci-det.

#para[Expansion along a row or column.] Group the terms of the defining sum according to the value of $sigma(j)$, for a fixed column $j$. The result is the _Laplace expansion_, or cofactor expansion, along column $j$:
$ det A = sum_(i = 1)^n (-1)^(i + j) a_(i j) det A_(i j), $
where $A_(i j)$ is $A$ with row $i$ and column $j$ deleted. By @prop:det-transpose there is the same expansion along any row.

#theorem[
$det(A B) = det(A) det(B)$ for $n times n$ matrices $A, B$.
] <thm:det-mult>

#proof[
Fix $A$ and compare two functions of $B$. If $B$ has columns $b_1, dots, b_n$, then $A B$ has columns $A b_1, dots, A b_n$. So $B |-> det(A B) = det(A b_1, dots, A b_n)$ is multilinear in the columns of $B$, since $b |-> A b$ is linear, and alternating, since equal columns of $B$ give equal columns of $A B$; and its value at $B = I$ is $det(A)$. The function $B |-> det(A) det(B)$ is $det(A)$ times $det$, which has the same three properties. By @thm:det-unique with $u = det(A)$, the two functions are equal.
]

So $A B = I$ implies $det(A) det(B) = 1$, and an invertible matrix has $det(A^(-1)) = det(A)^(-1)$.

#para[The adjugate.] The _adjugate_ of $A$ is the transpose of its matrix of cofactors: $"adj"(A)_(i j) = (-1)^(i + j) det A_(j i)$.

#theorem[
$A thin "adj"(A) = det(A) I = "adj"(A) thin A$. If $det(A) != 0$, then $A^(-1) = "adj"(A) \/ det(A)$.
] <thm:adjugate>

#proof[
The $(i, j)$ entry of $"adj"(A) A$ is $sum_k (-1)^(i + k) det(A_(k i)) a_(k j)$. This is the expansion along column $i$ of the matrix obtained from $A$ by replacing column $i$ by column $j$. For $i = j$ that matrix is $A$, and the entry is $det A$. For $i != j$ that matrix has two equal columns, and the entry is $0$. The other product is the same computation with rows.
]

For $2 times 2$ matrices,
$ "adj" mat(a, b; c, d) = mat(d, -b; -c, a), quad mat(a, b; c, d)^(-1) = 1/(a d - b c) mat(d, -b; -c, a), $
which is the formula used in @comp:coordinates. Together, @thm:det-mult and @thm:adjugate give a second proof of @thm:det-invertible without row reduction: an invertible $A$ has $det(A) det(A^(-1)) = 1$, and if $det(A) != 0$ the adjugate gives the inverse.

#knowcold[
- $M_(B', C')(f) = Q^(-1) M_(B, C)(f) P$ when $B' = B P$, $C' = C Q$; for operators, $P^(-1) A P$.
- Every matrix of rank $r$ is $Q mat(I_r, 0; 0, 0) P^(-1)$.
- The determinant is the unique multilinear alternating function of the columns with $det I = 1$; the uniqueness proof gives the formula with $n!$ terms.
- The sign of a permutation is $(-1)^("number of inversions")$; an exchange changes it.
- $det A^T = det A$, $det A B = det A det B$, row operations multiply $det$ by $c$, $-1$, $1$; $A$ is invertible exactly when $det A != 0$.
- $A "adj"(A) = det(A) I$; the $2 times 2$ inverse.
]

#exc[
  #exercise[Compute $det mat(2, 1, 0, 0; 1, 2, 1, 0; 0, 1, 2, 1; 0, 0, 1, 2)$, and guess the $n times n$ version.][Expanding along the first row, $D_n = 2 D_(n - 1) - D_(n - 2)$ with $D_1 = 2$, $D_2 = 3$; so $D_n = n + 1$, and the $4 times 4$ determinant is $5$.]
  #exercise[Show that $det(c A) = c^n det(A)$ for an $n times n$ matrix, and that a real $n times n$ matrix with $A^T = -A$ and $n$ odd has $det A = 0$.][Multilinearity in each of the $n$ columns gives $c^n$. Then $det A = det A^T = det(-A) = (-1)^n det A = -det A$, so $det A = 0$ (here we divide by $2$ in $RR$).]
  #exercise[List the six permutations of ${1, 2, 3}$ with their signs, and write out the six-term formula for a $3 times 3$ determinant.][$(1,2,3)$: $+$; $(2,1,3)$, $(1,3,2)$, $(3,2,1)$: $-$; $(2,3,1)$, $(3,1,2)$: $+$. So $det A = a_11 a_22 a_33 - a_21 a_12 a_33 - a_11 a_32 a_23 - a_31 a_22 a_13 + a_21 a_32 a_13 + a_31 a_12 a_23$.]
]
