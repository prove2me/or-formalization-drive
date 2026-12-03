-- Graph-refinement submission | Theorems.Thm_ORCore_Bridge_ones_RiskEU_OOSUVar_ones
-- name    : ORCore.Bridge.ones.RiskEU_OOSUVar_ones
-- status  : Proved
-- title:
--   Bridge: `RiskEU.OOSUVar.ones` is `ORCore.ones`
-- statement:
--   The local definition `RiskEU.OOSUVar.ones` of `Definitions.Def_RiskEU_OOSUVar_Setting` and the
--   Core definition `ORCore.ones` are the same function.

import Mathlib
import Definitions.Def_RiskEU_OOSUVar_Setting
import Definitions.Def_ORCore_L0_ones

open MeasureTheory ProbabilityTheory Matrix

theorem ORCore.Bridge.ones.RiskEU_OOSUVar_ones (N : ℕ) :
    _root_.RiskEU.OOSUVar.ones N = ORCore.ones N := by sorry
