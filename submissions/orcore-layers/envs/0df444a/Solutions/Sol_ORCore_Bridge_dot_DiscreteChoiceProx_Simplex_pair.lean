-- Prove2me | solution 1 for ORCore.Bridge.dot.DiscreteChoiceProx_Simplex_pair

import Mathlib
import Definitions.Def_DiscreteChoiceProx_Simplex_Model
import Definitions.Def_ORCore_L0_dot

open MeasureTheory

theorem solution {n : ℕ} (p u : Fin n → ℝ) :
    _root_.DiscreteChoiceProx.Simplex.pair p u = ORCore.dot p u :=
  rfl
