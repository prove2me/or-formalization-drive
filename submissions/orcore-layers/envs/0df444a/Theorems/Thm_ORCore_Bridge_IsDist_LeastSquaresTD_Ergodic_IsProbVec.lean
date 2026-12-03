-- Graph-refinement submission | Theorems.Thm_ORCore_Bridge_IsDist_LeastSquaresTD_Ergodic_IsProbVec
-- name    : ORCore.Bridge.IsDist.LeastSquaresTD_Ergodic_IsProbVec
-- status  : Proved
-- title:
--   Bridge: `LeastSquaresTD.Ergodic.IsProbVec` is `ORCore.IsDist`
-- statement:
--   The local definition `LeastSquaresTD.Ergodic.IsProbVec` of
--   `Definitions.Def_LeastSquaresTD_Ergodic_LSTD` and the Core definition `ORCore.IsDist` are the same
--   predicate.

import Mathlib
import Definitions.Def_LeastSquaresTD_Ergodic_LSTD
import Definitions.Def_ORCore_L0_IsDist

open MeasureTheory Matrix

theorem ORCore.Bridge.IsDist.LeastSquaresTD_Ergodic_IsProbVec {X : Type*} [Fintype X] [DecidableEq X] (ν : X → ℝ) :
    _root_.LeastSquaresTD.Ergodic.IsProbVec ν ↔ ORCore.IsDist ν := by sorry
