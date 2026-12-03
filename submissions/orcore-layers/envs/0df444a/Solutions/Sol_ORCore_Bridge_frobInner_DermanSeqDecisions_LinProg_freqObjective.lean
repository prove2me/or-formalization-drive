-- Prove2me | solution 1 for ORCore.Bridge.frobInner.DermanSeqDecisions_LinProg_freqObjective

import Mathlib
import Definitions.Def_DermanSeqDecisions_LinProg_Model
import Definitions.Def_ORCore_L0_frobInner

open Matrix Filter
open scoped ENNReal

theorem solution {I Act : Type*} [Fintype I] [DecidableEq I] [Fintype Act] (w : I → Act → ℝ) (x : I → Act → ℝ) :
    _root_.DermanSeqDecisions.LinProg.freqObjective w x = ORCore.frobInner x w :=
  rfl
