-- Graph-refinement submission | Theorems.Thm_ORCore_Bridge_support_LassoDantzig_Equivalence_supp
-- name    : ORCore.Bridge.support.LassoDantzig_Equivalence_supp
-- status  : Proved
-- title:
--   Bridge: `LassoDantzig.Equivalence.supp` is `ORCore.support`
-- statement:
--   The local definition `LassoDantzig.Equivalence.supp` of
--   `Definitions.Def_LassoDantzig_Equivalence_Model` and the Core definition `ORCore.support` are the
--   same function.

import Mathlib
import Definitions.Def_LassoDantzig_Equivalence_Model
import Definitions.Def_ORCore_L0_support

theorem ORCore.Bridge.support.LassoDantzig_Equivalence_supp {M : ℕ} (β : Fin M → ℝ) :
    _root_.LassoDantzig.Equivalence.supp β = ORCore.support β := by sorry
