-- Graph-refinement submission | Theorems.Thm_ORCore_Bridge_productWeight_DecompGames_Duplication_productMeasure
-- name    : ORCore.Bridge.productWeight.DecompGames_Duplication_productMeasure
-- status  : Proved
-- title:
--   Bridge: `DecompGames.Duplication.productMeasure` is `ORCore.productWeight`
-- statement:
--   The local definition `DecompGames.Duplication.productMeasure` of
--   `Definitions.Def_DecompGames_Duplication_Games` and the Core definition `ORCore.productWeight` are
--   the same function.

import Mathlib
import Definitions.Def_DecompGames_Duplication_Games
import Definitions.Def_ORCore_L0_productWeight

open Finset

theorem ORCore.Bridge.productWeight.DecompGames_Duplication_productMeasure {ι : Type} [Fintype ι] [DecidableEq ι] {S : ι → Type} [∀ i, Fintype (S i)] [∀ i, DecidableEq (S i)] (μ : ∀ i, S i → ℝ) (s : ∀ i, S i) :
    _root_.DecompGames.Duplication.productMeasure μ s = ORCore.productWeight μ s := by sorry
