-- Graph-refinement submission | Definitions.Def_ORCore_L0_labeledLaw
-- name    : ORCore_L0_labeledLaw
-- status  : Definition
-- title:
--   labeledLaw: the shared form of 2 local definitions (2 files, 15 works)
-- statement:
--   Layer 0 of the layered Core. This definition has the same body as 2 definitions of the base
--   snapshot, written in 2 definition files under names such as `exampleLaw`, `labeledLaw`. Text taken
--   from `UnderstandingML.labeledLaw` in `Definitions.Def_UnderstandingML_Framework`.

import Mathlib

open MeasureTheory

namespace ORCore

noncomputable section

/-- Shared form of 2 local definitions (`exampleLaw`, `labeledLaw`). -/
def labeledLaw {X : Type*} [MeasurableSpace X] (D : Measure X) (f : X → Bool) : Measure (X × Bool) :=
  D.map (fun x ↦ (x, f x))

end

end ORCore
