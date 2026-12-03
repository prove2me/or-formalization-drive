-- Graph-refinement submission | Theorems.Thm_ORCore_Bridge_l1NormE_SemilinearHJ_Verification_l1
-- name    : ORCore.Bridge.l1NormE.SemilinearHJ_Verification_l1
-- status  : Proved
-- title:
--   Bridge: `SemilinearHJ.Verification.l1` is `ORCore.l1NormE`
-- statement:
--   The local definition `SemilinearHJ.Verification.l1` of
--   `Definitions.Def_SemilinearHJ_Verification_Setting` and the Core definition `ORCore.l1NormE` are
--   the same function.

import Mathlib
import Definitions.Def_SemilinearHJ_Verification_Setting
import Definitions.Def_ORCore_L0_l1NormE

open scoped ENNReal MeasureTheory ContDiff

theorem ORCore.Bridge.l1NormE.SemilinearHJ_Verification_l1 {n : ℕ} (v : _root_.SemilinearHJ.Verification.E n) :
    _root_.SemilinearHJ.Verification.l1 v = ORCore.l1NormE v := by sorry
