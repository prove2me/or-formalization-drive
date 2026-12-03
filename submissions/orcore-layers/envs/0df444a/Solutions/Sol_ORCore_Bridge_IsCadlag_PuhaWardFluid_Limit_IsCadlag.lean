-- Prove2me | solution 1 for ORCore.Bridge.IsCadlag.PuhaWardFluid_Limit_IsCadlag

import Mathlib
import Definitions.Def_PuhaWardFluid_Limit_Paths
import Definitions.Def_ORCore_L0_IsCadlag

open MeasureTheory ProbabilityTheory Filter Topology
open scoped NNReal ENNReal

theorem solution {S : Type*} [TopologicalSpace S] (x : NNReal → S) :
    _root_.PuhaWardFluid.Limit.IsCadlag x ↔ ORCore.IsCadlag x :=
  Iff.rfl
