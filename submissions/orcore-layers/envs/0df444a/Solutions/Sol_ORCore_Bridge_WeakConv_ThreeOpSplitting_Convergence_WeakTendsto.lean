-- Prove2me | solution 1 for ORCore.Bridge.WeakConv.ThreeOpSplitting_Convergence_WeakTendsto

import Mathlib
import Definitions.Def_ThreeOpSplitting_Convergence_WeakConvergence
import Definitions.Def_ORCore_L0_WeakConv

open InnerProductSpace Filter Topology

theorem solution {H : Type*} [NormedAddCommGroup H] [InnerProductSpace ℝ H] (u : ℕ → H) (x : H) :
    _root_.ThreeOpSplitting.Convergence.WeakTendsto u x ↔ ORCore.WeakConv u x :=
  Iff.rfl
