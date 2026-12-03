-- Prove2me | solution 1 for ORCore.Bridge.IsDist.BellRegret_Representation_IsProbVec

import Mathlib
import Definitions.Def_BellRegret_Representation_Model
import Definitions.Def_ORCore_L0_IsDist

theorem solution {n : ℕ} (p : Fin n → ℝ) :
    _root_.BellRegret.Representation.IsProbVec p ↔ ORCore.IsDist p :=
  Iff.rfl
