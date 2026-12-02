// course: Algebra 1, lecture: 19, date: 2026-09-28
// Source: Board work/2026-09-28.pdf. References on the board: Artin, Algebra,
// Prop. 4.3.1 and sections 4.4 to 4.6.
#import "../style.typ": *

== Finite fields, and the question of diagonal form <sec:fields>
#lecture(19)[Monday 28 September 2026]
#note[Quiz 2: Monday 12 October.]

Two facts from Level 0 to start with. For an operator $T$ on a finite dimensional $V$, the following are equivalent: $T$ is invertible; $T$ is bijective; $T$ is injective; $T$ is surjective; $det(T) != 0$. The middle equivalences come from rank-nullity, $dim V = dim "im" T + dim ker T$: $T$ is injective exactly when $dim ker T = 0$, exactly when $dim "im" T = dim V$, exactly when $T$ is surjective (@cor:subspace-dim).

Here $det(T)$ is the determinant of the matrix of $T$ in any basis, the same basis on both sides. It does not depend on the basis, since by @thm:det-mult
$ det(P^(-1) A P) = det(P)^(-1) det(A) det(P) = det(A). $

The second fact (Artin, Proposition 4.3.1) makes it easy to recognise a direct sum of two subspaces.

#proposition[
Let $U, W$ be subspaces of a finite dimensional $V$. Of the three conditions
$ dim U + dim W = dim V, quad U inter W = 0, quad U + W = V, $
any two imply the third, and then $V = U plus.o W$.
] <prop:two-of-three>

#proof[
We use $dim(U + W) = dim U + dim W - dim(U inter W)$ (@thm:dim-sum).
- If $U inter W = 0$ and $U + W = V$, then $dim V = dim(U + W) = dim U + dim W$.
- If $U inter W = 0$ and the dimensions add, then $dim(U + W) = dim V$, and a subspace of full dimension is everything (@cor:subspace-dim).
- If $U + W = V$ and the dimensions add, then $dim(U inter W) = dim U + dim W - dim V = 0$.
]

=== More fields

We continue the list of fields from @sec:internal-sums. A _subfield_ of $CC$ is a subset containing $0$ and $1$ and closed under the four operations; it is a field with the inherited operations. For instance
$ CC supset RR supset QQ[sqrt(n)] supset QQ, quad CC supset QQ[i] supset QQ, $
where $QQ[sqrt(n)] = {a + b sqrt(n) : a, b in QQ}$ for a fixed positive integer $n$. If $n$ is a perfect square this is just $QQ$. Otherwise $sqrt(n)$ is irrational, and the inverse formula $(a + b sqrt(n))^(-1) = (a - b sqrt(n)) \/ (a^2 - n b^2)$ works, since $a^2 = n b^2$ with $b != 0$ would make $sqrt(n) = |a \/ b|$ rational.

Fields can also be finite. Write $overline(k)$ for the class of the integer $k$ modulo $n$. The integers modulo $n$ form a _ring_: addition, subtraction and multiplication are well defined and obey the usual rules. Which classes have inverses?

#proposition[
The class $overline(k)$ has a multiplicative inverse modulo $n$ if and only if $gcd(k, n) = 1$.
] <prop:units-mod-n>

#proof[
Suppose $d = gcd(k, n) > 1$ and $overline(k) overline(x) = overline(1)$. Multiply both sides by $overline(n\/d)$. On the left, $(n\/d) k = n (k\/d)$ is a multiple of $n$, so we get $overline(0)$; on the right we get $overline(n\/d)$, which is not $overline(0)$ since $0 < n\/d < n$. This is a contradiction.

Suppose $gcd(k, n) = 1$. By Bézout's lemma there are integers $a, b$ with $a k + b n = 1$, so $overline(a) overline(k) = overline(1)$.
]

#theorem[
For a prime $p$, the integers modulo $p$ form a field, $FF_p = {overline(0), overline(1), dots, overline(p - 1)}$. For $n$ composite, the integers modulo $n$ do not.
] <thm:Fp>

#proof[
If $p$ is prime, every $k$ with $0 < k < p$ has $gcd(k, p) = 1$. If $n = a b$ with $1 < a, b < n$, then $overline(a)$ has no inverse, since $gcd(a, n) = a > 1$.
]

Finally, for any field $F$, the rational functions $F(x) = {p(x) \/ q(x) : p, q "polynomials over" F, thin q != 0}$ form a field.

All of Level 0 is valid over any field. Here is a question that only makes sense over a finite one. Let $"GL"_n (F)$ be the set of invertible $n times n$ matrices over $F$, and $"SL"_n (F)$ the set of those with determinant $1$.

#computation[How many invertible $2 times 2$ matrices are there over $FF_p$?][
A $2 times 2$ matrix is invertible exactly when its columns are independent. The first column can be any nonzero vector of $FF_p^2$: there are $p^2 - 1$ choices. The second column can be any vector outside the line spanned by the first, which has $p$ elements: $p^2 - p$ choices. So
$ |"GL"_2 (FF_p)| = (p^2 - 1)(p^2 - p). $
The same argument gives $|"GL"_n (FF_p)| = (p^n - 1)(p^n - p) dots.c (p^n - p^(n - 1))$.

For $"SL"_n$: the map $det : "GL"_n (FF_p) -> FF_p^times$ is onto, since $"diag"(c, 1, dots, 1)$ has determinant $c$, and all its fibres have the same size, since multiplying by $"diag"(c, 1, dots, 1)$ is a bijection from the fibre over $1$ to the fibre over $c$. There are $p - 1$ fibres, so
$ |"SL"_n (FF_p)| = |"GL"_n (FF_p)| \/ (p - 1), quad "e.g." quad |"SL"_2 (FF_p)| = p (p^2 - 1). $

_Check._ For $p = 2$: $|"GL"_2 (FF_2)| = 3 dot 2 = 6$. Over $FF_2$ the determinant of an invertible matrix is $1$, so $"SL"_2 = "GL"_2$, and indeed $2 dot (4 - 1) = 6$.
]

=== Towards eigenanalysis

We now start Level 1 (Artin, sections 4.4 to 4.6). The key question:

#slogan[Given an operator $T$ on a finite dimensional $V$, find a basis of $V$ in which the matrix of $T$ is as simple as possible.]

The simplest matrices are the diagonal ones, and we will try for those. It is often possible, but not always.

#nonexample[
$N = mat(0, 1; 0, 0)$ is not similar to any diagonal matrix. Indeed $N^2 = 0$. If $P^(-1) N P = D$ were diagonal, then $D^2 = P^(-1) N^2 P = 0$, so each diagonal entry of $D$ would square to $0$ and be $0$; so $D = 0$, and then $N = P D P^(-1) = 0$, which is false.
] <nex:N>

So there are three questions.
- When is an operator $T$ diagonalisable, that is, when is its matrix diagonal in some basis?
- When it is, how do we find such a basis?
- When it is not, what is the next best thing?

Let us see what diagonalising a matrix $A$ asks for. We want an invertible $P$ with
$ P^(-1) A P = D = mat(d_1, , ; , dots.down, ; , , d_n), quad "equivalently" quad A P = P D. quad (ast.op) $
Write $P = [w_1 dots.c w_n]$ by columns. The $j$-th column of $A P$ is $A w_j$, and the $j$-th column of $P D$ is $d_j w_j$. So $(ast.op)$ says
$ A w_1 = d_1 w_1, quad dots, quad A w_n = d_n w_n. $
The columns of $P$ must be vectors that $A$ only rescales. This is what we did by hand for Fibonacci in @sec:fibonacci-det and for the oblique reflection in @comp:oblique.

#exc[
  #exercise[Find the inverse of $overline(7)$ modulo $30$, and solve $7 x equiv 3 thin (mod 30)$.][$13 dot 7 = 91 = 3 dot 30 + 1$, so the inverse is $overline(13)$, and $x equiv 39 equiv 9$.]
  #exercise[Write out the addition and multiplication tables of $FF_3$, and solve $x + 2 y = 1$, $2 x + y = 0$ over $FF_3$.][Adding the equations gives $3 x + 3 y = 1$, that is $0 = 1$ in $FF_3$: no solution. (Over $QQ$ the solution is $x = -1\/3$, $y = 2\/3$, which needs division by $3$.)]
  #exercise[How many $2$-dimensional subspaces does $FF_2^3$ have?][Each is the kernel of a nonzero functional $x |-> a dot x$, and distinct nonzero $a in FF_2^3$ give distinct planes; so $7$. Equivalently, count ordered bases of planes, $7 dot 6$, and divide by $|"GL"_2 (FF_2)| = 6$.]
]
