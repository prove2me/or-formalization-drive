-- Prove2me | solution 1 for ORCore.Bridge.frobInner.WainwrightHDS_NucNorm_traceInner

import Mathlib
import Definitions.Def_WainwrightHDS_NucNorm_traceInner
import Definitions.Def_ORCore_L0_frobInner

theorem solution {d₁ d₂ : ℕ} (A B : Matrix (Fin d₁) (Fin d₂) ℝ) :
    _root_.WainwrightHDS.NucNorm.traceInner A B = ORCore.frobInner A B :=
  rfl
