-- Prove2me | solution 1 for ORCore.Bridge.dot.BanKeskin_KnownSparsity_dot

import Mathlib
import Definitions.Def_BanKeskin_KnownSparsity_Model
import Definitions.Def_ORCore_L0_dot

open MeasureTheory ProbabilityTheory
open scoped BigOperators ENNReal

theorem solution {ι : Type*} [Fintype ι] (v w : ι → ℝ) :
    _root_.BanKeskin.KnownSparsity.dot v w = ORCore.dot v w :=
  rfl
