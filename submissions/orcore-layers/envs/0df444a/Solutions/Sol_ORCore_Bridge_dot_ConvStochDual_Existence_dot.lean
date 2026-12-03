-- Prove2me | solution 1 for ORCore.Bridge.dot.ConvStochDual_Existence_dot

import Mathlib
import Definitions.Def_ConvStochDual_Existence_Setting
import Definitions.Def_ORCore_L0_dot

open MeasureTheory Filter
open scoped BigOperators Classical

theorem solution {k : ℕ} (a b : Fin k → ℝ) :
    _root_.ConvStochDual.Existence.dot a b = ORCore.dot a b :=
  rfl
