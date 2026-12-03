-- Prove2me | solution 1 for ORCore.Bridge.fiber.LocalSearchFL_MultiSwap_nbhd

import Mathlib
import Definitions.Def_LocalSearchFL_MultiSwap_capture
import Definitions.Def_ORCore_L0_fiber

theorem solution {Cl Fa : Type} [Fintype Cl] [DecidableEq Cl] [DecidableEq Fa] (σ : Cl → Fa) (a : Fa) :
    _root_.LocalSearchFL.MultiSwap.nbhd σ a = ORCore.fiber σ a :=
  rfl
