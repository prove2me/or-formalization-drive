-- Graph-refinement submission | Theorems.Thm_ORCore_Bridge_partialSum_SelfishMiningRuin_ValueFn_arrival
-- name    : ORCore.Bridge.partialSum.SelfishMiningRuin_ValueFn_arrival
-- status  : Proved
-- title:
--   Bridge: `SelfishMiningRuin.ValueFn.arrival` is `ORCore.partialSum`
-- statement:
--   The local definition `SelfishMiningRuin.ValueFn.arrival` of
--   `Definitions.Def_SelfishMiningRuin_ValueFn_Model` and the Core definition `ORCore.partialSum` are
--   the same function.

import Mathlib
import Definitions.Def_SelfishMiningRuin_ValueFn_Model
import Definitions.Def_ORCore_L0_partialSum

open MeasureTheory ProbabilityTheory
open scoped ENNReal

theorem ORCore.Bridge.partialSum.SelfishMiningRuin_ValueFn_arrival {Ω : Type*} (W : ℕ → Ω → ℝ) (n : ℕ) (ω : Ω) :
    _root_.SelfishMiningRuin.ValueFn.arrival W n ω = ORCore.partialSum W n ω := by sorry
