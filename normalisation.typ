#import "@preview/touying:0.6.1": *
#import themes.dewdrop: *

#let heading-style = text.with(font: "Alice")

#show: dewdrop-theme.with(
  aspect-ratio: "16-9",
  navigation: none,
  config-info(
    title: heading-style[Normalisation for First-Class Universe Levels],
    author: [Nils Anders Danielsson, #underline[Naïm Camille Favier], Ondřej Kubánek],
    date: [January 16th 2026],
    institution: [Chalmers University of Technology and University of Gothenburg],
  ),
  primary: rgb("#4c0a6a"),
  config-common(handout: true),
)
#show heading: heading-style

#show math.equation: set text(font: "Libertinus Math")

#show raw: set text(font: "JuliaMono")
#show ".": math.class.with("punctuation") // for binders like ∀ A.
#show "↑": math.class.with("unary")
#show "⊢": math.scripts
#show "⊩": math.scripts
#show "graded-type-theory": [*`graded-type-theory`*]

#let id = $sans("id")$
#let U = $scr(U)$
#let Level = $sans("Level")$
#let Lift = $sans("Lift")$
#let lsuc(l) = $#l^+$
#let red = $~>$
#let reds = $scripts(red)^*$

#title-slide()

== Universes

Running example: the polymorphic identity function

$
id : ∀ A. A → A
$

#pause

In (dependent) type theory, we use *universes* (and Π-types):

$
id : (A : #U) → A → A
$

#pause

$id_(#U)$ requires $#U : #U$, which is inconsistent (Russell).

#pause

Solution: _stratify_ the universe into *levels*

$
#U;_0 : #U;_1 pause : #U;_2 : ...
$

Here, universe levels are _natural numbers_; other hierarchies are possible.

== Universe polymorphism

We now have

$
id_0 : (A : #U;_0) → A → A \
id_1 : (A : #U;_1) → A → A \
...
$

#pause

We would like to define $id$ _once_. One solution: _universe polymorphism_

$
id : ∀ ell. (A : #U;_ell) → A → A
$

#pause

*Agda* goes further: _internalise_ levels as first-class objects

$
id : (ell : Level) → (A : #U;_ell) → A → A
$

== First-class levels

Aside from universe polymorphism:

#pause

$
((ell : Level) → ... ell ...) → ... \ pause
$

$
ℕ → Level \ pause
$

#place(right)[#set text(black.lighten(40%));  (Allais 2019)]
$
[0, 1, 2] : sans("List") Level
$

#pause

*Is this okay? 😱*

#pause

What are the metatheoretical implications of first-class levels?

== The metatheoretical trilogy of first-class levels

1. _Consistency_: no closed terms of $⊥$.

  #pause

  Kovács 2022, TTFL (inductive-recursive model)

#pause

2. _Canonicity_: closed terms of $ℕ$ are natural numbers.

  #pause

  Chan & Weirich 2025, TT#emph[B]FL (_bounded_ levels, impredicative logical relations)

#pause

3. _Normalisation_: open terms have normal forms.

  #pause

  What we _really_ care about: _decidable equality_ and _decidable type-checking_.

  #pause

  #align(center)[📍 *You are here.*]

== Contribution

A formalised Agda proof of normalisation for a type theory with first-class levels.

#pause

- Builds upon the graded-type-theory project (Abel, Öhman, Vezzosi 2017; Abel, Danielsson, Eriksson 2023; ...)

#pause

- Defines MLTT + Σ + Π + 0 + 1 + ℕ + *$#U;_(<ω)$* + *#Level* via well-scoped extrinsically-typed syntax

#pause

- Defines an inductive-recursive logical relation for open terms and proves a "fundamental lemma"

  #pause

  #text(fill: luma(120))[(Translation for category theorists: defines an I-R model in presheaves over weakenings, then a normalisation model by gluing along the restricted Yoneda embedding)]

#pause

- Derives various consequences: injectivity and non-confusion, canonicity (in $(#U + Level)$-contexts),
  consistency, weak head normalisation, decidable equality,
  decidable bidirectional type-checking, full normalisation, soundness of extraction...

== Syntax: levels

As in Agda.

$
()/(Γ ⊢ Level "type")
$

#pause

$
()/(Γ ⊢ 0 : Level) wide (Γ ⊢ l : Level)/(Γ ⊢ lsuc(l) : Level) wide (Γ ⊢ l_1, l_2 : Level)/(Γ ⊢ l_1 ⊔ l_2 : Level)
$

#pause

$(Level, ⊔, 0)$ is a bounded join-semilattice ($⊔$ is associative, unital, commutative, idempotent)

#pause

$lsuc(-)$ is an inflationary endomorphism: $l ≤ lsuc(l)$ (i.e. $l ⊔ lsuc(l) = lsuc(l)$)

#pause

Think of $Level$ as $ℕ$, but _no eliminator_!

#pause

Reduction rules for $⊔$ as if defined by recursion

== Syntax: universes

$
(Γ ⊢ l : Level)/(Γ ⊢ #U;_l : #U;_lsuc(l))
$

#pause

Each $#U;_l$ is closed under $Π, Σ, ...$ (and optionally $Level : #U;_0$)

#pause

Example: $⊢ (l : Level) → (A : #U;_l) → A → A "type"$

#pause

Compared to Agda:
- No $#U;_ω$
#pause
- No heterogeneous type formers (so $#U;_0 × #U;_1$ is not small)
#pause
- $Lift$ primitive instead: $Lift_2(#U;_0) × #U;_1 : #U;_2$

== Logical relations

_Reducibility_ judgements $Γ ⊩_ell cal(J)$ defined by well-founded induction on $ell : ω+1$, then I-R

#pause

- $Γ ⊩_ell A "type"$ defined inductively
  #pause
  - e.g. $Γ ⊢ A reds ℕ "type" quad ⇒ quad Γ ⊩_ell A$
#pause
- $Γ ⊩_ell t : A$ defined recursively on a witness of $Γ ⊩_ell A "type"$
  #pause
  - e.g. $Γ ⊩_ell f : (x : A) → B thin x quad ≈ quad ∀ (ρ : Δ ⊢ Γ). Δ ⊩_ell x : A ⇒ Δ ⊩_ell f thin x : B thin x$
#pause
- Reducible equalities also defined by recursion on $Γ ⊩_ell A "type"$

== Logical relations: universes

Main addition:
$
Γ ⊩_ell #U;_k "type" quad &⇔ quad Γ ⊩ k : Level thick ∧ thick ↑k < ell \
Γ ⊩_ell A : #U;_k quad &≈ quad Γ ⊩_(↑k) A "type"
$

#pause

$↑k$ defined by recursion on $Γ ⊩ k : Level$

$
↑0 = 0 wide
↑lsuc(k) = ↑k + 1 wide
↑(k_1 ⊔ k_2) = ↑k_1 ⊔ ↑k_2 \ pause
#text(purple, $↑x = x$)
$

#pause

Equivalently: $Γ ⊩ ↑k = ell$ defined inductively with no case for neutrals

== Conclusion and future work

- We showed (and formalised) that a type theory with first-class levels inspired by Agda
  is normalising.
#pause
- Extend the external hierarchy beyond $ω$?
#pause
- Is bounded level polymorphism normalising? $⊥ ⊢ ... : #U;_↯ : #U;_↯ : #U;_0$

#focus-slide[Thank you!]
