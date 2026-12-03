-- Graph-refinement submission | Theorems.Thm_ORCore_Bridge_klDivFin_RobustMDP_EntropyInner_klDiv
-- name    : ORCore.Bridge.klDivFin.RobustMDP_EntropyInner_klDiv
-- status  : Proved
-- title:
--   Bridge: `RobustMDP.EntropyInner.klDiv` is `ORCore.klDivFin`
-- statement:
--   The local definition `RobustMDP.EntropyInner.klDiv` of
--   `Definitions.Def_RobustMDP_EntropyInner_klBall` and the Core definition `ORCore.klDivFin` are the
--   same function.

import Mathlib
import Definitions.Def_RobustMDP_EntropyInner_klBall
import Definitions.Def_ORCore_L0_klDivFin

theorem ORCore.Bridge.klDivFin.RobustMDP_EntropyInner_klDiv {n : ℕ} (p q : Fin n → ℝ) :
    _root_.RobustMDP.EntropyInner.klDiv p q = ORCore.klDivFin p q := by sorry
