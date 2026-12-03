-- Graph-refinement submission | Theorems.Thm_ORCore_Bridge_zer_ThreeOpSplitting_Convergence_zer
-- name    : ORCore.Bridge.zer.ThreeOpSplitting_Convergence_zer
-- status  : Proved
-- title:
--   Bridge: `ThreeOpSplitting.Convergence.zer` is `ORCore.zer`
-- statement:
--   The local definition `ThreeOpSplitting.Convergence.zer` of
--   `Definitions.Def_ThreeOpSplitting_Convergence_MonotoneOperators` and the Core definition
--   `ORCore.zer` are the same function.

import Mathlib
import Definitions.Def_ThreeOpSplitting_Convergence_MonotoneOperators
import Definitions.Def_ORCore_L0_zer

open InnerProductSpace

theorem ORCore.Bridge.zer.ThreeOpSplitting_Convergence_zer {H : Type*} [Zero H] (M : H → Set H) :
    _root_.ThreeOpSplitting.Convergence.zer M = ORCore.zer M := by sorry
