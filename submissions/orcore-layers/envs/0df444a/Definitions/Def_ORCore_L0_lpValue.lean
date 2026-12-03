-- Graph-refinement submission | Definitions.Def_ORCore_L0_lpValue
-- name    : ORCore_L0_lpValue
-- status  : Definition
-- title:
--   lpValue: the shared form of 2 local definitions (2 files, 27 works)
-- statement:
--   Layer 0 of the layered Core. This definition has the same body as 2 definitions of the base
--   snapshot, written in 2 definition files under names such as `lpValue`, `supportInf`. Text taken
--   from `LinearOptimization.lpValue` in `Definitions.Def_Polyhedron`.

import Mathlib

open Matrix

namespace ORCore

noncomputable section

/-- Shared form of 2 local definitions (`lpValue`, `supportInf`). -/
def lpValue {n : ℕ} (c : Fin n → ℝ) (S : Set (Fin n → ℝ)) : EReal :=
  ⨅ x ∈ S, ((c ⬝ᵥ x : ℝ) : EReal)

end

end ORCore
