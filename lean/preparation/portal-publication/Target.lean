import Mathlib.Algebra.Group.Pointwise.Set.Basic
import Mathlib.Basic.Finite.Defs

open scoped Pointwise

/-- Every choice after the first avoids the right translates of all earlier choices. -/
def Hooshmand214a.Greedy {G : Type*} [Group G] {ι : Type*} [LT ι] (A : Set G) (f : ι → G) : Prop :=
  ∀ ⦃i j : ι⦄, i < j → f j ∉ (A⁻¹ * A) * {f i}

/-- The right translates of the left difference set cover the group. -/
def Hooshmand214a.Covers {G : Type*} [Group G] {ι : Type*} (A : Set G) (f : ι → G) : Prop :=
  ∀ x : G, ∃ i : ι, x ∈ (A⁻¹ * A) * {f i}

/-- A finite run stops at its first covering index, with N + 1 choices. -/
def Hooshmand214a.FiniteRun {G : Type*} [Group G] (A : Set G) (N : ℕ) (f : Fin (N + 1) → G) : Prop :=
  Hooshmand214a.Greedy A f ∧ Hooshmand214a.Covers A f ∧
    ∀ n : Fin (N + 1), n.val < N → ∃ x : G, ∀ i ≤ n, x ∉ (A⁻¹ * A) * {f i}

/-- An infinite run has infinitely many distinct choices and no covering finite prefix. -/
def Hooshmand214a.InfiniteRun {G : Type*} [Group G] (A : Set G) (f : ℕ → G) : Prop :=
  Function.Injective f ∧ Hooshmand214a.Greedy A f ∧
    ∀ n : ℕ, ∃ x : G, ∀ i ≤ n, x ∉ (A⁻¹ * A) * {f i}

universe u

/-- Hooshmand, arXiv:2604.08724v1, Problem 2.14(a). -/
def wishpool_target_prop : Prop :=
  ∃ (G : Type u), Exists (fun [_group : Group G] =>
    Infinite G ∧ ∃ A : Set G,
      (∀ (N : ℕ) (f : Fin (N + 1) → G), ¬ Hooshmand214a.FiniteRun A N f) ∧
      (∀ f : ℕ → G, Hooshmand214a.InfiniteRun A f → Hooshmand214a.Covers A f))
