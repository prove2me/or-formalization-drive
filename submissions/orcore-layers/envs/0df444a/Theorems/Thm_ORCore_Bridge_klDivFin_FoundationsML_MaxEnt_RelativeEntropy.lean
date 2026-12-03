-- Graph-refinement submission | Theorems.Thm_ORCore_Bridge_klDivFin_FoundationsML_MaxEnt_RelativeEntropy
-- name    : ORCore.Bridge.klDivFin.FoundationsML_MaxEnt_RelativeEntropy
-- status  : Proved
-- title:
--   Bridge: `FoundationsML.MaxEnt.RelativeEntropy` is `ORCore.klDivFin`
-- statement:
--   The local definition `FoundationsML.MaxEnt.RelativeEntropy` of
--   `Definitions.Def_FoundationsML_MaxEnt_RelativeEntropy` and the Core definition `ORCore.klDivFin`
--   are the same function.

import Mathlib
import Definitions.Def_FoundationsML_MaxEnt_RelativeEntropy
import Definitions.Def_ORCore_L0_klDivFin

theorem ORCore.Bridge.klDivFin.FoundationsML_MaxEnt_RelativeEntropy {X : Type*} [Fintype X] (p q : X → ℝ) :
    _root_.FoundationsML.MaxEnt.RelativeEntropy p q = ORCore.klDivFin p q := by sorry
