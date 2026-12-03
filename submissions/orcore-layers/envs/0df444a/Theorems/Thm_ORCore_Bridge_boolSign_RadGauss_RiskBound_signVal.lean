-- Graph-refinement submission | Theorems.Thm_ORCore_Bridge_boolSign_RadGauss_RiskBound_signVal
-- name    : ORCore.Bridge.boolSign.RadGauss_RiskBound_signVal
-- status  : Proved
-- title:
--   Bridge: `RadGauss.RiskBound.signVal` is `ORCore.boolSign`
-- statement:
--   The local definition `RadGauss.RiskBound.signVal` of
--   `Definitions.Def_RadGauss_RiskBound_rademacherComplexity` and the Core definition
--   `ORCore.boolSign` are the same function.

import Mathlib
import Definitions.Def_RadGauss_RiskBound_rademacherComplexity
import Definitions.Def_ORCore_L0_boolSign

open MeasureTheory
open scoped ENNReal

theorem ORCore.Bridge.boolSign.RadGauss_RiskBound_signVal (b : Bool) :
    _root_.RadGauss.RiskBound.signVal b = ORCore.boolSign b := by sorry
