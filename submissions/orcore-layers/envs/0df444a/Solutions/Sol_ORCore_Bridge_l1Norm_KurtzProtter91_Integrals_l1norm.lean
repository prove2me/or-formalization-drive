-- Prove2me | solution 1 for ORCore.Bridge.l1Norm.KurtzProtter91_Integrals_l1norm

import Mathlib
import Definitions.Def_KurtzProtter91_Integrals_Skorohod
import Definitions.Def_ORCore_L0_l1Norm

open Filter Topology
open scoped NNReal ENNReal

theorem solution {m : ℕ} (v : Fin m → ℝ) :
    _root_.KurtzProtter91.Integrals.l1norm v = ORCore.l1Norm v :=
  rfl
