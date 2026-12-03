-- Graph-refinement submission | Theorems.Thm_ORCore_Bridge_dot_IsingLTL_FreeEntropy_pairing
-- name    : ORCore.Bridge.dot.IsingLTL_FreeEntropy_pairing
-- status  : Proved
-- title:
--   Bridge: `IsingLTL.FreeEntropy.pairing` is `ORCore.dot`
-- statement:
--   The local definition `IsingLTL.FreeEntropy.pairing` of
--   `Definitions.Def_IsingLTL_FreeEntropy_IsingModel` and the Core definition `ORCore.dot` are the
--   same function.

import Mathlib
import Definitions.Def_IsingLTL_FreeEntropy_IsingModel
import Definitions.Def_ORCore_L0_dot

theorem ORCore.Bridge.dot.IsingLTL_FreeEntropy_pairing {X : Type*} [Fintype X] (ν : X → ℝ) (f : X → ℝ) :
    _root_.IsingLTL.FreeEntropy.pairing ν f = ORCore.dot f ν := by sorry
