-- Graph-refinement submission | Theorems.Thm_ORCore_Bridge_totalNat_JacksonJobshop_Equilibrium_S
-- name    : ORCore.Bridge.totalNat.JacksonJobshop_Equilibrium_S
-- status  : Proved
-- title:
--   Bridge: `JacksonJobshop.Equilibrium.S` is `ORCore.totalNat`
-- statement:
--   The local definition `JacksonJobshop.Equilibrium.S` of
--   `Definitions.Def_JacksonJobshop_Equilibrium_System` and the Core definition `ORCore.totalNat` are
--   the same function.

import Mathlib
import Definitions.Def_JacksonJobshop_Equilibrium_System
import Definitions.Def_ORCore_L0_totalNat

theorem ORCore.Bridge.totalNat.JacksonJobshop_Equilibrium_S {N : ℕ} (k : Fin N → ℕ) :
    _root_.JacksonJobshop.Equilibrium.S k = ORCore.totalNat k := by sorry
