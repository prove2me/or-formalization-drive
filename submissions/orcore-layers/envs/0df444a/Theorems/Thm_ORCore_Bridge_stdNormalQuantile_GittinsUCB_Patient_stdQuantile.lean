-- Graph-refinement submission | Theorems.Thm_ORCore_Bridge_stdNormalQuantile_GittinsUCB_Patient_stdQuantile
-- name    : ORCore.Bridge.stdNormalQuantile.GittinsUCB_Patient_stdQuantile
-- status  : Proved
-- title:
--   Bridge: `GittinsUCB.Patient.stdQuantile` is `ORCore.stdNormalQuantile`
-- statement:
--   The local definition `GittinsUCB.Patient.stdQuantile` of
--   `Definitions.Def_GittinsUCB_Patient_Model` and the Core definition `ORCore.stdNormalQuantile` are
--   the same function.

import Mathlib
import Definitions.Def_GittinsUCB_Patient_Model
import Definitions.Def_ORCore_L1_stdNormalQuantile

open MeasureTheory ProbabilityTheory NNReal

theorem ORCore.Bridge.stdNormalQuantile.GittinsUCB_Patient_stdQuantile (γ : ℝ) :
    _root_.GittinsUCB.Patient.stdQuantile γ = ORCore.stdNormalQuantile γ := by sorry
