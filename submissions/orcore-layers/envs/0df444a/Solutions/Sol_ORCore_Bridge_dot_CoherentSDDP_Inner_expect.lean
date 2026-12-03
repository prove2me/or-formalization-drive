-- Prove2me | solution 1 for ORCore.Bridge.dot.CoherentSDDP_Inner_expect

import Mathlib
import Definitions.Def_CoherentSDDP_Inner_Basic
import Definitions.Def_ORCore_L0_dot

theorem solution {Ω : Type*} [Fintype Ω] (p : Ω → ℝ) (Z : Ω → ℝ) :
    _root_.CoherentSDDP.Inner.expect p Z = ORCore.dot p Z :=
  rfl
