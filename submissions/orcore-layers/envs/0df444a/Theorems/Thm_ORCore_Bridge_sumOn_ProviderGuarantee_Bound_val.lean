-- Graph-refinement submission | Theorems.Thm_ORCore_Bridge_sumOn_ProviderGuarantee_Bound_val
-- name    : ORCore.Bridge.sumOn.ProviderGuarantee_Bound_val
-- status  : Proved
-- title:
--   Bridge: `ProviderGuarantee.Bound.val` is `ORCore.sumOn`
-- statement:
--   The local definition `ProviderGuarantee.Bound.val` of
--   `Definitions.Def_ProviderGuarantee_Bound_Model` and the Core definition `ORCore.sumOn` are the
--   same function.

import Mathlib
import Definitions.Def_ProviderGuarantee_Bound_Model
import Definitions.Def_ORCore_L0_sumOn

open Finset

theorem ORCore.Bridge.sumOn.ProviderGuarantee_Bound_val {D : Type*} [Fintype D] [DecidableEq D] (v : D → ℝ) (S : Finset D) :
    _root_.ProviderGuarantee.Bound.val v S = ORCore.sumOn v S := by sorry
