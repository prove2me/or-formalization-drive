-- Prove2me | solution 1 for ORCore.Bridge.l2NormDot.ApproxOLO_FullInfo_euclNorm

import Mathlib
import Definitions.Def_ApproxOLO_FullInfo_Model
import Definitions.Def_ORCore_L0_l2NormDot

open Matrix

theorem solution {d : ℕ} (x : _root_.ApproxOLO.FullInfo.Vec d) :
    _root_.ApproxOLO.FullInfo.euclNorm x = ORCore.l2NormDot x :=
  rfl
