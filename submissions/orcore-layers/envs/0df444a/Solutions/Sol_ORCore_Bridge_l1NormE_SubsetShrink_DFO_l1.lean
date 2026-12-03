-- Prove2me | solution 1 for ORCore.Bridge.l1NormE.SubsetShrink_DFO_l1

import Mathlib
import Definitions.Def_SubsetShrink_DFO_Model
import Definitions.Def_ORCore_L0_l1NormE

theorem solution {p : ℕ} (β : _root_.SubsetShrink.DFO.E p) :
    _root_.SubsetShrink.DFO.l1 β = ORCore.l1NormE β :=
  rfl
