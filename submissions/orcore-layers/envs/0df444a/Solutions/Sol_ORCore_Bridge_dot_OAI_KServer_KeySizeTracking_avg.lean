-- Prove2me | solution 1 for ORCore.Bridge.dot.OAI_KServer_KeySizeTracking_avg

import Mathlib
import Definitions.Def_OAIQ17Ks000
import Definitions.Def_ORCore_L0_dot

open scoped BigOperators
open Set Finset

theorem solution {Ω : Type} [Fintype Ω] (w : Ω → ℝ) (f : Ω → ℝ) :
    _root_.OAI.KServer.KeySizeTracking.avg w f = ORCore.dot w f :=
  rfl
