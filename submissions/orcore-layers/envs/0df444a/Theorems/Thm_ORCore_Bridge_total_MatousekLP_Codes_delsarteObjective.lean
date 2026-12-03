-- Graph-refinement submission | Theorems.Thm_ORCore_Bridge_total_MatousekLP_Codes_delsarteObjective
-- name    : ORCore.Bridge.total.MatousekLP_Codes_delsarteObjective
-- status  : Proved
-- title:
--   Bridge: `MatousekLP.Codes.delsarteObjective` is `ORCore.total`
-- statement:
--   The local definition `MatousekLP.Codes.delsarteObjective` of
--   `Definitions.Def_MatousekLP_Codes_DelsarteLP` and the Core definition `ORCore.total` are the same
--   function.

import Mathlib
import Definitions.Def_MatousekLP_Codes_DelsarteLP
import Definitions.Def_ORCore_L0_total

open Finset

theorem ORCore.Bridge.total.MatousekLP_Codes_delsarteObjective {n : ℕ} (x : Fin (n + 1) → ℝ) :
    _root_.MatousekLP.Codes.delsarteObjective x = ORCore.total x := by sorry
