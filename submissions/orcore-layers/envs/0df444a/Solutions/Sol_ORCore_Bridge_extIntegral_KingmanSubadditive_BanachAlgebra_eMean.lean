-- Prove2me | solution 1 for ORCore.Bridge.extIntegral.KingmanSubadditive_BanachAlgebra_eMean

import Mathlib
import Definitions.Def_KingmanSubadditive_BanachAlgebra_Process
import Definitions.Def_ORCore_L0_extIntegral

open MeasureTheory

theorem solution {Ω : Type*} [MeasurableSpace Ω] (P : Measure Ω) (f : Ω → EReal) :
    _root_.KingmanSubadditive.BanachAlgebra.eMean P f = ORCore.extIntegral P f :=
  rfl
