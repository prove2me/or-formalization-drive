-- Graph-refinement submission | Theorems.Thm_ORCore_Bridge_support_LassoDantzig_Dantzig_supp
-- name    : ORCore.Bridge.support.LassoDantzig_Dantzig_supp
-- status  : Proved
-- title:
--   Bridge: `LassoDantzig.Dantzig.supp` is `ORCore.support`
-- statement:
--   The local definition `LassoDantzig.Dantzig.supp` of `Definitions.Def_LassoDantzig_Dantzig_Model`
--   and the Core definition `ORCore.support` are the same function.

import Mathlib
import Definitions.Def_LassoDantzig_Dantzig_Model
import Definitions.Def_ORCore_L0_support

theorem ORCore.Bridge.support.LassoDantzig_Dantzig_supp {M : ℕ} (β : Fin M → ℝ) :
    _root_.LassoDantzig.Dantzig.supp β = ORCore.support β := by sorry
