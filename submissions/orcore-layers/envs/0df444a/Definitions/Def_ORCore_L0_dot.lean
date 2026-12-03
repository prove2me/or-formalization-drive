-- Graph-refinement submission | Definitions.Def_ORCore_L0_dot
-- name    : ORCore_L0_dot
-- status  : Definition
-- title:
--   dot: the shared form of 41 local definitions (41 files, 44 works)
-- statement:
--   Layer 0 of the layered Core. This definition has the same body as 41 definitions of the base
--   snapshot, written in 41 definition files under names such as `dot`, `pairing`, `objective`,
--   `expect`. Text taken from `SteinitzExchange.Duality.pairing` in
--   `Definitions.Def_SteinitzExchange_Duality_IntegralBaseSet`.

import Mathlib

namespace ORCore

noncomputable section

/-- Shared form of 41 local definitions (`dot`, `pairing`, `objective`, `expect`). -/
def dot {V : Type*} [Fintype V] (p b : V → ℝ) : ℝ :=
  ∑ v, p v * b v

end

end ORCore
