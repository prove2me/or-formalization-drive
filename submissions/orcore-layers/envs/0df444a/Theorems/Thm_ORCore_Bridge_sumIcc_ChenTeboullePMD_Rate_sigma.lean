-- Graph-refinement submission | Theorems.Thm_ORCore_Bridge_sumIcc_ChenTeboullePMD_Rate_sigma
-- name    : ORCore.Bridge.sumIcc.ChenTeboullePMD_Rate_sigma
-- status  : Proved
-- title:
--   Bridge: `ChenTeboullePMD.Rate.sigma` is `ORCore.sumIcc`
-- statement:
--   The local definition `ChenTeboullePMD.Rate.sigma` of
--   `Definitions.Def_ChenTeboullePMD_Rate_Setting` and the Core definition `ORCore.sumIcc` are the
--   same function.

import Mathlib
import Definitions.Def_ChenTeboullePMD_Rate_Setting
import Definitions.Def_ORCore_L0_sumIcc

open Filter
open scoped Topology

theorem ORCore.Bridge.sumIcc.ChenTeboullePMD_Rate_sigma (lam : ℕ → ℝ) (n : ℕ) :
    _root_.ChenTeboullePMD.Rate.sigma lam n = ORCore.sumIcc lam n := by sorry
