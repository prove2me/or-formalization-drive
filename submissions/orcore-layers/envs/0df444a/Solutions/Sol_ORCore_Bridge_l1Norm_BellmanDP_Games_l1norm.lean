-- Prove2me | solution 1 for ORCore.Bridge.l1Norm.BellmanDP_Games_l1norm

import Mathlib
import Definitions.Def_BellmanDP_Games_MultiStage
import Definitions.Def_ORCore_L0_l1Norm

open MeasureTheory

theorem solution {n : ℕ} (P : _root_.BellmanDP.Games.Vec n) :
    _root_.BellmanDP.Games.l1norm P = ORCore.l1Norm P :=
  rfl
