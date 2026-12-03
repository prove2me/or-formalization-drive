-- Graph-refinement submission | Definitions.Def_ORCore_L0_timeReversal
-- name    : ORCore_L0_timeReversal
-- status  : Definition
-- title:
--   timeReversal: the shared form of 2 local definitions (2 files, 9 works)
-- statement:
--   Layer 0 of the layered Core. This definition has the same body as 2 definitions of the base
--   snapshot, written in 2 definition files under names such as `Pstar`, `timeReversal`. Text taken
--   from `MarkovMixing.timeReversal` in `Definitions.Def_mm_basic`.

import Mathlib

open scoped BigOperators

namespace ORCore

noncomputable section

/-- Shared form of 2 local definitions (`Pstar`, `timeReversal`). -/
def timeReversal {V : Type*} (P : Matrix V V ℝ) (π : V → ℝ) : Matrix V V ℝ :=
  fun x y => π y * P y x / π x

end

end ORCore
