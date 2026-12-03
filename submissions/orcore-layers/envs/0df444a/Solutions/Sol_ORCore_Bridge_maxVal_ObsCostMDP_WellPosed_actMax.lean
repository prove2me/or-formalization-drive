-- Prove2me | solution 1 for ORCore.Bridge.maxVal.ObsCostMDP_WellPosed_actMax

import Mathlib
import Definitions.Def_ObsCostMDP_WellPosed_QVI
import Definitions.Def_ORCore_L0_maxVal

theorem solution {A : Type*} [Fintype A] [Nonempty A] (w : A → ℝ) :
    _root_.ObsCostMDP.WellPosed.actMax w = ORCore.maxVal w :=
  rfl
