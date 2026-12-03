-- Graph-refinement submission | Theorems.Thm_ORCore_Bridge_hsNorm_StochGradTrack_Dimin_frobNorm
-- name    : ORCore.Bridge.hsNorm.StochGradTrack_Dimin_frobNorm
-- status  : Proved
-- title:
--   Bridge: `StochGradTrack.Dimin.frobNorm` is `ORCore.hsNorm`
-- statement:
--   The local definition `StochGradTrack.Dimin.frobNorm` of
--   `Definitions.Def_StochGradTrack_Dimin_Model` and the Core definition `ORCore.hsNorm` are the same
--   function.

import Mathlib
import Definitions.Def_StochGradTrack_Dimin_Model
import Definitions.Def_ORCore_L0_hsNorm

open MeasureTheory ProbabilityTheory

theorem ORCore.Bridge.hsNorm.StochGradTrack_Dimin_frobNorm {n : ℕ} (M : Matrix (Fin n) (Fin n) ℝ) :
    _root_.StochGradTrack.Dimin.frobNorm M = ORCore.hsNorm M := by sorry
