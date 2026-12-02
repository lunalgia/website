// course: Algebra 1, lecture: 12, date: 2026-09-01
// Source: Board work/2026-09-01.pdf.
#import "../style.typ": *

== The rank-nullity theorem <sec:rank-nullity>
#lecture(12)[Tuesday 1 September 2026]

The last item of the list in @sec:coordinates was the rank-nullity theorem for abstract spaces. For matrices we proved it by counting pivots (@thm:row-col-rank). Now there are no pivots to count, and we need a proof that uses only the words of linear algebra.

#theorem[Rank-nullity][
Let $f : V -> W$ be a linear map, with $V$ finite dimensional. Then
$ dim(ker f) + dim("im" f) = dim V. $
] <thm:rank-nullity>

#example[
Let $f : RR^3 -> RR^4$, $f(a, b, c) = (a, b, 0, 0)$. The kernel is ${(0, 0, c)}$, of dimension $1$, and the image is ${(a, b, 0, 0)}$, of dimension $2$. Indeed $1 + 2 = 3$.
]

In this example there is a basis of $V$, namely $e_1, e_2, e_3$, in which the theorem can be seen: $e_3$ spans the kernel and the images of $e_1, e_2$ form a basis of the image. The proof reduces the general case to this one by choosing a good basis.

#proof[
Let $n = dim ker f$ and $d = dim V$, and choose a basis $k_1, dots, k_n$ of $ker f$. By @cor:dimension(b) it can be extended to a basis
$ k_1, dots, k_n, v_1, dots, v_(d - n) $
of $V$. We show that $f(v_1), dots, f(v_(d - n))$ is a basis of $"im" f$; then $dim "im" f = d - n$, which is the theorem.

_They span $"im" f$._ Every $v in V$ is $v = sum a_i k_i + sum b_j v_j$, and since $f(k_i) = 0$,
$ f(v) = sum_i a_i f(k_i) + sum_j b_j f(v_j) = sum_j b_j f(v_j). $

_They are independent._ Suppose $sum_j c_j f(v_j) = 0$. Then $f(sum_j c_j v_j) = 0$, so $sum_j c_j v_j in ker f$, and therefore
$ sum_j c_j v_j = sum_i p_i k_i quad "for some scalars" p_i. $
This is a relation among the vectors of a basis of $V$, so all the $c_j$ (and the $p_i$) are $0$.
]

The proof in one line: _extend a basis of the kernel to a basis of $V$, and push the new vectors forward._

#question[
Can you give a proof that starts from a basis of $"im" f$ instead?
]

Here is one. Let $w_1, dots, w_r$ be a basis of $"im" f$, and choose $u_j in V$ with $f(u_j) = w_j$. Let $k_1, dots, k_n$ be a basis of $ker f$. We claim that $k_1, dots, k_n, u_1, dots, u_r$ is a basis of $V$, so that $dim V = n + r$.

They span: for $v in V$ write $f(v) = sum b_j w_j$. Then $f(v - sum b_j u_j) = 0$, so $v - sum b_j u_j$ lies in $ker f$ and is a combination of the $k_i$.

They are independent: if $sum a_i k_i + sum b_j u_j = 0$, apply $f$ to get $sum b_j w_j = 0$, so all $b_j = 0$; then $sum a_i k_i = 0$ gives all $a_i = 0$.

The two proofs mirror each other. The first starts from the kernel and pushes vectors forward; the second starts from the image and pulls vectors back.

=== A third proof, by coordinates

We already know the theorem for $f(x) = A x$ on $RR^c$: the dimension of the kernel is the number of free variables and the dimension of the image is the number of pivots. Can the general case be reduced to this one? It can, using the coordinate isomorphisms of @sec:coordinates. Choose bases of $V$ and $W$, with coordinate maps $alpha : V -> RR^d$ and $beta : W -> RR^m$, and consider the square
$ #grid(columns: 3, align: center + horizon, column-gutter: 1em, row-gutter: 0.8em,
  $V$, $stretch(->)^f$, $W$,
  $alpha arrow.b tilde.equiv$, [], $tilde.equiv arrow.b beta$,
  $RR^d$, $stretch(->)^g$, $RR^m$,
) $
with $g = beta compose f compose alpha^(-1)$. The map $g$ is linear, so $g(x) = A x$ for an $m times d$ matrix $A$ by @thm:linear-is-matrix. Now $ker g = alpha(ker f)$, since $g(x) = 0$ exactly when $f(alpha^(-1) x) = 0$; and $"im" g = beta("im" f)$. Isomorphisms carry bases to bases (@prop:iso-transport), so
$ dim ker f + dim "im" f = dim ker g + dim "im" g = d $
by the matrix case.

=== The matrix of a linear map

The square above deserves a closer look, since it is how every linear map between finite dimensional spaces becomes a matrix. Let $B = (v_1, dots, v_n)$ be an ordered basis of $V$ and $C = (w_1, dots, w_k)$ one of $W$, with coordinate maps $alpha = [dot]_B$ and $beta = [dot]_C$:
$ #grid(columns: 3, align: center + horizon, column-gutter: 1.2em, row-gutter: 0.8em,
  $v in V$, $stretch(->)^f$, $W in.rev f(v)$,
  $alpha arrow.b$, [], $arrow.b beta$,
  $[v]_B in RR^n$, $stretch(->)^(beta f alpha^(-1))$, $RR^k in.rev [f(v)]_C$,
) $
The bottom map is linear, so it is multiplication by a $k times n$ matrix. Which one? The $i$-th column of any matrix is its value on $e_i$, and
$ beta f alpha^(-1)(e_i) = beta(f(v_i)) = [f(v_i)]_C. $
So the matrix has as its $i$-th column the coordinates, with respect to $C$, of the image of the $i$-th basis vector of $V$. @sec:matrix-product gives it a name, $M_(B, C)(f)$, and the square says
$ [f(v)]_C = M_(B, C)(f) [v]_B. $
(Most books write $[f]_(C <- B)$ or $[f]_B^C$ for this matrix.)

#example[Differentiation][
Let $V$ be the polynomials of degree at most $2$, with $B = (1, x, x^2)$, and let $D : V -> V$ be differentiation. Then $D(1) = 0$, $D(x) = 1$, $D(x^2) = 2 x$, and with $C = B$,
$ M_(B, B)(D) = mat(0, 1, 0; 0, 0, 2; 0, 0, 0). $
For $p = a + b x + c x^2$, the product $M [p]_B = (b, 2 c, 0)^T$ is indeed $[p']_B$. The kernel (the constants) has dimension $1$ and the image (degree at most $1$) has dimension $2$, as rank-nullity requires.
]

#exc[
  #exercise[Let $f : RR^4 -> RR^2$ be surjective. What is $dim ker f$?][$4 - 2 = 2$.]
  #exercise[Show that there is no injective linear map $RR^3 -> RR^2$ and no surjective linear map $RR^2 -> RR^3$.][An injective map has $dim "im" = dim V = 3 > 2$; a surjective one would need $dim "im" = 3 > dim V = 2$.]
  #exercise[Find the matrix of the map $V -> V$, $p(x) |-> p(x + 1)$, on the polynomials of degree at most $2$, in the basis $(1, x, x^2)$.][$1 |-> 1$, $x |-> 1 + x$, $x^2 |-> 1 + 2 x + x^2$, so the matrix is $mat(1, 1, 1; 0, 1, 2; 0, 0, 1)$.]
]
