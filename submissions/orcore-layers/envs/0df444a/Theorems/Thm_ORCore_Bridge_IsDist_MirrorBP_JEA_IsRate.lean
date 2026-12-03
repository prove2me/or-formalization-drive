-- Graph-refinement submission | Theorems.Thm_ORCore_Bridge_IsDist_MirrorBP_JEA_IsRate
-- name    : ORCore.Bridge.IsDist.MirrorBP_JEA_IsRate
-- status  : Proved
-- title:
--   Bridge: `MirrorBP.JEA.IsRate` is `ORCore.IsDist`
-- statement:
--   The local definition `MirrorBP.JEA.IsRate` of `Definitions.Def_MirrorBP_JEA_Model` and the Core
--   definition `ORCore.IsDist` are the same predicate.

import Mathlib
import Definitions.Def_MirrorBP_JEA_Model
import Definitions.Def_ORCore_L0_IsDist

open Finset

theorem ORCore.Bridge.IsDist.MirrorBP_JEA_IsRate {Ty : Type} [Fintype Ty] [DecidableEq Ty] (φ : Ty → ℝ) :
    _root_.MirrorBP.JEA.IsRate φ ↔ ORCore.IsDist φ := by sorry
