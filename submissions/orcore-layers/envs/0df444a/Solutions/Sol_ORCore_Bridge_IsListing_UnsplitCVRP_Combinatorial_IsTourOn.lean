-- Prove2me | solution 1 for ORCore.Bridge.IsListing.UnsplitCVRP_Combinatorial_IsTourOn

import Mathlib
import Definitions.Def_UnsplitCVRP_Combinatorial_Setting
import Definitions.Def_ORCore_L0_IsListing

theorem solution {n : ℕ} (S : Finset (Fin (n + 1))) (A : List (Fin (n + 1))) :
    _root_.UnsplitCVRP.Combinatorial.IsTourOn S A ↔ ORCore.IsListing S A :=
  Iff.rfl
