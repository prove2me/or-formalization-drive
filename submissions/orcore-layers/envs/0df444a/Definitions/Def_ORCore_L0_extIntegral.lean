-- Graph-refinement submission | Definitions.Def_ORCore_L0_extIntegral
-- name    : ORCore_L0_extIntegral
-- status  : Definition
-- title:
--   extIntegral: the shared form of 6 local definitions (6 files, 11 works)
-- statement:
--   Layer 0 of the layered Core. This definition has the same body as 6 definitions of the base
--   snapshot, written in 6 definition files under names such as `eExp`, `eMean`, `extIntegral`,
--   `extExp`. Text taken from `ModelRiskOT.Duality.extIntegral` in
--   `Definitions.Def_ModelRiskOT_Duality_extIntegral`.

import Mathlib

open MeasureTheory

namespace ORCore

noncomputable section

/-- Shared form of 6 local definitions (`eExp`, `eMean`, `extIntegral`, `extExp`). -/
def extIntegral {X : Type*} [MeasurableSpace X] (ν : Measure X) (φ : X → EReal) :
    EReal :=
  ((∫⁻ x, (φ x).toENNReal ∂ν : ENNReal) : EReal) - ((∫⁻ x, (-φ x).toENNReal ∂ν : ENNReal) : EReal)

end

end ORCore
