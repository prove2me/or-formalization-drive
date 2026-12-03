-- Prove2me | solution 1 for ORCore.Bridge.IsDist.OptimisticPSRL_Concentration_IsProbVec

import Mathlib
import Definitions.Def_OptimisticPSRL_Concentration_Setting
import Definitions.Def_ORCore_L0_IsDist

open MeasureTheory

theorem solution {S : ℕ} (p : Fin S → ℝ) :
    _root_.OptimisticPSRL.Concentration.IsProbVec p ↔ ORCore.IsDist p :=
  Iff.rfl
