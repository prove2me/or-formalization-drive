-- Prove2me | solution 1 for ORCore.Bridge.frobInner.RossSolandGAP_Bound_cost

import Mathlib
import Definitions.Def_RossSolandGAP_Bound_Model
import Definitions.Def_ORCore_L0_frobInner

open Finset

theorem solution {m n : ℕ} (c x : Fin m → Fin n → ℝ) :
    _root_.RossSolandGAP.Bound.cost c x = ORCore.frobInner c x :=
  rfl
