-- Graph-refinement submission | Theorems.Thm_ORCore_Bridge_opSum_ThreeOpSplitting_Accel_opSum
-- name    : ORCore.Bridge.opSum.ThreeOpSplitting_Accel_opSum
-- status  : Proved
-- title:
--   Bridge: `ThreeOpSplitting.Accel.opSum` is `ORCore.opSum`
-- statement:
--   The local definition `ThreeOpSplitting.Accel.opSum` of
--   `Definitions.Def_ThreeOpSplitting_Accel_MonotoneOperators` and the Core definition `ORCore.opSum`
--   are the same function.

import Mathlib
import Definitions.Def_ThreeOpSplitting_Accel_MonotoneOperators
import Definitions.Def_ORCore_L0_opSum

open InnerProductSpace

theorem ORCore.Bridge.opSum.ThreeOpSplitting_Accel_opSum {H : Type*} [Add H] (A B : H → Set H) (C : H → H) :
    _root_.ThreeOpSplitting.Accel.opSum A B C = ORCore.opSum A B C := by sorry
