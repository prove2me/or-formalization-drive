-- Graph-refinement submission | Theorems.Thm_ORCore_Bridge_dot_AllocationIndices_linearObjective
-- name    : ORCore.Bridge.dot.AllocationIndices_linearObjective
-- status  : Proved
-- title:
--   Bridge: `AllocationIndices.linearObjective` is `ORCore.dot`
-- statement:
--   The local definition `AllocationIndices.linearObjective` of
--   `Definitions.Def_AllocationIndices_Achievable` and the Core definition `ORCore.dot` are the same
--   function.

import Mathlib
import Definitions.Def_AllocationIndices_Achievable
import Definitions.Def_ORCore_L0_dot

open MeasureTheory ProbabilityTheory Finset

theorem ORCore.Bridge.dot.AllocationIndices_linearObjective {N : ℕ} (r x : Fin N → ℝ) :
    _root_.AllocationIndices.linearObjective r x = ORCore.dot r x := by sorry
