-- Prove2me | solution 1 for ORCore.Bridge.sumIcc.ChenTeboullePMD_Rate_sigma

import Mathlib
import Definitions.Def_ChenTeboullePMD_Rate_Setting
import Definitions.Def_ORCore_L0_sumIcc

open Filter
open scoped Topology

theorem solution (lam : ℕ → ℝ) (n : ℕ) :
    _root_.ChenTeboullePMD.Rate.sigma lam n = ORCore.sumIcc lam n :=
  rfl
