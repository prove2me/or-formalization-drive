-- Prove2me | solution 1 for ORCore.Bridge.posSupport.DiscreteConvex_AlgorithmsB_SuppPosR_

import Mathlib
import Definitions.Def_DiscreteConvex_AlgorithmsB_SuppPosR
import Definitions.Def_ORCore_L0_posSupport

open Classical
open scoped Pointwise

theorem solution {V : Type*} [Fintype V] [DecidableEq V] (x : V → ℝ) :
    _root_.DiscreteConvex.AlgorithmsB.SuppPosR' x = ORCore.posSupport x :=
  rfl
