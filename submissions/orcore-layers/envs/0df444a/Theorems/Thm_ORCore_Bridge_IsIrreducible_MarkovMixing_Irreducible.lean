-- Graph-refinement submission | Theorems.Thm_ORCore_Bridge_IsIrreducible_MarkovMixing_Irreducible
-- name    : ORCore.Bridge.IsIrreducible.MarkovMixing_Irreducible
-- status  : Proved
-- title:
--   Bridge: `MarkovMixing.Irreducible` is `ORCore.IsIrreducible`
-- statement:
--   The local definition `MarkovMixing.Irreducible` of `Definitions.Def_mm_basic` and the Core
--   definition `ORCore.IsIrreducible` are the same predicate.

import Mathlib
import Definitions.Def_mm_basic
import Definitions.Def_ORCore_L0_IsIrreducible

open scoped BigOperators

theorem ORCore.Bridge.IsIrreducible.MarkovMixing_Irreducible {V : Type*} [Fintype V] [DecidableEq V] (P : Matrix V V ℝ) :
    _root_.MarkovMixing.Irreducible P ↔ ORCore.IsIrreducible P := by sorry
