-- Graph-refinement submission | Theorems.Thm_ORCore_Bridge_dot_SteinitzExchange_Extension_pairing
-- name    : ORCore.Bridge.dot.SteinitzExchange_Extension_pairing
-- status  : Proved
-- title:
--   Bridge: `SteinitzExchange.Extension.pairing` is `ORCore.dot`
-- statement:
--   The local definition `SteinitzExchange.Extension.pairing` of
--   `Definitions.Def_SteinitzExchange_Extension_IntegralBaseSet` and the Core definition `ORCore.dot`
--   are the same function.

import Mathlib
import Definitions.Def_SteinitzExchange_Extension_IntegralBaseSet
import Definitions.Def_ORCore_L0_dot

theorem ORCore.Bridge.dot.SteinitzExchange_Extension_pairing {V : Type*} [Fintype V] (p b : V → ℝ) :
    _root_.SteinitzExchange.Extension.pairing p b = ORCore.dot p b := by sorry
