-- Prove2me | solution 1 for ORCore.Bridge.total.NAPPAL_KL_LOm

import Mathlib
import Definitions.Def_NAPPAL_KL_Setting
import Definitions.Def_ORCore_L0_total

open Filter Topology
open scoped InnerProductSpace

theorem solution {m : ℕ} (LOmj : Fin m → ℝ) :
    _root_.NAPPAL.KL.LOm LOmj = ORCore.total LOmj :=
  rfl
