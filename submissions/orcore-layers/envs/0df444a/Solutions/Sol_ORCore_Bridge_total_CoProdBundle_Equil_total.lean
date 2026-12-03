-- Prove2me | solution 1 for ORCore.Bridge.total.CoProdBundle_Equil_total

import Mathlib
import Definitions.Def_CoProdBundle_Equil_Setting
import Definitions.Def_ORCore_L0_total

theorem solution {I : ℕ} (q : Fin I → ℝ) :
    _root_.CoProdBundle.Equil.total q = ORCore.total q :=
  rfl
