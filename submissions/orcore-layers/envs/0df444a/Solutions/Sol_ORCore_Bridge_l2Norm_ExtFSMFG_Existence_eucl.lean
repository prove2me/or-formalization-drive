-- Prove2me | solution 1 for ORCore.Bridge.l2Norm.ExtFSMFG_Existence_eucl

import Mathlib
import Definitions.Def_ExtFSMFG_Existence_Model
import Definitions.Def_ORCore_L0_l2Norm

open MeasureTheory Filter Topology
open scoped ENNReal NNReal

theorem solution {m : ℕ} (v : Fin m → ℝ) :
    _root_.ExtFSMFG.Existence.eucl v = ORCore.l2Norm v :=
  rfl
