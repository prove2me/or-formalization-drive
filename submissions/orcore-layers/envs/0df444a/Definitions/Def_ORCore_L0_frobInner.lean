-- Graph-refinement submission | Definitions.Def_ORCore_L0_frobInner
-- name    : ORCore_L0_frobInner
-- status  : Definition
-- title:
--   frobInner: the shared form of 15 local definitions (15 files, 19 works)
-- statement:
--   Layer 0 of the layered Core. This definition has the same body as 15 definitions of the base
--   snapshot, written in 15 definition files under names such as `frobInner`, `frob`, `traceInner`,
--   `primalObj`. Text taken from `AssignmentGame.CoreLP.primalObj` in
--   `Definitions.Def_AssignmentGame_CoreLP_Game`.

import Mathlib

open Finset

namespace ORCore

noncomputable section

/-- Shared form of 15 local definitions (`frobInner`, `frob`, `traceInner`, `primalObj`). -/
def frobInner {M N : Type*} [Fintype M] [Fintype N] (a : M → N → ℝ) (x : M → N → ℝ) : ℝ :=
  ∑ i, ∑ j, a i j * x i j

end

end ORCore
