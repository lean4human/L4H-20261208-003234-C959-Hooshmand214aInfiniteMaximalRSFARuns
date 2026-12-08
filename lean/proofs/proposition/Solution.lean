-- trureturing-ref: 5946c2135a8058501e3e5253290a7f766ae1443c
import Target
import D5.S3.Arith.Additive.HooshmandProblem214a

universe u

private theorem contradictUniversalRuns {G : Type u} [Group G] [Infinite G] (A : Set G)
    (noFinite : ∀ (N : ℕ) (f : Fin (N + 1) → G), ¬ Hooshmand214a.FiniteRun A N f)
    (allMaximal : ∀ f : ℕ → G, Hooshmand214a.InfiniteRun A f → Hooshmand214a.Covers A f) :
    False := by
  rcases D5.S3.Arith.Additive.HooshmandProblem214a.result G A with
    ⟨N, f, finiteRun⟩ | ⟨f, injective, greedy, notCovers, gaps⟩
  · exact noFinite N f finiteRun
  · exact notCovers (allMaximal f ⟨injective, greedy, gaps⟩)

/-- A finite run or a nonmaximal infinite run refutes Problem 2.14(a). -/
theorem wishpool_disproof : ¬ wishpool_target_prop.{u} := by
  rintro ⟨G, group, infinite, A, noFinite, allMaximal⟩
  let _ : Group G := group
  let _ : Infinite G := infinite
  exact contradictUniversalRuns A noFinite allMaximal
