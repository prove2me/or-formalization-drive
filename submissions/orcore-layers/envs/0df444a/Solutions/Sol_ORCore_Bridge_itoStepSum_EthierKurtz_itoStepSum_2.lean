-- Prove2me | solution 1 for ORCore.Bridge.itoStepSum.EthierKurtz_itoStepSum_2

import Mathlib
import Definitions.Def_auto_M05_f3f59_EthierKurtz_itoStepSum
import Definitions.Def_ORCore_L0_itoStepSum

open MeasureTheory ProbabilityTheory Filter
open scoped NNReal ENNReal Topology BigOperators

theorem solution {Ω : Type*} [MeasurableSpace Ω] (W : NNReal → Ω → ℝ) (t : NNReal) (n : ℕ) (a : ℕ → Ω → ℝ) (ω : Ω) :
    _root_.EthierKurtz.itoStepSum W t n a ω = ORCore.itoStepSum W t n a ω :=
  rfl
