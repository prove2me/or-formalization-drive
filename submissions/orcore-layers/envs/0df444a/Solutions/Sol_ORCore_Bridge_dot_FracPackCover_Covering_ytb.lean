-- Prove2me | solution 1 for ORCore.Bridge.dot.FracPackCover_Covering_ytb

import Mathlib
import Definitions.Def_FracPackCover_Covering_Basic
import Definitions.Def_ORCore_L0_dot

theorem solution {m : ℕ} (b : Fin m → ℝ) (y : Fin m → ℝ) :
    _root_.FracPackCover.Covering.ytb b y = ORCore.dot y b :=
  rfl
