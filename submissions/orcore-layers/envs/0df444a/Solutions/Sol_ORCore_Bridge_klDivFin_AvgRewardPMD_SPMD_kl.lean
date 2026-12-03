-- Prove2me | solution 1 for ORCore.Bridge.klDivFin.AvgRewardPMD_SPMD_kl

import Mathlib
import Definitions.Def_AvgRewardPMD_SPMD_Setting
import Definitions.Def_ORCore_L0_klDivFin

open MeasureTheory Filter

theorem solution {A : Type*} [Fintype A] [DecidableEq A] (p q : A → ℝ) :
    _root_.AvgRewardPMD.SPMD.kl p q = ORCore.klDivFin p q :=
  rfl
