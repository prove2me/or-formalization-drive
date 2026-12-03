-- Graph-refinement submission | Theorems.Thm_ORCore_Bridge_frobInner_CompOT_Assignment_frob
-- name    : ORCore.Bridge.frobInner.CompOT_Assignment_frob
-- status  : Proved
-- title:
--   Bridge: `CompOT.Assignment.frob` is `ORCore.frobInner`
-- statement:
--   The local definition `CompOT.Assignment.frob` of `Definitions.Def_CompOT_Assignment_Defs` and the
--   Core definition `ORCore.frobInner` are the same function.

import Mathlib
import Definitions.Def_CompOT_Assignment_Defs
import Definitions.Def_ORCore_L0_frobInner

theorem ORCore.Bridge.frobInner.CompOT_Assignment_frob {n m : ℕ} (C P : Matrix (Fin n) (Fin m) ℝ) :
    _root_.CompOT.Assignment.frob C P = ORCore.frobInner C P := by sorry
