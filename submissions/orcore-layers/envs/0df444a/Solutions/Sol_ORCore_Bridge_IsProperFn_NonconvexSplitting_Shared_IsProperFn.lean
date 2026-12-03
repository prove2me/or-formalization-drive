-- Prove2me | solution 1 for ORCore.Bridge.IsProperFn.NonconvexSplitting_Shared_IsProperFn

import Mathlib
import Definitions.Def_NonconvexSplitting_Shared_StandingAssumptions
import Definitions.Def_ORCore_L0_IsProperFn

theorem solution {X : Type*} (f : X → EReal) :
    _root_.NonconvexSplitting.Shared.IsProperFn f ↔ ORCore.IsProperFn f :=
  Iff.rfl
