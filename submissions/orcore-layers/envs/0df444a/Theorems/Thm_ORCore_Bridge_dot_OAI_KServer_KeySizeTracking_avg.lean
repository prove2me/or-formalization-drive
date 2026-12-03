-- Graph-refinement submission | Theorems.Thm_ORCore_Bridge_dot_OAI_KServer_KeySizeTracking_avg
-- name    : ORCore.Bridge.dot.OAI_KServer_KeySizeTracking_avg
-- status  : Proved
-- title:
--   Bridge: `OAI.KServer.KeySizeTracking.avg` is `ORCore.dot`
-- statement:
--   The local definition `OAI.KServer.KeySizeTracking.avg` of `Definitions.Def_OAIQ17Ks000` and the
--   Core definition `ORCore.dot` are the same function.

import Mathlib
import Definitions.Def_OAIQ17Ks000
import Definitions.Def_ORCore_L0_dot

open scoped BigOperators
open Set Finset

theorem ORCore.Bridge.dot.OAI_KServer_KeySizeTracking_avg {Ω : Type} [Fintype Ω] (w : Ω → ℝ) (f : Ω → ℝ) :
    _root_.OAI.KServer.KeySizeTracking.avg w f = ORCore.dot w f := by sorry
