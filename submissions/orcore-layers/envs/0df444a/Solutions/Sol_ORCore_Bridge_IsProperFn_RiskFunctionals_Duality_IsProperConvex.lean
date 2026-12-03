-- Prove2me | solution 1 for ORCore.Bridge.IsProperFn.RiskFunctionals_Duality_IsProperConvex

import Mathlib
import Definitions.Def_RiskFunctionals_Duality_Conjugates
import Definitions.Def_ORCore_L0_IsProperFn

open MeasureTheory

theorem solution {Y : Type*} (h : Y → EReal) :
    _root_.RiskFunctionals.Duality.IsProperConvex h ↔ ORCore.IsProperFn h :=
  Iff.rfl
