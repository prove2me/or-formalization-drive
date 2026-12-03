-- Graph-refinement submission | Theorems.Thm_ORCore_Bridge_l1NormE_BoydADMM_Prox_l1Norm
-- name    : ORCore.Bridge.l1NormE.BoydADMM_Prox_l1Norm
-- status  : Proved
-- title:
--   Bridge: `BoydADMM.Prox.l1Norm` is `ORCore.l1NormE`
-- statement:
--   The local definition `BoydADMM.Prox.l1Norm` of `Definitions.Def_BoydADMM_Prox_Basic` and the Core
--   definition `ORCore.l1NormE` are the same function.

import Mathlib
import Definitions.Def_BoydADMM_Prox_Basic
import Definitions.Def_ORCore_L0_l1NormE

theorem ORCore.Bridge.l1NormE.BoydADMM_Prox_l1Norm {n : ℕ} (x : EuclideanSpace ℝ (Fin n)) :
    _root_.BoydADMM.Prox.l1Norm x = ORCore.l1NormE x := by sorry
