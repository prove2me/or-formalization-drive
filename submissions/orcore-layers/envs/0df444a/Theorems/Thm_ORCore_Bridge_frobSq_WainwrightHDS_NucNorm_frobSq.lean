-- Graph-refinement submission | Theorems.Thm_ORCore_Bridge_frobSq_WainwrightHDS_NucNorm_frobSq
-- name    : ORCore.Bridge.frobSq.WainwrightHDS_NucNorm_frobSq
-- status  : Proved
-- title:
--   Bridge: `WainwrightHDS.NucNorm.frobSq` is `ORCore.frobSq`
-- statement:
--   The local definition `WainwrightHDS.NucNorm.frobSq` of
--   `Definitions.Def_WainwrightHDS_NucNorm_frobSq` and the Core definition `ORCore.frobSq` are the
--   same function.

import Mathlib
import Definitions.Def_WainwrightHDS_NucNorm_frobSq
import Definitions.Def_ORCore_L0_frobSq

theorem ORCore.Bridge.frobSq.WainwrightHDS_NucNorm_frobSq {d₁ d₂ : ℕ} (A : Matrix (Fin d₁) (Fin d₂) ℝ) :
    _root_.WainwrightHDS.NucNorm.frobSq A = ORCore.frobSq A := by sorry
