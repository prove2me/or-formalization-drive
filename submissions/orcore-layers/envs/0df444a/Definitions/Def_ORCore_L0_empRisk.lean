-- Graph-refinement submission | Definitions.Def_ORCore_L0_empRisk
-- name    : ORCore_L0_empRisk
-- status  : Definition
-- title:
--   empRisk: the shared form of 4 local definitions (4 files, 15 works)
-- statement:
--   Layer 0 of the layered Core. This definition has the same body as 4 definitions of the base
--   snapshot, written in 4 definition files under names such as `empRisk`. Text taken from
--   `UnderstandingML.empRisk` in `Definitions.Def_UnderstandingML_Framework`.

import Mathlib

open MeasureTheory

namespace ORCore

noncomputable section

/-- Shared form of 4 local definitions (`empRisk`). -/
def empRisk {Z : Type*} {Hyp : Type*} (loss : Hyp → Z → ℝ) {m : ℕ} (S : Fin m → Z) (h : Hyp) : ℝ :=
  (∑ i, loss h (S i)) / m

end

end ORCore
