import Mathlib

open scoped BigOperators

/-- Nonnegative masses of total mass one on a finite sample space. -/
def GudderICPair.Probability {X : Type*} [Fintype X] (μ : X → ℝ) : Prop :=
  (∀ x, 0 ≤ μ x) ∧ ∑ x, μ x = 1

open Classical in
/-- The pushforward mass of an arbitrary subset of the real line. -/
noncomputable def GudderICPair.distribution {X : Type*} [Fintype X] [DecidableEq X]
    (f : X → ℝ) (μ : X → ℝ) (Δ : Set ℝ) : ℝ :=
  ∑ x ∈ Finset.univ.filter (fun x => f x ∈ Δ), μ x

/-- Equality of both separate pushforward distributions determines the probability. -/
def GudderICPair.IsICPair {X : Type*} [Fintype X] [DecidableEq X] (f g : X → ℝ) : Prop :=
  ∀ μ ν, GudderICPair.Probability μ → GudderICPair.Probability ν →
    GudderICPair.distribution f μ = GudderICPair.distribution f ν →
    GudderICPair.distribution g μ = GudderICPair.distribution g ν → μ = ν

/-- A simple bipartite graph on two tagged copies of the real line. -/
def GudderICPair.fiberGraph {X : Type*} (f g : X → ℝ) : SimpleGraph (ℝ ⊕ ℝ) :=
  SimpleGraph.fromRel (fun v w =>
    Sum.elim (fun a => Sum.elim (fun _ => False)
      (fun b => ∃ x, f x = a ∧ g x = b) w) (fun _ => False) v)

/-- Gudder's §5 question, stated as the complementary-pair forest criterion. -/
def wishpool_target_prop : Prop :=
  ∀ (n : ℕ), 2 ≤ n → ∀ (f g : Fin n → ℝ),
    GudderICPair.IsICPair f g ↔
      Function.Injective (fun x => (f x, g x)) ∧ (GudderICPair.fiberGraph f g).IsAcyclic
