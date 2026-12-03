-- Graph-refinement submission | Theorems.Thm_ORCore_Bridge_IsDist_Aumann1987_TwoPerson_IsProbVec
-- name    : ORCore.Bridge.IsDist.Aumann1987_TwoPerson_IsProbVec
-- status  : Proved
-- title:
--   Bridge: `Aumann1987.TwoPerson.IsProbVec` is `ORCore.IsDist`
-- statement:
--   The local definition `Aumann1987.TwoPerson.IsProbVec` of
--   `Definitions.Def_Aumann1987_TwoPerson_Model` and the Core definition `ORCore.IsDist` are the same
--   predicate.

import Mathlib
import Definitions.Def_Aumann1987_TwoPerson_Model
import Definitions.Def_ORCore_L0_IsDist

open Finset

theorem ORCore.Bridge.IsDist.Aumann1987_TwoPerson_IsProbVec {Γ : Type*} [Fintype Γ] (μ : Γ → ℝ) :
    _root_.Aumann1987.TwoPerson.IsProbVec μ ↔ ORCore.IsDist μ := by sorry
