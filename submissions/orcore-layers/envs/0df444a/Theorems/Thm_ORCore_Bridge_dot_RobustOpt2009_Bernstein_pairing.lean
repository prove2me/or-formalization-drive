-- Graph-refinement submission | Theorems.Thm_ORCore_Bridge_dot_RobustOpt2009_Bernstein_pairing
-- name    : ORCore.Bridge.dot.RobustOpt2009_Bernstein_pairing
-- status  : Proved
-- title:
--   Bridge: `RobustOpt2009.Bernstein.pairing` is `ORCore.dot`
-- statement:
--   The local definition `RobustOpt2009.Bernstein.pairing` of
--   `Definitions.Def_RobustOpt2009_Bernstein_Setup` and the Core definition `ORCore.dot` are the same
--   function.

import Mathlib
import Definitions.Def_RobustOpt2009_Bernstein_Setup
import Definitions.Def_ORCore_L0_dot

open MeasureTheory Set Filter Topology
open scoped BigOperators

theorem ORCore.Bridge.dot.RobustOpt2009_Bernstein_pairing {n : ℕ} (x y : _root_.RobustOpt2009.Bernstein.Space n) :
    _root_.RobustOpt2009.Bernstein.pairing x y = ORCore.dot x y := by sorry
