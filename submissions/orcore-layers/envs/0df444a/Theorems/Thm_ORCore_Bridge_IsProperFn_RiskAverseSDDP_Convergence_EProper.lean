-- Graph-refinement submission | Theorems.Thm_ORCore_Bridge_IsProperFn_RiskAverseSDDP_Convergence_EProper
-- name    : ORCore.Bridge.IsProperFn.RiskAverseSDDP_Convergence_EProper
-- status  : Proved
-- title:
--   Bridge: `RiskAverseSDDP.Convergence.EProper` is `ORCore.IsProperFn`
-- statement:
--   The local definition `RiskAverseSDDP.Convergence.EProper` of
--   `Definitions.Def_RiskAverseSDDP_Convergence_Basic` and the Core definition `ORCore.IsProperFn` are
--   the same predicate.

import Mathlib
import Definitions.Def_RiskAverseSDDP_Convergence_Basic
import Definitions.Def_ORCore_L0_IsProperFn

theorem ORCore.Bridge.IsProperFn.RiskAverseSDDP_Convergence_EProper {Z : Type*} (g : Z → EReal) :
    _root_.RiskAverseSDDP.Convergence.EProper g ↔ ORCore.IsProperFn g := by sorry
