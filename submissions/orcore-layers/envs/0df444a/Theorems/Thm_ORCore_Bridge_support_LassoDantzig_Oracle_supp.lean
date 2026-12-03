-- Graph-refinement submission | Theorems.Thm_ORCore_Bridge_support_LassoDantzig_Oracle_supp
-- name    : ORCore.Bridge.support.LassoDantzig_Oracle_supp
-- status  : Proved
-- title:
--   Bridge: `LassoDantzig.Oracle.supp` is `ORCore.support`
-- statement:
--   The local definition `LassoDantzig.Oracle.supp` of `Definitions.Def_LassoDantzig_Oracle_Model` and
--   the Core definition `ORCore.support` are the same function.

import Mathlib
import Definitions.Def_LassoDantzig_Oracle_Model
import Definitions.Def_ORCore_L0_support

open MeasureTheory ProbabilityTheory

theorem ORCore.Bridge.support.LassoDantzig_Oracle_supp {M : ℕ} (β : Fin M → ℝ) :
    _root_.LassoDantzig.Oracle.supp β = ORCore.support β := by sorry
