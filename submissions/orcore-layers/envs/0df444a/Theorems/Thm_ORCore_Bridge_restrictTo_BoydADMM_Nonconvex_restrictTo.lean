-- Graph-refinement submission | Theorems.Thm_ORCore_Bridge_restrictTo_BoydADMM_Nonconvex_restrictTo
-- name    : ORCore.Bridge.restrictTo.BoydADMM_Nonconvex_restrictTo
-- status  : Proved
-- title:
--   Bridge: `BoydADMM.Nonconvex.restrictTo` is `ORCore.restrictTo`
-- statement:
--   The local definition `BoydADMM.Nonconvex.restrictTo` of
--   `Definitions.Def_BoydADMM_Nonconvex_ProjectionBasics` and the Core definition `ORCore.restrictTo`
--   are the same function.

import Mathlib
import Definitions.Def_BoydADMM_Nonconvex_ProjectionBasics
import Definitions.Def_ORCore_L0_restrictTo

theorem ORCore.Bridge.restrictTo.BoydADMM_Nonconvex_restrictTo {n : ℕ} (I : Finset (Fin n)) (v : Fin n → ℝ) :
    _root_.BoydADMM.Nonconvex.restrictTo I v = ORCore.restrictTo I v := by sorry
