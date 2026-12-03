-- Prove2me | solution 1 for ORCore.Bridge.l1Norm.DiscreteChoiceProx_Simplex_norm1

import Mathlib
import Definitions.Def_DiscreteChoiceProx_Simplex_Model
import Definitions.Def_ORCore_L0_l1Norm

open MeasureTheory

theorem solution {n : ℕ} (x : Fin n → ℝ) :
    _root_.DiscreteChoiceProx.Simplex.norm1 x = ORCore.l1Norm x :=
  rfl
