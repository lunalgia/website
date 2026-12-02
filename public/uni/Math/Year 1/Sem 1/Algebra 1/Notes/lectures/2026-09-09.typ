// course: Algebra 1, lecture: 15, date: 2026-09-09
// Source: Board work/2026-09-09.pdf.
#import "../style.typ": *

== Fibonacci numbers, and the uniqueness of the determinant <sec:fibonacci-det>
#lecture(15)[Wednesday 9 September 2026]

=== A preview: Fibonacci numbers

The Fibonacci numbers are defined by
$ F_0 = 0, quad F_1 = 1, quad F_(n + 2) = F_(n + 1) + F_n quad (n >= 0), $
so they run $0, 1, 1, 2, 3, 5, 8, 13, dots$. Is there a formula for $F_n$, one that does not require computing all the earlier terms?

Think of the sequence as a system evolving in time. Its state at stage $n$ is the pair $(F_(n + 1), F_n)$, which we record as a vector $v_n$; so $v_0 = (1, 0)^T$, and $F_n$ is the lower entry of $v_n$. The rule of evolution is linear:
$ v_(n + 1) = vec(F_(n + 2), F_(n + 1)) = vec(F_(n + 1) + F_n, F_(n + 1)) = underbrace(mat(1, 1; 1, 0), A) vec(F_(n + 1), F_n) = A v_n. $
Therefore $v_n = A v_(n - 1) = A^2 v_(n - 2) = dots.c = A^n v_0$, and $F_n$ is the lower left entry of $A^n$. So we want to compute arbitrary powers of $A$.

Powers of a diagonal matrix are easy: $"diag"(alpha, beta)^n = "diag"(alpha^n, beta^n)$. The board stated, as a fact to be explained the following week, that there is an invertible $P$ with
$ P^(-1) A P = D = mat(alpha, 0; 0, beta). $
Granting this, $A = P D P^(-1)$, and in the product $A^n = (P D P^(-1))(P D P^(-1)) dots.c (P D P^(-1))$ the inner factors $P^(-1) P$ cancel:
$ A^n = P D^n P^(-1) = P mat(alpha^n, 0; 0, beta^n) P^(-1). $
So $F_n$ is of the form $(text("constant")) alpha^n + (text("constant")) beta^n$. By @sec:change-basis, $P^(-1) A P$ is the matrix of the same operator in another basis, so we are looking for a basis in which $x |-> A x$ is diagonal.

#question[
How can we find $P$ and the numbers $alpha, beta$?
]

The equation $P^(-1) A P = D$ is $A P = P D$, and comparing columns, it says $A p_1 = alpha p_1$ and $A p_2 = beta p_2$, where $p_1, p_2$ are the columns of $P$. So we need two independent vectors that $A$ only rescales. Such vectors are called _eigenvectors_, and finding them is the subject of @sec:eigen. Here we can find them by hand. $A (x, y)^T = lambda (x, y)^T$ means $x + y = lambda x$ and $x = lambda y$. Substituting the second equation into the first gives $lambda y + y = lambda^2 y$, and since $y = 0$ would force $x = 0$, we need
$ lambda^2 - lambda - 1 = 0, quad lambda = phi = (1 + sqrt(5))/2 quad "or" quad lambda = psi = (1 - sqrt(5))/2, $
with eigenvectors $p_1 = (phi, 1)^T$ and $p_2 = (psi, 1)^T$.

#computation[Binet's formula][
We write $v_0$ in the eigenvector basis. Since $phi - psi = sqrt(5)$,
$ v_0 = vec(1, 0) = 1/sqrt(5) (vec(phi, 1) - vec(psi, 1)) = 1/sqrt(5) (p_1 - p_2). $
Applying $A^n$, which multiplies $p_1$ by $phi^n$ and $p_2$ by $psi^n$,
$ v_n = A^n v_0 = 1/sqrt(5) (phi^n p_1 - psi^n p_2), $
and the lower entry is
$ F_n = (phi^n - psi^n)/sqrt(5). $

_Check._ $n = 1$: $(phi - psi)\/sqrt(5) = 1$. $n = 2$: $(phi^2 - psi^2)\/sqrt(5) = (phi + psi)(phi - psi)\/sqrt(5) = phi + psi = 1$.
] <comp:binet>

Since $|psi| approx 0.618 < 1$, the term $psi^n \/ sqrt(5)$ is less than $1\/2$ in absolute value, and $F_n$ is the integer nearest to $phi^n \/ sqrt(5)$.

#question[
Can you find a vector space and an operator on it that explain what we did?
]

Let $V subset RR^omega$ be the set of sequences $(x_0, x_1, x_2, dots)$ with $x_(n + 2) = x_(n + 1) + x_n$ for all $n$. It is a subspace, and $(x_0, x_1, dots) |-> (x_1, x_0)^T$ is an isomorphism $V -> RR^2$, since such a sequence is determined by its first two terms; so $dim V = 2$. The _shift_ $S(x_0, x_1, x_2, dots) = (x_1, x_2, dots)$ maps $V$ to $V$, and in the basis of $V$ that corresponds to $e_1, e_2$ its matrix is $A$. An eigenvector of $S$ is a sequence that the shift only rescales, $S x = lambda x$, which means $x_n = lambda^n x_0$: a geometric sequence. A geometric sequence $(1, lambda, lambda^2, dots)$ lies in $V$ exactly when $lambda^2 = lambda + 1$. The Fibonacci sequence is the combination of the two geometric sequences in $V$ that starts with $0, 1$.

=== Multilinear and alternating functions

Back to the determinant. We now prove the uniqueness half of @thm:det-characterised, in a slightly more general form.

#definition[
Let $V, W$ be vector spaces, and $f : V times V times dots.c times V -> W$ a function of $n$ vectors. We say that $f$ is
+ _multilinear_ if it is linear in each slot when the other slots are fixed; for the first slot this means
  $ f(v_1 + v'_1, v_2, dots, v_n) & = f(v_1, v_2, dots, v_n) + f(v'_1, v_2, dots, v_n), \
  f(c v_1, v_2, dots, v_n) & = c f(v_1, v_2, dots, v_n); $
+ _alternating_ if $f(dots, v, v, dots) = 0$ whenever two adjacent slots hold the same vector.
]

For the determinant, $V = RR^n$, $W = RR$, and the $n$ slots are the columns of a matrix.

#lemma[
Let $f$ be multilinear and alternating. Then
+ exchanging two adjacent slots changes the sign: $f(dots, v, w, dots) = -f(dots, w, v, dots)$;
+ $f(dots, v, dots, v, dots) = 0$ whenever any two slots are equal;
+ exchanging any two slots changes the sign.
] <lem:alternating>

#proof[
(a) Expand $0 = f(dots, v + w, v + w, dots)$ by multilinearity, as in @sec:change-basis: two of the four terms vanish, and the other two are $f(dots, v, w, dots) + f(dots, w, v, dots)$.

(b) Move one of the two equal vectors next to the other by adjacent exchanges. By (a) each exchange only changes the sign, and the result is $0$.

(c) Expand $0 = f(dots, v + w, dots, v + w, dots)$, using (b) this time.
]

To exchange the slots $i < j$ by adjacent exchanges, move slot $i$ to the right until it is at position $j$ (that is $j - i$ exchanges), and then move what was slot $j$, now at position $j - 1$, to the left until it reaches position $i$ ($j - i - 1$ exchanges). In all $2(j - i) - 1$ adjacent exchanges, an odd number, consistent with (c).

=== There is at most one determinant

#theorem[
Fix $u in RR$. There is exactly one function $D : M_n (RR) -> RR$ that is multilinear and alternating in the columns and has $D(I) = u$.
] <thm:det-unique>

For $u = 1$ this is @thm:det-characterised. We prove now that there is at most one such $D$, by showing that its values are forced. The existence is proved in @sec:det-exist.

#proof[Uniqueness][
Let $D$ be such a function and $A = (a_(i j))$, with columns
$ c_j = a_(1 j) e_1 + a_(2 j) e_2 + dots.c + a_(n j) e_n. $
Expand $D(c_1, dots, c_n)$ by multilinearity, one column at a time. Each column contributes a choice of one term $a_(i j) e_i$, and choosing a row $sigma(j)$ for each column $j$ is the same as choosing a function $sigma : {1, dots, n} -> {1, dots, n}$. So
$ D(A) = sum_(sigma) a_(sigma(1) 1) a_(sigma(2) 2) dots.c a_(sigma(n) n) thin D(e_(sigma(1)), dots, e_(sigma(n))), $
a sum of $n^n$ terms, one for each function $sigma$. By @lem:alternating(b), a term in which two of the $e_(sigma(j))$ are equal vanishes. What remains are the $sigma$ that take each value exactly once, the _permutations_ of ${1, dots, n}$, of which there are $n!$. For a permutation, $(e_(sigma(1)), dots, e_(sigma(n)))$ can be brought to $(e_1, dots, e_n)$ by exchanges, each of which changes the sign by @lem:alternating(c), so
$ D(e_(sigma(1)), dots, e_(sigma(n))) = plus.minus D(I) = plus.minus u, $
with a sign that depends only on $sigma$ and not on $D$. Hence
$ D(A) = u sum_(sigma "a permutation") plus.minus a_(sigma(1) 1) dots.c a_(sigma(n) n), $
and $D$ is determined by $u$.
]

The proof also tells us what to try for existence: use the last formula as a definition. The difficulty is the sign. We fixed it by choosing, for each $sigma$, some sequence of exchanges that sorts it; but could two different sequences give different signs? @sec:det-exist answers this with a description of the sign that involves no choices.

=== What the determinant will do

The board listed the properties that we will prove, for $n times n$ matrices $A$ and $B$:
+ $det(A^T) = det(A)$;
+ $det(A B) = det(A) det(B)$;
+ $A$ is invertible if and only if $det(A) != 0$;
+ $det(A)$ can be computed by row reduction;
+ $A "adj"(A) = det(A) I = "adj"(A) A$, where $"adj"(A)$ is the adjugate matrix.
