-- Prove2me | solution 1 for ORCore.Bridge.pointMass.BlottoLP_Flow_pureMixed

import Mathlib
import Definitions.Def_BlottoLP_Flow_ZeroSum
import Definitions.Def_ORCore_L0_pointMass

open Finset

theorem solution {α : Type*} [DecidableEq α] (a : α) :
    _root_.BlottoLP.Flow.pureMixed a = ORCore.pointMass a :=
  rfl
