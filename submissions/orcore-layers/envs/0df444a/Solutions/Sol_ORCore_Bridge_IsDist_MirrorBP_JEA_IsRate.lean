-- Prove2me | solution 1 for ORCore.Bridge.IsDist.MirrorBP_JEA_IsRate

import Mathlib
import Definitions.Def_MirrorBP_JEA_Model
import Definitions.Def_ORCore_L0_IsDist

open Finset

theorem solution {Ty : Type} [Fintype Ty] [DecidableEq Ty] (φ : Ty → ℝ) :
    _root_.MirrorBP.JEA.IsRate φ ↔ ORCore.IsDist φ :=
  Iff.rfl
