-- Prove2me | solution 1 for ORCore.Bridge.frobSq.WainwrightHDS_NucNorm_frobSq

import Mathlib
import Definitions.Def_WainwrightHDS_NucNorm_frobSq
import Definitions.Def_ORCore_L0_frobSq

theorem solution {d₁ d₂ : ℕ} (A : Matrix (Fin d₁) (Fin d₂) ℝ) :
    _root_.WainwrightHDS.NucNorm.frobSq A = ORCore.frobSq A :=
  rfl
