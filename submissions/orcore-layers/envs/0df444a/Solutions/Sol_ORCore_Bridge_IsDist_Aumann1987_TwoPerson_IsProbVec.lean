-- Prove2me | solution 1 for ORCore.Bridge.IsDist.Aumann1987_TwoPerson_IsProbVec

import Mathlib
import Definitions.Def_Aumann1987_TwoPerson_Model
import Definitions.Def_ORCore_L0_IsDist

open Finset

theorem solution {Γ : Type*} [Fintype Γ] (μ : Γ → ℝ) :
    _root_.Aumann1987.TwoPerson.IsProbVec μ ↔ ORCore.IsDist μ :=
  Iff.rfl
