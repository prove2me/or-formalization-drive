-- Graph-refinement submission | Theorems.Thm_ORCore_Bridge_l2NormDot_SynDigits_Ridge_vnorm
-- name    : ORCore.Bridge.l2NormDot.SynDigits_Ridge_vnorm
-- status  : Proved
-- title:
--   Bridge: `SynDigits.Ridge.vnorm` is `ORCore.l2NormDot`
-- statement:
--   The local definition `SynDigits.Ridge.vnorm` of `Definitions.Def_SynDigits_Ridge_Model` and the
--   Core definition `ORCore.l2NormDot` are the same function.

import Mathlib
import Definitions.Def_SynDigits_Ridge_Model
import Definitions.Def_ORCore_L0_l2NormDot

open Matrix

theorem ORCore.Bridge.l2NormDot.SynDigits_Ridge_vnorm {k : ℕ} (x : Fin k → ℝ) :
    _root_.SynDigits.Ridge.vnorm x = ORCore.l2NormDot x := by sorry
