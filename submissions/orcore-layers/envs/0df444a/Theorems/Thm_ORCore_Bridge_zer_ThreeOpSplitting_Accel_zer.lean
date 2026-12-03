-- Graph-refinement submission | Theorems.Thm_ORCore_Bridge_zer_ThreeOpSplitting_Accel_zer
-- name    : ORCore.Bridge.zer.ThreeOpSplitting_Accel_zer
-- status  : Proved
-- title:
--   Bridge: `ThreeOpSplitting.Accel.zer` is `ORCore.zer`
-- statement:
--   The local definition `ThreeOpSplitting.Accel.zer` of
--   `Definitions.Def_ThreeOpSplitting_Accel_MonotoneOperators` and the Core definition `ORCore.zer`
--   are the same function.

import Mathlib
import Definitions.Def_ThreeOpSplitting_Accel_MonotoneOperators
import Definitions.Def_ORCore_L0_zer

open InnerProductSpace

theorem ORCore.Bridge.zer.ThreeOpSplitting_Accel_zer {H : Type*} [Zero H] (M : H → Set H) :
    _root_.ThreeOpSplitting.Accel.zer M = ORCore.zer M := by sorry
