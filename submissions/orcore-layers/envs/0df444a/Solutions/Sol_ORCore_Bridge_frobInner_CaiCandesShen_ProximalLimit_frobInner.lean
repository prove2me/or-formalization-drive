-- Prove2me | solution 1 for ORCore.Bridge.frobInner.CaiCandesShen_ProximalLimit_frobInner

import Mathlib
import Definitions.Def_CaiCandesShen_ProximalLimit_Basic
import Definitions.Def_ORCore_L0_frobInner

open Matrix

theorem solution {n₁ n₂ : ℕ} (X Y : _root_.CaiCandesShen.ProximalLimit.Mat n₁ n₂) :
    _root_.CaiCandesShen.ProximalLimit.frobInner X Y = ORCore.frobInner X Y :=
  rfl
