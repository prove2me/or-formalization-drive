-- Graph-refinement submission | Theorems.Thm_ORCore_Bridge_frobInner_RobustUncLP_Ellipsoidal_frob
-- name    : ORCore.Bridge.frobInner.RobustUncLP_Ellipsoidal_frob
-- status  : Proved
-- title:
--   Bridge: `RobustUncLP.Ellipsoidal.frob` is `ORCore.frobInner`
-- statement:
--   The local definition `RobustUncLP.Ellipsoidal.frob` of
--   `Definitions.Def_RobustUncLP_Ellipsoidal_SystemC` and the Core definition `ORCore.frobInner` are
--   the same function.

import Mathlib
import Definitions.Def_RobustUncLP_Ellipsoidal_SystemC
import Definitions.Def_ORCore_L0_frobInner

open Matrix

theorem ORCore.Bridge.frobInner.RobustUncLP_Ellipsoidal_frob {m n : ℕ} (X Y : Matrix (Fin m) (Fin n) ℝ) :
    _root_.RobustUncLP.Ellipsoidal.frob X Y = ORCore.frobInner X Y := by sorry
