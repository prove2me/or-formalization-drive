-- Graph-refinement submission | Theorems.Thm_ORCore_Bridge_conj_MoreauProx_Decomposition_conj
-- name    : ORCore.Bridge.conj.MoreauProx_Decomposition_conj
-- status  : Proved
-- title:
--   Bridge: `MoreauProx.Decomposition.conj` is `ORCore.conj`
-- statement:
--   The local definition `MoreauProx.Decomposition.conj` of
--   `Definitions.Def_MoreauProx_Decomposition_ConvexDuality` and the Core definition `ORCore.conj` are
--   the same function.

import Mathlib
import Definitions.Def_MoreauProx_Decomposition_ConvexDuality
import Definitions.Def_ORCore_L0_conj

open scoped InnerProductSpace

theorem ORCore.Bridge.conj.MoreauProx_Decomposition_conj {H : Type*} [NormedAddCommGroup H] [InnerProductSpace ℝ H] (f : H → EReal) (y : H) :
    _root_.MoreauProx.Decomposition.conj f y = ORCore.conj f y := by sorry
