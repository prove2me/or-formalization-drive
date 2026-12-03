-- Prove2me | solution 1 for ORCore.Bridge.dot.VanderbeiLP_Simplex_objective

import Mathlib
import Definitions.Def_VanderbeiLP_Simplex_StandardForm
import Definitions.Def_ORCore_L0_dot

theorem solution {n : ℕ} (c : Fin n → ℝ) (x : Fin n → ℝ) :
    _root_.VanderbeiLP.Simplex.objective c x = ORCore.dot c x :=
  rfl
