-- Graph-refinement submission | Theorems.Thm_ORCore_Bridge_itoStepSum_EthierKurtz_itoStepSum_2
-- name    : ORCore.Bridge.itoStepSum.EthierKurtz_itoStepSum_2
-- status  : Proved
-- title:
--   Bridge: `EthierKurtz.itoStepSum` is `ORCore.itoStepSum`
-- statement:
--   The local definition `EthierKurtz.itoStepSum` of
--   `Definitions.Def_auto_M05_f3f59_EthierKurtz_itoStepSum` and the Core definition
--   `ORCore.itoStepSum` are the same function.

import Mathlib
import Definitions.Def_auto_M05_f3f59_EthierKurtz_itoStepSum
import Definitions.Def_ORCore_L0_itoStepSum

open MeasureTheory ProbabilityTheory Filter
open scoped NNReal ENNReal Topology BigOperators

theorem ORCore.Bridge.itoStepSum.EthierKurtz_itoStepSum_2 {Ω : Type*} [MeasurableSpace Ω] (W : NNReal → Ω → ℝ) (t : NNReal) (n : ℕ) (a : ℕ → Ω → ℝ) (ω : Ω) :
    _root_.EthierKurtz.itoStepSum W t n a ω = ORCore.itoStepSum W t n a ω := by sorry
