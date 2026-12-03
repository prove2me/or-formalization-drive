-- Prove2me | solution 1 for ORCore.Bridge.fiber.RossSolandGAP_Bound_Jset

import Mathlib
import Definitions.Def_RossSolandGAP_Bound_Model
import Definitions.Def_ORCore_L0_fiber

open Finset

theorem solution {m n : ℕ} (a : Fin n → Fin m) (i : Fin m) :
    _root_.RossSolandGAP.Bound.Jset a i = ORCore.fiber a i :=
  rfl
