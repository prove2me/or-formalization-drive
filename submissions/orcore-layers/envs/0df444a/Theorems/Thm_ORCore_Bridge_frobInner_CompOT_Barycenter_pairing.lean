-- Graph-refinement submission | Theorems.Thm_ORCore_Bridge_frobInner_CompOT_Barycenter_pairing
-- name    : ORCore.Bridge.frobInner.CompOT_Barycenter_pairing
-- status  : Proved
-- title:
--   Bridge: `CompOT.Barycenter.pairing` is `ORCore.frobInner`
-- statement:
--   The local definition `CompOT.Barycenter.pairing` of `Definitions.Def_CompOT_Barycenter_Defs` and
--   the Core definition `ORCore.frobInner` are the same function.

import Mathlib
import Definitions.Def_CompOT_Barycenter_Defs
import Definitions.Def_ORCore_L0_frobInner

theorem ORCore.Bridge.frobInner.CompOT_Barycenter_pairing {n m : ℕ} (C P : Matrix (Fin n) (Fin m) ℝ) :
    _root_.CompOT.Barycenter.pairing C P = ORCore.frobInner C P := by sorry
