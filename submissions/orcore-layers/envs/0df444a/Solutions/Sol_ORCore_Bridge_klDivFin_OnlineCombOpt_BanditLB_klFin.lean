-- Prove2me | solution 1 for ORCore.Bridge.klDivFin.OnlineCombOpt_BanditLB_klFin

import Mathlib
import Definitions.Def_OnlineCombOpt_BanditLB_Games
import Definitions.Def_ORCore_L0_klDivFin

theorem solution {X : Type*} [Fintype X] (P Q : X → ℝ) :
    _root_.OnlineCombOpt.BanditLB.klFin P Q = ORCore.klDivFin P Q :=
  rfl
