-- Prove2me | solution 1 for ORCore.Bridge.extIntegral.NondomArb_Superhedge_extExp

import Mathlib
import Definitions.Def_NondomArb_Superhedge_Basic
import Definitions.Def_ORCore_L0_extIntegral

open MeasureTheory

theorem solution {Ω : Type*} [MeasurableSpace Ω] (P : Measure Ω) (f : Ω → EReal) :
    _root_.NondomArb.Superhedge.extExp P f = ORCore.extIntegral P f :=
  rfl
