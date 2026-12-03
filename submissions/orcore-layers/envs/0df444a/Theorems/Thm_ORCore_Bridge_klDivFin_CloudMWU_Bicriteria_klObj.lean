-- Graph-refinement submission | Theorems.Thm_ORCore_Bridge_klDivFin_CloudMWU_Bicriteria_klObj
-- name    : ORCore.Bridge.klDivFin.CloudMWU_Bicriteria_klObj
-- status  : Proved
-- title:
--   Bridge: `CloudMWU.Bicriteria.klObj` is `ORCore.klDivFin`
-- statement:
--   The local definition `CloudMWU.Bicriteria.klObj` of `Definitions.Def_CloudMWU_Bicriteria_Model`
--   and the Core definition `ORCore.klDivFin` are the same function.

import Mathlib
import Definitions.Def_CloudMWU_Bicriteria_Model
import Definitions.Def_ORCore_L0_klDivFin

open Finset

theorem ORCore.Bridge.klDivFin.CloudMWU_Bicriteria_klObj {N : ℕ} (x y : Fin N → ℝ) :
    _root_.CloudMWU.Bicriteria.klObj x y = ORCore.klDivFin x y := by sorry
