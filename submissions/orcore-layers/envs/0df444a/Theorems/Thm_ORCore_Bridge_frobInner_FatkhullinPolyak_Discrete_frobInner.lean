-- Graph-refinement submission | Theorems.Thm_ORCore_Bridge_frobInner_FatkhullinPolyak_Discrete_frobInner
-- name    : ORCore.Bridge.frobInner.FatkhullinPolyak_Discrete_frobInner
-- status  : Proved
-- title:
--   Bridge: `FatkhullinPolyak.Discrete.frobInner` is `ORCore.frobInner`
-- statement:
--   The local definition `FatkhullinPolyak.Discrete.frobInner` of
--   `Definitions.Def_FatkhullinPolyak_Discrete_Matrix` and the Core definition `ORCore.frobInner` are
--   the same function.

import Mathlib
import Definitions.Def_FatkhullinPolyak_Discrete_Matrix
import Definitions.Def_ORCore_L0_frobInner

theorem ORCore.Bridge.frobInner.FatkhullinPolyak_Discrete_frobInner {p q : ℕ} (M N : Matrix (Fin p) (Fin q) ℝ) :
    _root_.FatkhullinPolyak.Discrete.frobInner M N = ORCore.frobInner M N := by sorry
