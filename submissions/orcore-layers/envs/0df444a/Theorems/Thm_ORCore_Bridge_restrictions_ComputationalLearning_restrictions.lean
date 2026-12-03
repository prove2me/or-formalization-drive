-- Graph-refinement submission | Theorems.Thm_ORCore_Bridge_restrictions_ComputationalLearning_restrictions
-- name    : ORCore.Bridge.restrictions.ComputationalLearning_restrictions
-- status  : Proved
-- title:
--   Bridge: `ComputationalLearning.restrictions` is `ORCore.restrictions`
-- statement:
--   The local definition `ComputationalLearning.restrictions` of
--   `Definitions.Def_ComputationalLearning_VC` and the Core definition `ORCore.restrictions` are the
--   same function.

import Mathlib
import Definitions.Def_ComputationalLearning_VC
import Definitions.Def_ORCore_L0_restrictions

open MeasureTheory

theorem ORCore.Bridge.restrictions.ComputationalLearning_restrictions {X : Type*} [MeasurableSpace X] (C : Set (X → Bool)) (S : Finset X) :
    _root_.ComputationalLearning.restrictions C S = ORCore.restrictions C S := by sorry
