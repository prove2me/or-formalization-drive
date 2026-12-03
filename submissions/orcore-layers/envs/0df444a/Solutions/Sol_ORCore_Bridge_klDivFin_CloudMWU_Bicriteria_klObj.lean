-- Prove2me | solution 1 for ORCore.Bridge.klDivFin.CloudMWU_Bicriteria_klObj

import Mathlib
import Definitions.Def_CloudMWU_Bicriteria_Model
import Definitions.Def_ORCore_L0_klDivFin

open Finset

theorem solution {N : ℕ} (x y : Fin N → ℝ) :
    _root_.CloudMWU.Bicriteria.klObj x y = ORCore.klDivFin x y :=
  rfl
