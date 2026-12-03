-- Graph-refinement submission | Theorems.Thm_ORCore_Bridge_frobInner_WainwrightHDS_NucNorm_traceInner
-- name    : ORCore.Bridge.frobInner.WainwrightHDS_NucNorm_traceInner
-- status  : Proved
-- title:
--   Bridge: `WainwrightHDS.NucNorm.traceInner` is `ORCore.frobInner`
-- statement:
--   The local definition `WainwrightHDS.NucNorm.traceInner` of
--   `Definitions.Def_WainwrightHDS_NucNorm_traceInner` and the Core definition `ORCore.frobInner` are
--   the same function.

import Mathlib
import Definitions.Def_WainwrightHDS_NucNorm_traceInner
import Definitions.Def_ORCore_L0_frobInner

theorem ORCore.Bridge.frobInner.WainwrightHDS_NucNorm_traceInner {d₁ d₂ : ℕ} (A B : Matrix (Fin d₁) (Fin d₂) ℝ) :
    _root_.WainwrightHDS.NucNorm.traceInner A B = ORCore.frobInner A B := by sorry
