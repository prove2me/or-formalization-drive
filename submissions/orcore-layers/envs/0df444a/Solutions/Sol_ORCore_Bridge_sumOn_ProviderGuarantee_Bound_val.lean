-- Prove2me | solution 1 for ORCore.Bridge.sumOn.ProviderGuarantee_Bound_val

import Mathlib
import Definitions.Def_ProviderGuarantee_Bound_Model
import Definitions.Def_ORCore_L0_sumOn

open Finset

theorem solution {D : Type*} [Fintype D] [DecidableEq D] (v : D → ℝ) (S : Finset D) :
    _root_.ProviderGuarantee.Bound.val v S = ORCore.sumOn v S :=
  rfl
