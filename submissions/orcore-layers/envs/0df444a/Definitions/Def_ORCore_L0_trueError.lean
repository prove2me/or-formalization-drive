-- Graph-refinement submission | Definitions.Def_ORCore_L0_trueError
-- name    : ORCore_L0_trueError
-- status  : Definition
-- title:
--   trueError: the shared form of 2 local definitions (2 files, 15 works)
-- statement:
--   Layer 0 of the layered Core. This definition has the same body as 2 definitions of the base
--   snapshot, written in 2 definition files under names such as `errorOf`, `trueError`. Text taken
--   from `UnderstandingML.trueError` in `Definitions.Def_UnderstandingML_Framework`.

import Mathlib

open MeasureTheory

namespace ORCore

noncomputable section

/-- Shared form of 2 local definitions (`errorOf`, `trueError`). -/
def trueError {X : Type*} [MeasurableSpace X] (D : Measure X) (f h : X → Bool) : ℝ :=
  (D {x | h x ≠ f x}).toReal

end

end ORCore
