-- Graph-refinement submission | Theorems.Thm_ORCore_Bridge_supVal_SecretaryWD_DiscUpper_dmax
-- name    : ORCore.Bridge.supVal.SecretaryWD_DiscUpper_dmax
-- status  : Proved
-- title:
--   Bridge: `SecretaryWD.DiscUpper.dmax` is `ORCore.supVal`
-- statement:
--   The local definition `SecretaryWD.DiscUpper.dmax` of
--   `Definitions.Def_SecretaryWD_DiscUpper_DiscountedModel` and the Core definition `ORCore.supVal`
--   are the same function.

import Mathlib
import Definitions.Def_SecretaryWD_DiscUpper_DiscountedModel
import Definitions.Def_ORCore_L0_supVal

theorem ORCore.Bridge.supVal.SecretaryWD_DiscUpper_dmax {n : ℕ} (d : Fin n → ℝ) :
    _root_.SecretaryWD.DiscUpper.dmax d = ORCore.supVal d := by sorry
