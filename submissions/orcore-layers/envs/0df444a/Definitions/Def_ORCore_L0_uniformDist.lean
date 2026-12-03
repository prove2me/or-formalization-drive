-- Graph-refinement submission | Definitions.Def_ORCore_L0_uniformDist
-- name    : ORCore_L0_uniformDist
-- status  : Definition
-- title:
--   uniformDist: the shared form of 2 local definitions (2 files, 12 works)
-- statement:
--   Layer 0 of the layered Core. This definition has the same body as 2 definitions of the base
--   snapshot, written in 2 definition files under names such as `unif`, `uniformDist`. Text taken from
--   `MarkovMixing.uniformDist` in `Definitions.Def_mm_basic`.

import Mathlib

open scoped BigOperators

namespace ORCore

noncomputable section

/-- Shared form of 2 local definitions (`unif`, `uniformDist`). -/
def uniformDist (V : Type*) [Fintype V] : V → ℝ :=
  fun _ => (Fintype.card V : ℝ)⁻¹

end

end ORCore
