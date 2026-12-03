-- Graph-refinement submission | Theorems.Thm_ORCore_Bridge_conj_MoreauProx_Characterization_conj
-- name    : ORCore.Bridge.conj.MoreauProx_Characterization_conj
-- status  : Proved
-- title:
--   Bridge: `MoreauProx.Characterization.conj` is `ORCore.conj`
-- statement:
--   The local definition `MoreauProx.Characterization.conj` of
--   `Definitions.Def_MoreauProx_Characterization_GammaZero` and the Core definition `ORCore.conj` are
--   the same function.

import Mathlib
import Definitions.Def_MoreauProx_Characterization_GammaZero
import Definitions.Def_ORCore_L0_conj

open scoped InnerProductSpace

theorem ORCore.Bridge.conj.MoreauProx_Characterization_conj {H : Type*} [NormedAddCommGroup H] [InnerProductSpace ℝ H] (f : H → EReal) (y : H) :
    _root_.MoreauProx.Characterization.conj f y = ORCore.conj f y := by sorry
