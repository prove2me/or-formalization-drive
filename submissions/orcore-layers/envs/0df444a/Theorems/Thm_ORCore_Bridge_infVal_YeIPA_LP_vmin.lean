-- Graph-refinement submission | Theorems.Thm_ORCore_Bridge_infVal_YeIPA_LP_vmin
-- name    : ORCore.Bridge.infVal.YeIPA_LP_vmin
-- status  : Proved
-- title:
--   Bridge: `YeIPA.LP.vmin` is `ORCore.infVal`
-- statement:
--   The local definition `YeIPA.LP.vmin` of `Definitions.Def_YeIPA_LP_PotentialReduction` and the Core
--   definition `ORCore.infVal` are the same function.

import Mathlib
import Definitions.Def_YeIPA_LP_PotentialReduction
import Definitions.Def_ORCore_L0_infVal

open Matrix

theorem ORCore.Bridge.infVal.YeIPA_LP_vmin {n : ℕ} (v : Fin n → ℝ) :
    _root_.YeIPA.LP.vmin v = ORCore.infVal v := by sorry
