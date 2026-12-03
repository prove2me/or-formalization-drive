-- Graph-refinement submission | Definitions.Def_ORCore_L0_restrictTo
-- name    : ORCore_L0_restrictTo
-- status  : Definition
-- title:
--   restrictTo: the shared form of 10 local definitions (10 files, 10 works)
-- statement:
--   Layer 0 of the layered Core. This definition has the same body as 10 definitions of the base
--   snapshot, written in 10 definition files under names such as `restrict`, `restrictTo`, `wIndic`,
--   `U`. Text taken from `OAI.KServer.ChangingDomains.transposeSide` in `Definitions.Def_OAIQ17Ks000`.

import Mathlib

open scoped BigOperators
open Finset

namespace ORCore

noncomputable section

/-- Shared form of 10 local definitions (`restrict`, `restrictTo`, `wIndic`, `U`). -/
def restrictTo {J : Type*} [DecidableEq J] (A : Finset J) (a : J → ℝ) : J → ℝ := fun i => if i∈A then a i else 0

end

end ORCore
