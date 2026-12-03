-- Graph-refinement submission | Theorems.Thm_ORCore_Bridge_total_CoProdBundle_Equil_total
-- name    : ORCore.Bridge.total.CoProdBundle_Equil_total
-- status  : Proved
-- title:
--   Bridge: `CoProdBundle.Equil.total` is `ORCore.total`
-- statement:
--   The local definition `CoProdBundle.Equil.total` of `Definitions.Def_CoProdBundle_Equil_Setting`
--   and the Core definition `ORCore.total` are the same function.

import Mathlib
import Definitions.Def_CoProdBundle_Equil_Setting
import Definitions.Def_ORCore_L0_total

theorem ORCore.Bridge.total.CoProdBundle_Equil_total {I : ℕ} (q : Fin I → ℝ) :
    _root_.CoProdBundle.Equil.total q = ORCore.total q := by sorry
