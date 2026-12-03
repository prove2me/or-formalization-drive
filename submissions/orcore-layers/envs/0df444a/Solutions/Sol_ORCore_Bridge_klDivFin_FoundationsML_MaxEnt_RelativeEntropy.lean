-- Prove2me | solution 1 for ORCore.Bridge.klDivFin.FoundationsML_MaxEnt_RelativeEntropy

import Mathlib
import Definitions.Def_FoundationsML_MaxEnt_RelativeEntropy
import Definitions.Def_ORCore_L0_klDivFin

theorem solution {X : Type*} [Fintype X] (p q : X → ℝ) :
    _root_.FoundationsML.MaxEnt.RelativeEntropy p q = ORCore.klDivFin p q :=
  rfl
