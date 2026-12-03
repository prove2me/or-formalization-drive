-- Graph-refinement submission | Definitions.Def_ORCore_L0_hsNorm
-- name    : ORCore_L0_hsNorm
-- status  : Definition
-- title:
--   hsNorm: the shared form of 6 local definitions (6 files, 8 works)
-- statement:
--   Layer 0 of the layered Core. This definition has the same body as 6 definitions of the base
--   snapshot, written in 6 definition files under names such as `frobNorm`, `hsNorm`, `frob`. Text
--   taken from `FriezeKannan.PseudoReg.frobNorm` in `Definitions.Def_FriezeKannan_PseudoReg_Setting`.

import Mathlib

namespace ORCore

noncomputable section

/-- Shared form of 6 local definitions (`frobNorm`, `hsNorm`, `frob`). -/
def hsNorm {V : Type*} [Fintype V] (M : Matrix V V ℝ) : ℝ :=
  Real.sqrt (∑ i, ∑ j, M i j ^ 2)

end

end ORCore
