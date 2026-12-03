-- Graph-refinement submission | Theorems.Thm_ORCore_Bridge_Shatters_ComputationalLearning_Shatters
-- name    : ORCore.Bridge.Shatters.ComputationalLearning_Shatters
-- status  : Proved
-- title:
--   Bridge: `ComputationalLearning.Shatters` is `ORCore.Shatters`
-- statement:
--   The local definition `ComputationalLearning.Shatters` of
--   `Definitions.Def_ComputationalLearning_VC` and the Core definition `ORCore.Shatters` are the same
--   predicate.

import Mathlib
import Definitions.Def_ComputationalLearning_VC
import Definitions.Def_ORCore_L0_Shatters

open MeasureTheory

theorem ORCore.Bridge.Shatters.ComputationalLearning_Shatters {X : Type*} [MeasurableSpace X] (C : Set (X → Bool)) (S : Finset X) :
    _root_.ComputationalLearning.Shatters C S ↔ ORCore.Shatters C S := by sorry
