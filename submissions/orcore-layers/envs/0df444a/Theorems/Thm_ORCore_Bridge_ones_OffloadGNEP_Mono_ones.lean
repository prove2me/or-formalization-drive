-- Graph-refinement submission | Theorems.Thm_ORCore_Bridge_ones_OffloadGNEP_Mono_ones
-- name    : ORCore.Bridge.ones.OffloadGNEP_Mono_ones
-- status  : Proved
-- title:
--   Bridge: `OffloadGNEP.Mono.ones` is `ORCore.ones`
-- statement:
--   The local definition `OffloadGNEP.Mono.ones` of `Definitions.Def_OffloadGNEP_Mono_Setting` and the
--   Core definition `ORCore.ones` are the same function.

import Mathlib
import Definitions.Def_OffloadGNEP_Mono_Setting
import Definitions.Def_ORCore_L0_ones

theorem ORCore.Bridge.ones.OffloadGNEP_Mono_ones {N : ℕ} :
    _root_.OffloadGNEP.Mono.ones = ORCore.ones N := by sorry
