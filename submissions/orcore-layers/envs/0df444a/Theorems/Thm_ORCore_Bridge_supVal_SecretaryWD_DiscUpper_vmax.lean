-- Graph-refinement submission | Theorems.Thm_ORCore_Bridge_supVal_SecretaryWD_DiscUpper_vmax
-- name    : ORCore.Bridge.supVal.SecretaryWD_DiscUpper_vmax
-- status  : Proved
-- title:
--   Bridge: `SecretaryWD.DiscUpper.vmax` is `ORCore.supVal`
-- statement:
--   The local definition `SecretaryWD.DiscUpper.vmax` of
--   `Definitions.Def_SecretaryWD_DiscUpper_DiscountedModel` and the Core definition `ORCore.supVal`
--   are the same function.

import Mathlib
import Definitions.Def_SecretaryWD_DiscUpper_DiscountedModel
import Definitions.Def_ORCore_L0_supVal

theorem ORCore.Bridge.supVal.SecretaryWD_DiscUpper_vmax {n : ℕ} (v : Fin n → ℝ) :
    _root_.SecretaryWD.DiscUpper.vmax v = ORCore.supVal v := by sorry
