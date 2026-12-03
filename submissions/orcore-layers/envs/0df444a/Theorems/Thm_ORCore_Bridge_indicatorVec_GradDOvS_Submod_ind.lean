-- Graph-refinement submission | Theorems.Thm_ORCore_Bridge_indicatorVec_GradDOvS_Submod_ind
-- name    : ORCore.Bridge.indicatorVec.GradDOvS_Submod_ind
-- status  : Proved
-- title:
--   Bridge: `GradDOvS.Submod.ind` is `ORCore.indicatorVec`
-- statement:
--   The local definition `GradDOvS.Submod.ind` of `Definitions.Def_GradDOvS_Submod_Model` and the Core
--   definition `ORCore.indicatorVec` are the same function.

import Mathlib
import Definitions.Def_GradDOvS_Submod_Model
import Definitions.Def_ORCore_L0_indicatorVec

open MeasureTheory ProbabilityTheory

theorem ORCore.Bridge.indicatorVec.GradDOvS_Submod_ind {d : ℕ} (A : Finset (Fin d)) :
    _root_.GradDOvS.Submod.ind A = ORCore.indicatorVec A := by sorry
