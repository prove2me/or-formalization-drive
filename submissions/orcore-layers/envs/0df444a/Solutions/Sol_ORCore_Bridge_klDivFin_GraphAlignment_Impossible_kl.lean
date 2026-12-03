-- Prove2me | solution 1 for ORCore.Bridge.klDivFin.GraphAlignment_Impossible_kl

import Mathlib
import Definitions.Def_GraphAlignment_Impossible_InfoMeasures
import Definitions.Def_ORCore_L0_klDivFin

theorem solution {X : Type*} [Fintype X] (p r : X → ℝ) :
    _root_.GraphAlignment.Impossible.kl p r = ORCore.klDivFin p r :=
  rfl
