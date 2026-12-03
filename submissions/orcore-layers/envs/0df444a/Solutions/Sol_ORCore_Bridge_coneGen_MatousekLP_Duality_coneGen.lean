-- Prove2me | solution 1 for ORCore.Bridge.coneGen.MatousekLP_Duality_coneGen

import Mathlib
import Definitions.Def_MatousekLP_Duality_Cones
import Definitions.Def_ORCore_L0_coneGen

theorem solution {m n : ℕ} (a : Fin n → EuclideanSpace ℝ (Fin m)) :
    _root_.MatousekLP.Duality.coneGen a = ORCore.coneGen a :=
  rfl
