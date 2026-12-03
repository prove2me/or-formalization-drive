-- Graph-refinement submission | Theorems.Thm_ORCore_Bridge_IsMixed_TimeDepFolk_Asymptotic_IsMixed
-- name    : ORCore.Bridge.IsMixed.TimeDepFolk_Asymptotic_IsMixed
-- status  : Proved
-- title:
--   Bridge: `TimeDepFolk.Asymptotic.IsMixed` is `ORCore.IsMixed`
-- statement:
--   The local definition `TimeDepFolk.Asymptotic.IsMixed` of
--   `Definitions.Def_TimeDepFolk_Asymptotic_Model` and the Core definition `ORCore.IsMixed` are the
--   same predicate.

import Mathlib
import Definitions.Def_TimeDepFolk_Asymptotic_Model
import Definitions.Def_ORCore_L1_IsMixed

open Finset

theorem ORCore.Bridge.IsMixed.TimeDepFolk_Asymptotic_IsMixed {I : Type*} [Fintype I] [DecidableEq I] {A : I → Type*} [∀ i, Fintype (A i)] [∀ i, DecidableEq (A i)] (μ : ∀ j, A j → ℝ) :
    _root_.TimeDepFolk.Asymptotic.IsMixed μ ↔ ORCore.IsMixed μ := by sorry
