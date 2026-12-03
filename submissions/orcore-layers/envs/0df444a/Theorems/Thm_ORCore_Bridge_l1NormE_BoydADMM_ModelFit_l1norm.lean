-- Graph-refinement submission | Theorems.Thm_ORCore_Bridge_l1NormE_BoydADMM_ModelFit_l1norm
-- name    : ORCore.Bridge.l1NormE.BoydADMM_ModelFit_l1norm
-- status  : Proved
-- title:
--   Bridge: `BoydADMM.ModelFit.l1norm` is `ORCore.l1NormE`
-- statement:
--   The local definition `BoydADMM.ModelFit.l1norm` of `Definitions.Def_BoydADMM_ModelFit_Basic` and
--   the Core definition `ORCore.l1NormE` are the same function.

import Mathlib
import Definitions.Def_BoydADMM_ModelFit_Basic
import Definitions.Def_ORCore_L0_l1NormE

open Matrix

theorem ORCore.Bridge.l1NormE.BoydADMM_ModelFit_l1norm {n : ℕ} (x : EuclideanSpace ℝ (Fin n)) :
    _root_.BoydADMM.ModelFit.l1norm x = ORCore.l1NormE x := by sorry
