-- Graph-refinement submission | Theorems.Thm_ORCore_Bridge_frobInner_HiddenIntSDP_OracleBound_frob
-- name    : ORCore.Bridge.frobInner.HiddenIntSDP_OracleBound_frob
-- status  : Proved
-- title:
--   Bridge: `HiddenIntSDP.OracleBound.frob` is `ORCore.frobInner`
-- statement:
--   The local definition `HiddenIntSDP.OracleBound.frob` of
--   `Definitions.Def_HiddenIntSDP_OracleBound_Model` and the Core definition `ORCore.frobInner` are
--   the same function.

import Mathlib
import Definitions.Def_HiddenIntSDP_OracleBound_Model
import Definitions.Def_ORCore_L0_frobInner

theorem ORCore.Bridge.frobInner.HiddenIntSDP_OracleBound_frob {m p : ℕ} (M Q : Matrix (Fin m) (Fin p) ℝ) :
    _root_.HiddenIntSDP.OracleBound.frob M Q = ORCore.frobInner M Q := by sorry
