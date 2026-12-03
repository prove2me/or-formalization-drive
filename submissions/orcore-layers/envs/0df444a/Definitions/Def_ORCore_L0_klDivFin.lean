-- Graph-refinement submission | Definitions.Def_ORCore_L0_klDivFin
-- name    : ORCore_L0_klDivFin
-- status  : Definition
-- title:
--   klDivFin: the shared form of 11 local definitions (11 files, 10 works)
-- statement:
--   Layer 0 of the layered Core. This definition has the same body as 11 definitions of the base
--   snapshot, written in 11 definition files under names such as `kl`, `relEntropy`, `klObj`,
--   `RelativeEntropy`. Text taken from `OAI.MaxCutGames.Foundations.Information.relativeEntropy` in
--   `Definitions.Def_OAIQ087A004`.

import Mathlib

open scoped BigOperators

namespace ORCore

noncomputable section

/-- Shared form of 11 local definitions (`kl`, `relEntropy`, `klObj`, `RelativeEntropy`). -/
def klDivFin {α : Type*} [Fintype α] (p q : α → ℝ) : ℝ :=
  ∑ a, p a * Real.log (p a / q a)

end

end ORCore
