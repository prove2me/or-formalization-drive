-- Graph-refinement submission | Definitions.Def_ORCore_L0_bernWeight
-- name    : ORCore_L0_bernWeight
-- status  : Definition
-- title:
--   bernWeight: the shared form of 16 local definitions (16 files, 16 works)
-- statement:
--   Layer 0 of the layered Core. This definition has the same body as 16 definitions of the base
--   snapshot, written in 16 definition files under names such as `bern`, `prior`, `binaryCoinMass`,
--   `bitW`. Text taken from `OfflineStochMatch.Attenuation.bern` in
--   `Definitions.Def_OfflineStochMatch_Attenuation_Setting`.

import Mathlib

namespace ORCore

noncomputable section

/-- Shared form of 16 local definitions (`bern`, `prior`, `binaryCoinMass`, `bitW`). -/
def bernWeight (q : ℝ) (b : Bool) : ℝ := if b then q else 1 - q

end

end ORCore
