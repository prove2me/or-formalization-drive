-- Graph-refinement submission | Definitions.Def_ORCore_L0_finBelow
-- name    : ORCore_L0_finBelow
-- status  : Definition
-- title:
--   finBelow: the shared form of 19 local definitions (19 files, 15 works)
-- statement:
--   Layer 0 of the layered Core. This definition has the same body as 19 definitions of the base
--   snapshot, written in 19 definition files under names such as `nbr`, `prefixJobs`, `complete`,
--   `prefixSet`. Text taken from `RetailVariety.Structure.popularSet` in
--   `Definitions.Def_RetailVariety_Structure_Model`.

import Mathlib

open MeasureTheory ProbabilityTheory

namespace ORCore

noncomputable section

/-- Shared form of 19 local definitions (`nbr`, `prefixJobs`, `complete`, `prefixSet`). -/
def finBelow (n i : ℕ) : Finset (Fin n) :=
  Finset.univ.filter (fun j : Fin n => j.val < i)

end

end ORCore
