-- Prove2me | solution 1 for ORCore.Bridge.frobNorm.MKVDPP_Weak_frob

import Mathlib
import Definitions.Def_MKVDPP_Weak_Canonical
import Definitions.Def_ORCore_L0_frobNorm

open MeasureTheory ProbabilityTheory Filter Topology
open scoped NNReal ENNReal

theorem solution {ι κ : Type*} [Fintype ι] [Fintype κ] (a : Matrix ι κ ℝ) :
    _root_.MKVDPP.Weak.frob a = ORCore.frobNorm a :=
  rfl
