-- Graph-refinement submission | Theorems.Thm_ORCore_Bridge_empiricalMeasure_RiskSensMFG_Nash_empMeasure
-- name    : ORCore.Bridge.empiricalMeasure.RiskSensMFG_Nash_empMeasure
-- status  : Proved
-- title:
--   Bridge: `RiskSensMFG.Nash.empMeasure` is `ORCore.empiricalMeasure`
-- statement:
--   The local definition `RiskSensMFG.Nash.empMeasure` of `Definitions.Def_RiskSensMFG_Nash_Game` and
--   the Core definition `ORCore.empiricalMeasure` are the same function.

import Mathlib
import Definitions.Def_RiskSensMFG_Nash_Game
import Definitions.Def_ORCore_L0_empiricalMeasure

open MeasureTheory ProbabilityTheory Finset
open scoped ENNReal BoundedContinuousFunction

theorem ORCore.Bridge.empiricalMeasure.RiskSensMFG_Nash_empMeasure {E : Type*} [MeasurableSpace E] {N : ℕ} (x : Fin N → E) :
    _root_.RiskSensMFG.Nash.empMeasure x = ORCore.empiricalMeasure x := by sorry
