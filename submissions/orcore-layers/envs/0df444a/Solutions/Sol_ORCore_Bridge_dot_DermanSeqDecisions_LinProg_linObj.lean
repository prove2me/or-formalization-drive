-- Prove2me | solution 1 for ORCore.Bridge.dot.DermanSeqDecisions_LinProg_linObj

import Mathlib
import Definitions.Def_DermanSeqDecisions_LinProg_LinearFractional
import Definitions.Def_ORCore_L0_dot

theorem solution {ι : Type*} [Fintype ι] (c : ι → ℝ) (z : ι → ℝ) :
    _root_.DermanSeqDecisions.LinProg.linObj c z = ORCore.dot c z :=
  rfl
