-- Prove2me | solution 1 for ORCore.Bridge.frobSq.TinyCoreset_DimRed_frobSq

import Mathlib
import Definitions.Def_TinyCoreset_DimRed_Setting
import Definitions.Def_ORCore_L0_frobSq

open scoped Matrix

theorem solution {a b : ℕ} (M : Matrix (Fin a) (Fin b) ℝ) :
    _root_.TinyCoreset.DimRed.frobSq M = ORCore.frobSq M :=
  rfl
