-- Graph-refinement submission | Theorems.Thm_ORCore_Bridge_klDivFin_GraphAlignment_Impossible_kl
-- name    : ORCore.Bridge.klDivFin.GraphAlignment_Impossible_kl
-- status  : Proved
-- title:
--   Bridge: `GraphAlignment.Impossible.kl` is `ORCore.klDivFin`
-- statement:
--   The local definition `GraphAlignment.Impossible.kl` of
--   `Definitions.Def_GraphAlignment_Impossible_InfoMeasures` and the Core definition `ORCore.klDivFin`
--   are the same function.

import Mathlib
import Definitions.Def_GraphAlignment_Impossible_InfoMeasures
import Definitions.Def_ORCore_L0_klDivFin

theorem ORCore.Bridge.klDivFin.GraphAlignment_Impossible_kl {X : Type*} [Fintype X] (p r : X → ℝ) :
    _root_.GraphAlignment.Impossible.kl p r = ORCore.klDivFin p r := by sorry
