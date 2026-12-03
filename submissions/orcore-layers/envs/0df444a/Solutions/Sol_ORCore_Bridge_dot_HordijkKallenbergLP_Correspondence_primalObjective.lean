-- Prove2me | solution 1 for ORCore.Bridge.dot.HordijkKallenbergLP_Correspondence_primalObjective

import Mathlib
import Definitions.Def_HordijkKallenbergLP_Correspondence_Model
import Definitions.Def_ORCore_L0_dot

theorem solution {S : Type*} [Fintype S] [DecidableEq S] (β φ : S → ℝ) :
    _root_.HordijkKallenbergLP.Correspondence.primalObjective β φ = ORCore.dot β φ :=
  rfl
