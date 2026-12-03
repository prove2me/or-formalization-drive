-- Prove2me | solution 1 for ORCore.Bridge.l2Norm.ModernConvex_CQRepr_eucNorm

import Mathlib
import Definitions.Def_ModernConvex_CQRepr_CQR
import Definitions.Def_ORCore_L0_l2Norm

open Matrix

theorem solution {ι : Type*} [Fintype ι] (v : ι → ℝ) :
    _root_.ModernConvex.CQRepr.eucNorm v = ORCore.l2Norm v :=
  rfl
