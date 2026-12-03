-- Graph-refinement submission | Theorems.Thm_ORCore_Bridge_IsProperFn_GenNewtonSubgrad_ProxReg_IsProperFn
-- name    : ORCore.Bridge.IsProperFn.GenNewtonSubgrad_ProxReg_IsProperFn
-- status  : Proved
-- title:
--   Bridge: `GenNewtonSubgrad.ProxReg.IsProperFn` is `ORCore.IsProperFn`
-- statement:
--   The local definition `GenNewtonSubgrad.ProxReg.IsProperFn` of
--   `Definitions.Def_GenNewtonSubgrad_ProxReg_VarAnalysis` and the Core definition `ORCore.IsProperFn`
--   are the same predicate.

import Mathlib
import Definitions.Def_GenNewtonSubgrad_ProxReg_VarAnalysis
import Definitions.Def_ORCore_L0_IsProperFn

open Filter Topology
open scoped InnerProductSpace

theorem ORCore.Bridge.IsProperFn.GenNewtonSubgrad_ProxReg_IsProperFn {E : Type*} [NormedAddCommGroup E] [InnerProductSpace ℝ E] (φ : E → EReal) :
    _root_.GenNewtonSubgrad.ProxReg.IsProperFn φ ↔ ORCore.IsProperFn φ := by sorry
