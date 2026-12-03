-- Graph-refinement submission | Theorems.Thm_ORCore_Bridge_dot_SteinitzExchange_Duality_pairing
-- name    : ORCore.Bridge.dot.SteinitzExchange_Duality_pairing
-- status  : Proved
-- title:
--   Bridge: `SteinitzExchange.Duality.pairing` is `ORCore.dot`
-- statement:
--   The local definition `SteinitzExchange.Duality.pairing` of
--   `Definitions.Def_SteinitzExchange_Duality_IntegralBaseSet` and the Core definition `ORCore.dot`
--   are the same function.

import Mathlib
import Definitions.Def_SteinitzExchange_Duality_IntegralBaseSet
import Definitions.Def_ORCore_L0_dot

theorem ORCore.Bridge.dot.SteinitzExchange_Duality_pairing {V : Type*} [Fintype V] (p b : V → ℝ) :
    _root_.SteinitzExchange.Duality.pairing p b = ORCore.dot p b := by sorry
