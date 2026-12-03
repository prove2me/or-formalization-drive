-- Prove2me | solution 1 for ORCore.Bridge.frobInner.CaiCandesShen_Convergence_frobInner

import Mathlib
import Definitions.Def_CaiCandesShen_Convergence_Basic
import Definitions.Def_ORCore_L0_frobInner

open Matrix

theorem solution {n₁ n₂ : ℕ} (X Y : _root_.CaiCandesShen.Convergence.Mat n₁ n₂) :
    _root_.CaiCandesShen.Convergence.frobInner X Y = ORCore.frobInner X Y :=
  rfl
