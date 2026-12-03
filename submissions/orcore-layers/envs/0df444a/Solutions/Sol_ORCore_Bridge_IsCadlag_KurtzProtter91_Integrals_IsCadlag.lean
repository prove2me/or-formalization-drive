-- Prove2me | solution 1 for ORCore.Bridge.IsCadlag.KurtzProtter91_Integrals_IsCadlag

import Mathlib
import Definitions.Def_KurtzProtter91_Integrals_Skorohod
import Definitions.Def_ORCore_L0_IsCadlag

open Filter Topology
open scoped NNReal ENNReal

theorem solution {E : Type*} [TopologicalSpace E] (x : NNReal → E) :
    _root_.KurtzProtter91.Integrals.IsCadlag x ↔ ORCore.IsCadlag x :=
  Iff.rfl
