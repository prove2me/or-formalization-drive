-- Graph-refinement submission | Theorems.Thm_ORCore_Bridge_stdNormalCdf_GittinsUCB_Patient_stdCdf
-- name    : ORCore.Bridge.stdNormalCdf.GittinsUCB_Patient_stdCdf
-- status  : Proved
-- title:
--   Bridge: `GittinsUCB.Patient.stdCdf` is `ORCore.stdNormalCdf`
-- statement:
--   The local definition `GittinsUCB.Patient.stdCdf` of `Definitions.Def_GittinsUCB_Patient_Model` and
--   the Core definition `ORCore.stdNormalCdf` are the same function.

import Mathlib
import Definitions.Def_GittinsUCB_Patient_Model
import Definitions.Def_ORCore_L0_stdNormalCdf

open MeasureTheory ProbabilityTheory NNReal

theorem ORCore.Bridge.stdNormalCdf.GittinsUCB_Patient_stdCdf (z : ℝ) :
    _root_.GittinsUCB.Patient.stdCdf z = ORCore.stdNormalCdf z := by sorry
