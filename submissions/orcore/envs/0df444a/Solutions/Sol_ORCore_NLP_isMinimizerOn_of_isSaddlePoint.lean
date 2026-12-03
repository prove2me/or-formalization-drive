-- Prove2me | solution 1 for ORCore.NLP.isMinimizerOn_of_isSaddlePoint

import Mathlib
import Definitions.Def_ORCore_Lagrangian
import Definitions.Def_ORCore_Minimizer

theorem solution
    {α ι : Type*} [Fintype ι] (f : α → ℝ) (g : ι → α → ℝ) (x : α) (lam : ι → ℝ)
    (h : ORCore.NLP.IsSaddlePoint f g x lam) :
    ORCore.IsMinimizerOn f (ORCore.NLP.feasibleSet g) x := by
  classical
  obtain ⟨hlam, hmax, hmin⟩ := h
  have hfeas : ∀ i, g i x ≤ 0 := by
    intro i
    by_contra hgi
    rw [not_le] at hgi
    have h1 := hmax (fun j => lam j + if j = i then 1 else 0) (fun j => by
      have := hlam j
      split_ifs <;> linarith)
    unfold ORCore.NLP.lagrangian at h1
    have hs : ∑ j, (lam j + if j = i then 1 else 0) * g j x = ∑ j, lam j * g j x + g i x := by
      simp [add_mul, Finset.sum_add_distrib]
    linarith
  have hzero : 0 ≤ ∑ i, lam i * g i x := by
    have h1 := hmax (fun _ => 0) (fun _ => le_rfl)
    unfold ORCore.NLP.lagrangian at h1
    simpa using h1
  refine ⟨hfeas, fun y hy => ?_⟩
  have h1 := hmin y
  unfold ORCore.NLP.lagrangian at h1
  have h2 : ∑ i, lam i * g i y ≤ 0 :=
    Finset.sum_nonpos fun i _ => mul_nonpos_of_nonneg_of_nonpos (hlam i) (hy i)
  linarith
