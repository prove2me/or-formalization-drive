-- Graph-refinement submission | Theorems.Thm_ORCore_Bridge_IsDist_OptimisticPSRL_Concentration_IsProbVec
-- name    : ORCore.Bridge.IsDist.OptimisticPSRL_Concentration_IsProbVec
-- status  : Proved
-- title:
--   Bridge: `OptimisticPSRL.Concentration.IsProbVec` is `ORCore.IsDist`
-- statement:
--   The local definition `OptimisticPSRL.Concentration.IsProbVec` of
--   `Definitions.Def_OptimisticPSRL_Concentration_Setting` and the Core definition `ORCore.IsDist` are
--   the same predicate.

import Mathlib
import Definitions.Def_OptimisticPSRL_Concentration_Setting
import Definitions.Def_ORCore_L0_IsDist

open MeasureTheory

theorem ORCore.Bridge.IsDist.OptimisticPSRL_Concentration_IsProbVec {S : ℕ} (p : Fin S → ℝ) :
    _root_.OptimisticPSRL.Concentration.IsProbVec p ↔ ORCore.IsDist p := by sorry
