-- Prove2me | solution 1 for ORCore.l1NormE_eq_l1Norm

import Mathlib
import Definitions.Def_ORCore_L0_l1NormE
import Definitions.Def_ORCore_L0_l1Norm

theorem solution
    {n : ℕ} (x : EuclideanSpace ℝ (Fin n)) :
    ORCore.l1NormE x = ORCore.l1Norm (fun i => x i) :=
  rfl
