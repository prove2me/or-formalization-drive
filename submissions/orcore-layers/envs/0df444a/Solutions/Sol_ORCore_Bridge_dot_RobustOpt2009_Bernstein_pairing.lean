-- Prove2me | solution 1 for ORCore.Bridge.dot.RobustOpt2009_Bernstein_pairing

import Mathlib
import Definitions.Def_RobustOpt2009_Bernstein_Setup
import Definitions.Def_ORCore_L0_dot

open MeasureTheory Set Filter Topology
open scoped BigOperators

theorem solution {n : ℕ} (x y : _root_.RobustOpt2009.Bernstein.Space n) :
    _root_.RobustOpt2009.Bernstein.pairing x y = ORCore.dot x y :=
  rfl
