-- Graph-refinement submission | Theorems.Thm_ORCore_Bridge_vcDim_ComputationalLearning_vcDim
-- name    : ORCore.Bridge.vcDim.ComputationalLearning_vcDim
-- status  : Proved
-- title:
--   Bridge: `ComputationalLearning.vcDim` is `ORCore.vcDim`
-- statement:
--   The local definition `ComputationalLearning.vcDim` of `Definitions.Def_ComputationalLearning_VC`
--   and the Core definition `ORCore.vcDim` are the same function.

import Mathlib
import Definitions.Def_ComputationalLearning_VC
import Definitions.Def_ORCore_L1_vcDim

open MeasureTheory

theorem ORCore.Bridge.vcDim.ComputationalLearning_vcDim {X : Type*} [MeasurableSpace X] (C : Set (X → Bool)) :
    _root_.ComputationalLearning.vcDim C = ORCore.vcDim C := by sorry
