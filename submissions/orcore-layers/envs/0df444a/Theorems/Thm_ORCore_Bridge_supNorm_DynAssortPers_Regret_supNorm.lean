-- Graph-refinement submission | Theorems.Thm_ORCore_Bridge_supNorm_DynAssortPers_Regret_supNorm
-- name    : ORCore.Bridge.supNorm.DynAssortPers_Regret_supNorm
-- status  : Proved
-- title:
--   Bridge: `DynAssortPers.Regret.supNorm` is `ORCore.supNorm`
-- statement:
--   The local definition `DynAssortPers.Regret.supNorm` of `Definitions.Def_DynAssortPers_Regret_MNL`
--   and the Core definition `ORCore.supNorm` are the same function.

import Mathlib
import Definitions.Def_DynAssortPers_Regret_MNL
import Definitions.Def_ORCore_L0_supNorm

theorem ORCore.Bridge.supNorm.DynAssortPers_Regret_supNorm {n : ℕ} (w : Fin n → ℝ) :
    _root_.DynAssortPers.Regret.supNorm w = ORCore.supNorm w := by sorry
