-- Prove2me | solution 1 for ORCore.Bridge.IsTimeChange.KurtzProtter91_Integrals_IsTimeChange

import Mathlib
import Definitions.Def_KurtzProtter91_Integrals_Skorohod
import Definitions.Def_ORCore_L0_IsTimeChange

open Filter Topology
open scoped NNReal ENNReal

theorem solution (l : NNReal → NNReal) :
    _root_.KurtzProtter91.Integrals.IsTimeChange l ↔ ORCore.IsTimeChange l :=
  Iff.rfl
