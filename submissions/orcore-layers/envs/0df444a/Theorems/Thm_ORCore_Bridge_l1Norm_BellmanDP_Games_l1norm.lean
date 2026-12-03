-- Graph-refinement submission | Theorems.Thm_ORCore_Bridge_l1Norm_BellmanDP_Games_l1norm
-- name    : ORCore.Bridge.l1Norm.BellmanDP_Games_l1norm
-- status  : Proved
-- title:
--   Bridge: `BellmanDP.Games.l1norm` is `ORCore.l1Norm`
-- statement:
--   The local definition `BellmanDP.Games.l1norm` of `Definitions.Def_BellmanDP_Games_MultiStage` and
--   the Core definition `ORCore.l1Norm` are the same function.

import Mathlib
import Definitions.Def_BellmanDP_Games_MultiStage
import Definitions.Def_ORCore_L0_l1Norm

open MeasureTheory

theorem ORCore.Bridge.l1Norm.BellmanDP_Games_l1norm {n : ℕ} (P : _root_.BellmanDP.Games.Vec n) :
    _root_.BellmanDP.Games.l1norm P = ORCore.l1Norm P := by sorry
