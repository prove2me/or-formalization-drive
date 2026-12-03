-- Prove2me | solution 1 for ORCore.Bridge.IsProperFn.NonconvexSplitting_ProxGrad_IsProperFn

import Mathlib
import Definitions.Def_NonconvexSplitting_ProxGrad_StandingAssumptions
import Definitions.Def_ORCore_L0_IsProperFn

theorem solution {X : Type*} (f : X → EReal) :
    _root_.NonconvexSplitting.ProxGrad.IsProperFn f ↔ ORCore.IsProperFn f :=
  Iff.rfl
