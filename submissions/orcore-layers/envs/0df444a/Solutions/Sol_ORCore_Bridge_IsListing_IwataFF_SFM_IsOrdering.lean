-- Prove2me | solution 1 for ORCore.Bridge.IsListing.IwataFF_SFM_IsOrdering

import Mathlib
import Definitions.Def_IwataFF_SFM_Basic
import Definitions.Def_ORCore_L0_IsListing

theorem solution {α : Type} (V : Finset α) (L : List α) :
    _root_.IwataFF.SFM.IsOrdering V L ↔ ORCore.IsListing V L :=
  Iff.rfl
