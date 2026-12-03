-- Graph-refinement submission | Definitions.Def_ORCore_L0_totalNat
-- name    : ORCore_L0_totalNat
-- status  : Definition
-- title:
--   totalNat: the shared form of 12 local definitions (11 files, 9 works)
-- statement:
--   Layer 0 of the layered Core. This definition has the same body as 12 definitions of the base
--   snapshot, written in 11 definition files under names such as `numHalfEdges`, `S`, `totalPop`,
--   `effArms`. Text taken from `JacksonJobshop.Equilibrium.S` in
--   `Definitions.Def_JacksonJobshop_Equilibrium_System`.

import Mathlib

namespace ORCore

noncomputable section

/-- Shared form of 12 local definitions (`numHalfEdges`, `S`, `totalPop`, `effArms`). -/
def totalNat {N : ℕ} (k : Fin N → ℕ) : ℕ := ∑ n, k n

end

end ORCore
