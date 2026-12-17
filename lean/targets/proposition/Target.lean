import Mathlib

open Filter Topology
open scoped Pointwise

private noncomputable def e335Count (S : Set ℕ) (n : ℕ) : ℕ := by
  classical
  exact ((Finset.Icc 1 n).filter (fun k => k ∈ S)).card

private def e335DensityAlong (N : ℕ → ℕ) (S : Set ℕ) (δ : ℝ) : Prop :=
  Tendsto (fun s => (e335Count S (N s) : ℝ) / (N s : ℝ)) atTop (𝓝 δ)

private def e335Density (S : Set ℕ) (δ : ℝ) : Prop :=
  e335DensityAlong id S δ

private def e335MeetsEveryResidueClass (B : Set ℕ) : Prop :=
  ∀ a b : ℕ, 0 < a → 0 < b → ∃ k : ℕ, 0 < k ∧ a * k + b ∈ B

private def e335ClosedArc (I : Set (AddCircle (1 : ℝ))) : Prop :=
  ∃ u v : ℝ, u ≤ v ∧ v ≤ u + 1 ∧
    I = (fun x : ℝ => (x : AddCircle (1 : ℝ))) '' Set.Icc u v

private def e335BohrPreimage (H : Set ℕ) (θ : ℝ) (I : Set (AddCircle (1 : ℝ))) :
    Set ℕ :=
  {n | n ∈ H ∧ (((n : ℝ) * θ : ℝ) : AddCircle (1 : ℝ)) ∈ I}

private def e335ShiftDown (S : Set ℕ) (t : ℕ) : Set ℕ :=
  {n | 0 < n ∧ n + t ∈ S}

/-- Ackelsberg–Richter, arXiv:2604.12864v1, Theorem 1.4 on printed page 5. -/
def wishpool_target_prop : Prop :=
  let positives : Set ℕ := Set.Ioi 0
  ∀ (A B : Set ℕ) (α β : ℝ) (N : ℕ → ℕ),
    A ⊆ positives → B ⊆ positives →
    e335Density A α → e335Density B β → 0 < α → α + β < 1 →
    e335MeetsEveryResidueClass B → (∀ s, 0 < N s) → Tendsto N atTop atTop →
    e335DensityAlong N (A + B) (α + β) →
    ∃ h : ℕ,
      let H : Set ℕ := {n | 0 < n ∧ h ∣ n}
      0 < h ∧ ∃ (A₀ B₀ B₁ : Set ℕ) (a₀ b₀ : ℕ),
        a₀ < h ∧ b₀ < h ∧ A₀ ⊆ H ∧ B₀ ⊆ H ∧ B₁ ⊆ positives \ H ∧
        (fun n : ℕ => n + a₀) '' A = A₀ ∧
        (fun n : ℕ => n + b₀) '' B = B₀ ∪ B₁ ∧
        ((e335Density ((positives \ H) \ B₁) 0 ∧
          ∃ θ : ℝ, Irrational θ ∧ ∃ I J : Set (AddCircle (1 : ℝ)),
            e335ClosedArc I ∧ e335ClosedArc J ∧
            A₀ ⊆ e335BohrPreimage H θ I ∧ B₀ ⊆ e335BohrPreimage H θ J ∧
            e335Density (e335BohrPreimage H θ I \ A₀) 0 ∧
            e335Density (e335BohrPreimage H θ J \ B₀) 0) ∨
         (e335DensityAlong N ((positives \ H) \ B₁) 0 ∧
          e335DensityAlong N B₀ 0 ∧
          ∀ t ∈ H,
            e335DensityAlong N (symmDiff A (e335ShiftDown A t)) 0 ∧
            e335DensityAlong N (symmDiff B (e335ShiftDown B t)) 0))
