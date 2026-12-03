-- Prove2me | solution 1 for ORCore.Bridge.hsNorm.StochGradTrack_Dimin_frobNorm

import Mathlib
import Definitions.Def_StochGradTrack_Dimin_Model
import Definitions.Def_ORCore_L0_hsNorm

open MeasureTheory ProbabilityTheory

theorem solution {n : ℕ} (M : Matrix (Fin n) (Fin n) ℝ) :
    _root_.StochGradTrack.Dimin.frobNorm M = ORCore.hsNorm M :=
  rfl
