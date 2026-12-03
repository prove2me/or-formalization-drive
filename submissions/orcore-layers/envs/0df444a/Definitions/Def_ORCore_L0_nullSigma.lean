-- Graph-refinement submission | Definitions.Def_ORCore_L0_nullSigma
-- name    : ORCore_L0_nullSigma
-- status  : Definition
-- title:
--   nullSigma: the shared form of 7 local definitions (7 files, 12 works)
-- statement:
--   Layer 0 of the layered Core. This definition has the same body as 7 definitions of the base
--   snapshot, written in 7 definition files under names such as `nullSigma`. Text taken from
--   `ReflectedBSDE.Existence.nullSigma` in `Definitions.Def_ReflectedBSDE_Existence_Setting`.

import Mathlib

open MeasureTheory ProbabilityTheory Set
open scoped NNReal ENNReal

namespace ORCore

noncomputable section

/-- Shared form of 7 local definitions (`nullSigma`). -/
def nullSigma {Ω : Type*} [mΩ : MeasurableSpace Ω] (P : Measure Ω) : MeasurableSpace Ω :=
  MeasurableSpace.generateFrom {N | MeasurableSet N ∧ P N = 0}

end

end ORCore
