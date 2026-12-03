-- Graph-refinement submission | Definitions.Def_ORCore_L0_conj
-- name    : ORCore_L0_conj
-- status  : Definition
-- title:
--   conj: the shared form of 2 local definitions (2 files, 10 works)
-- statement:
--   Layer 0 of the layered Core. This definition has the same body as 2 definitions of the base
--   snapshot, written in 2 definition files under names such as `conj`. Text taken from
--   `MoreauProx.Characterization.conj` in `Definitions.Def_MoreauProx_Characterization_GammaZero`.

import Mathlib

open scoped InnerProductSpace

namespace ORCore

noncomputable section

/-- Shared form of 2 local definitions (`conj`). -/
def conj {H : Type*} [NormedAddCommGroup H] [InnerProductSpace ℝ H] (f : H → EReal) (y : H) : EReal :=
  ⨆ x : H, ((⟪x, y⟫_ℝ : ℝ) : EReal) - f x

end

end ORCore
