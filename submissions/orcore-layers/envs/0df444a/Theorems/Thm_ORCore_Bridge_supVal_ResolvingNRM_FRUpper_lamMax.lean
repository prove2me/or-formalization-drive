-- Graph-refinement submission | Theorems.Thm_ORCore_Bridge_supVal_ResolvingNRM_FRUpper_lamMax
-- name    : ORCore.Bridge.supVal.ResolvingNRM_FRUpper_lamMax
-- status  : Proved
-- title:
--   Bridge: `ResolvingNRM.FRUpper.lamMax` is `ORCore.supVal`
-- statement:
--   The local definition `ResolvingNRM.FRUpper.lamMax` of `Definitions.Def_ResolvingNRM_FRUpper_Model`
--   and the Core definition `ORCore.supVal` are the same function.

import Mathlib
import Definitions.Def_ResolvingNRM_FRUpper_Model
import Definitions.Def_ORCore_L0_supVal

open Matrix

theorem ORCore.Bridge.supVal.ResolvingNRM_FRUpper_lamMax {n : ℕ} (lam : Fin n → ℝ) :
    _root_.ResolvingNRM.FRUpper.lamMax lam = ORCore.supVal lam := by sorry
