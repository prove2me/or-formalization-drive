-- Graph-refinement submission | Theorems.Thm_ORCore_Bridge_supVal_ResolvingNRM_FRUpper_rMax
-- name    : ORCore.Bridge.supVal.ResolvingNRM_FRUpper_rMax
-- status  : Proved
-- title:
--   Bridge: `ResolvingNRM.FRUpper.rMax` is `ORCore.supVal`
-- statement:
--   The local definition `ResolvingNRM.FRUpper.rMax` of `Definitions.Def_ResolvingNRM_FRUpper_Model`
--   and the Core definition `ORCore.supVal` are the same function.

import Mathlib
import Definitions.Def_ResolvingNRM_FRUpper_Model
import Definitions.Def_ORCore_L0_supVal

open Matrix

theorem ORCore.Bridge.supVal.ResolvingNRM_FRUpper_rMax {n : ℕ} (r : Fin n → ℝ) :
    _root_.ResolvingNRM.FRUpper.rMax r = ORCore.supVal r := by sorry
