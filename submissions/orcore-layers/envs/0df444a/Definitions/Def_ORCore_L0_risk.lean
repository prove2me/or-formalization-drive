-- Graph-refinement submission | Definitions.Def_ORCore_L0_risk
-- name    : ORCore_L0_risk
-- status  : Definition
-- title:
--   risk: the shared form of 4 local definitions (4 files, 15 works)
-- statement:
--   Layer 0 of the layered Core. This definition has the same body as 4 definitions of the base
--   snapshot, written in 4 definition files under names such as `risk`. Text taken from
--   `UnderstandingML.risk` in `Definitions.Def_UnderstandingML_Framework`.

import Mathlib

open MeasureTheory

namespace ORCore

noncomputable section

/-- Shared form of 4 local definitions (`risk`). -/
def risk {Z : Type*} [MeasurableSpace Z] {Hyp : Type*} (loss : Hyp → Z → ℝ) (D : Measure Z) (h : Hyp) : ℝ :=
  ∫ z, loss h z ∂D

end

end ORCore
