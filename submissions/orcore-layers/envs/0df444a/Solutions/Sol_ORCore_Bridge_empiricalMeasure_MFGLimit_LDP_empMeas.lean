-- Prove2me | solution 1 for ORCore.Bridge.empiricalMeasure.MFGLimit_LDP_empMeas

import Mathlib
import Definitions.Def_MFGLimit_LDP_Model
import Definitions.Def_ORCore_L0_empiricalMeasure

open MeasureTheory ProbabilityTheory Filter Topology
open scoped ENNReal NNReal

theorem solution {α : Type*} [MeasurableSpace α] {n : ℕ} (x : Fin n → α) :
    _root_.MFGLimit.LDP.empMeas x = ORCore.empiricalMeasure x :=
  rfl
