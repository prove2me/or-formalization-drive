-- Prove2me | solution 1 for ORCore.Bridge.dot.RobustDP_ChiSquare_expect

import Mathlib
import Definitions.Def_RobustDP_ChiSquare_Moments
import Definitions.Def_ORCore_L0_dot

theorem solution {S : Type*} [Fintype S] (q x : S → ℝ) :
    _root_.RobustDP.ChiSquare.expect q x = ORCore.dot q x :=
  rfl
