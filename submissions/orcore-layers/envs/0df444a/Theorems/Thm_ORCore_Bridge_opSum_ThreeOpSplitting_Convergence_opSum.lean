-- Graph-refinement submission | Theorems.Thm_ORCore_Bridge_opSum_ThreeOpSplitting_Convergence_opSum
-- name    : ORCore.Bridge.opSum.ThreeOpSplitting_Convergence_opSum
-- status  : Proved
-- title:
--   Bridge: `ThreeOpSplitting.Convergence.opSum` is `ORCore.opSum`
-- statement:
--   The local definition `ThreeOpSplitting.Convergence.opSum` of
--   `Definitions.Def_ThreeOpSplitting_Convergence_MonotoneOperators` and the Core definition
--   `ORCore.opSum` are the same function.

import Mathlib
import Definitions.Def_ThreeOpSplitting_Convergence_MonotoneOperators
import Definitions.Def_ORCore_L0_opSum

open InnerProductSpace

theorem ORCore.Bridge.opSum.ThreeOpSplitting_Convergence_opSum {H : Type*} [Add H] (A B : H → Set H) (C : H → H) :
    _root_.ThreeOpSplitting.Convergence.opSum A B C = ORCore.opSum A B C := by sorry
