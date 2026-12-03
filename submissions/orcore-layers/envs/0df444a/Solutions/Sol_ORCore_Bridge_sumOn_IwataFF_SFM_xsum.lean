-- Prove2me | solution 1 for ORCore.Bridge.sumOn.IwataFF_SFM_xsum

import Mathlib
import Definitions.Def_IwataFF_SFM_Basic
import Definitions.Def_ORCore_L0_sumOn

theorem solution {α : Type} (x : α → ℝ) (X : Finset α) :
    _root_.IwataFF.SFM.xsum x X = ORCore.sumOn x X :=
  rfl
