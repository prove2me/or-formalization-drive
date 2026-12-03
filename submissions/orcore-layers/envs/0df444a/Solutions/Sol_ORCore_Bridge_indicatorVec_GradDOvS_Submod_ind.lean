-- Prove2me | solution 1 for ORCore.Bridge.indicatorVec.GradDOvS_Submod_ind

import Mathlib
import Definitions.Def_GradDOvS_Submod_Model
import Definitions.Def_ORCore_L0_indicatorVec

open MeasureTheory ProbabilityTheory

theorem solution {d : ℕ} (A : Finset (Fin d)) :
    _root_.GradDOvS.Submod.ind A = ORCore.indicatorVec A :=
  rfl
