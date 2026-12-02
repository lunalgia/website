// The notes for Algebra 1: a chapter per week, a section per lecture in lectures/.
// Margin adds each new lecture below, under its week. Chapter headings can be renamed;
// keep the "// week N" line above each.
//
// The look follows the companion book "Linear Algebra in Depth": style.typ adds,
// on top of greenbook, one counter for all boxes, framed propositions, the
// computation and know-cold boxes, run-in \para headings and more air around
// displays, lists and tables. A lecture imports "../style.typ"; one that imports
// the package directly still compiles, with greenbook's own boxes.
#import "style.typ": *
#show: greenbook.with(
  title: [Algebra 1],
  subtitle: [Lecture notes],
  author: "Lilian",
  date: [Fall 2026],
)
#show: notes-rules

#cover()
#frontmatter()
#contents()

#unnumbered[About these notes]
These are the notes of the lectures of Algebra 1, written up from the boards. Each chapter is one week of the course and each section one lecture, with its number and date in the margin. They follow the course in order: linear equations and row reduction, vector spaces and dimension, linear maps and their matrices, determinants, eigenvalues and the Jordan form, and inner product spaces up to the spectral theorem. The first section is the lecturer's map of the whole course, and is worth rereading at the end.

The write-up fills in what the boards left out. Proofs that were sketched are given in full, exercises set in class are answered (in the text when the course relies on them, at the end of the notes otherwise), and an example is worked wherever a definition is abstract. Where a board contained a slip, the corrected version is printed and the source file records the change.

#para[What each page contains.] The boxes mark the kinds of material.
- _Definition_ (tinted, framed) and _Theorem_, _Proposition_, _Lemma_, _Corollary_ (framed): the theory, with the name and number in the margin. Definitions, results, examples and computations share one counter in each chapter, so "3.14" lies between "3.13" and "3.15" whatever kind of box it is.
- _Example_ (grey, dark tab) and _Non-example_ (plum tab): what the definitions include and exclude.
- _Computation_ (grey, green tab): a calculation done in full, with a check at the end.
- _Question_ (framed, italic): something to settle before reading on. The text that follows gives the answer.
- _Caution_ (brown rule): a trap.
- _Remark_ (small type between rules): an aside.
- _Know cold_ (framed, at the end of some weeks): what should be recalled without looking.

Exercises close many sections; their solutions are collected at the end.

#para[Conventions.] $F$ is a field and $V$ a vector space over it, usually of finite dimension $n$; until @sec:fields, $F = RR$. Vectors in $F^n$ are columns. $A^T$ is the transpose and $A^* = overline(A)^T$ the conjugate transpose. Inner products over $CC$ are conjugate-linear in the first slot, $⟨v, w⟩ = v^* w$, as in physics; Axler uses the other convention. When the basis $B$ changes to $B' = B P$, coordinates change by $[v]_(B') = P^(-1) [v]_B$ and the matrix of an operator by $P^(-1) A P$.

#mainmatter()

// week 1
= Linear Systems

#include "lectures/2026-08-05.typ"
#include "lectures/2026-08-06.typ"

// week 2
= Row Reduction and Subspaces

#include "lectures/2026-08-11.typ"
#include "lectures/2026-08-12.typ"
#include "lectures/2026-08-13.typ"

// week 3
= Bases and Vector Spaces

#include "lectures/2026-08-18.typ"
#include "lectures/2026-08-19.typ"
#include "lectures/2026-08-20.typ"

// week 4
= Dimension and Coordinates

#include "lectures/2026-08-25.typ"
#include "lectures/2026-08-26.typ"
#include "lectures/2026-08-27.typ"

// week 5
= Linear Maps and Matrices

#include "lectures/2026-09-01.typ"
#include "lectures/2026-09-02.typ"

// week 6
= Change of Basis and Determinants

#include "lectures/2026-09-08.typ"
#include "lectures/2026-09-09.typ"
#include "lectures/2026-09-10.typ"

// week 7
= Direct Sums and Fields

#include "lectures/2026-09-16.typ"
#include "lectures/2026-09-17.typ"

// week 9
= Eigenvalues and Diagonalisation

#include "lectures/2026-09-28.typ"
#include "lectures/2026-09-29.typ"
#include "lectures/2026-09-30.typ"

// week 10
= Triangular Form and Nilpotent Operators

#include "lectures/2026-10-06.typ"
#include "lectures/2026-10-07.typ"
#include "lectures/2026-10-08.typ"

// week 11
= Jordan Form and Inner Products

#include "lectures/2026-10-13.typ"
#include "lectures/2026-10-14.typ"
#include "lectures/2026-10-15.typ"

// week 12
= Euclidean and Hermitian Spaces

#include "lectures/2026-10-20.typ"
#include "lectures/2026-10-21.typ"
#include "lectures/2026-10-22.typ"

// week 14
= The Spectral Theorem

#include "lectures/2026-11-05.typ"
#include "lectures/2026-11-06.typ"

#unnumbered[Solutions and hints]
#solutions()
