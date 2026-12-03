-- Graph-refinement submission | Definitions.Def_ORCore_L0_IsIrreducible
-- name    : ORCore_L0_IsIrreducible
-- status  : Definition
-- title:
--   IsIrreducible: the shared form of 2 local definitions (2 files, 9 works)
-- statement:
--   Layer 0 of the layered Core. This definition has the same body as 2 definitions of the base
--   snapshot, written in 2 definition files under names such as `IsIrreducible`, `Irreducible`. Text
--   taken from `MarkovMixing.Irreducible` in `Definitions.Def_mm_basic`.

import Mathlib

open scoped BigOperators

namespace ORCore

noncomputable section

/-- Shared form of 2 local definitions (`IsIrreducible`, `Irreducible`). -/
def IsIrreducible {V : Type*} [Fintype V] [DecidableEq V] (P : Matrix V V ℝ) : Prop :=
  ∀ x y : V, ∃ t : ℕ, 0 < (P ^ t) x y

end

end ORCore
