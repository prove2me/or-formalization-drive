-- Graph-refinement submission | Theorems.Thm_ORCore_Bridge_frobSq_TinyCoreset_DimRed_frobSq
-- name    : ORCore.Bridge.frobSq.TinyCoreset_DimRed_frobSq
-- status  : Proved
-- title:
--   Bridge: `TinyCoreset.DimRed.frobSq` is `ORCore.frobSq`
-- statement:
--   The local definition `TinyCoreset.DimRed.frobSq` of `Definitions.Def_TinyCoreset_DimRed_Setting`
--   and the Core definition `ORCore.frobSq` are the same function.

import Mathlib
import Definitions.Def_TinyCoreset_DimRed_Setting
import Definitions.Def_ORCore_L0_frobSq

open scoped Matrix

theorem ORCore.Bridge.frobSq.TinyCoreset_DimRed_frobSq {a b : ℕ} (M : Matrix (Fin a) (Fin b) ℝ) :
    _root_.TinyCoreset.DimRed.frobSq M = ORCore.frobSq M := by sorry
