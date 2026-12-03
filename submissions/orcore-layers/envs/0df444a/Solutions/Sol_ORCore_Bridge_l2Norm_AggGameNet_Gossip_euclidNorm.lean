-- Prove2me | solution 1 for ORCore.Bridge.l2Norm.AggGameNet_Gossip_euclidNorm

import Mathlib
import Definitions.Def_AggGameNet_Gossip_Setting
import Definitions.Def_ORCore_L0_l2Norm

open MeasureTheory ProbabilityTheory Filter Finset
open scoped BigOperators ENNReal

theorem solution {N : ℕ} (z : Fin N → ℝ) :
    _root_.AggGameNet.Gossip.euclidNorm z = ORCore.l2Norm z :=
  rfl
