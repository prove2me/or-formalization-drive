-- Prove2me | solution 1 for ORCore.Bridge.IsProperFn.GenNewtonSubgrad_ProxReg_IsProperFn

import Mathlib
import Definitions.Def_GenNewtonSubgrad_ProxReg_VarAnalysis
import Definitions.Def_ORCore_L0_IsProperFn

open Filter Topology
open scoped InnerProductSpace

theorem solution {E : Type*} [NormedAddCommGroup E] [InnerProductSpace ℝ E] (φ : E → EReal) :
    _root_.GenNewtonSubgrad.ProxReg.IsProperFn φ ↔ ORCore.IsProperFn φ :=
  Iff.rfl
