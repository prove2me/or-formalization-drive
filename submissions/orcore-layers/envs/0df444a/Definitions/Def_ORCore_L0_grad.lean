-- Graph-refinement submission | Definitions.Def_ORCore_L0_grad
-- name    : ORCore_L0_grad
-- status  : Definition
-- title:
--   grad: the shared form of 6 local definitions (6 files, 10 works)
-- statement:
--   Layer 0 of the layered Core. This definition has the same body as 6 definitions of the base
--   snapshot, written in 6 definition files under names such as `grad`. Text taken from
--   `ManyServerQED.Scheduling.grad` in `Definitions.Def_ManyServerQED_Scheduling_Diffusion`.

import Mathlib

open MeasureTheory ProbabilityTheory Filter Topology
open scoped ENNReal NNReal

namespace ORCore

noncomputable section

/-- Shared form of 6 local definitions (`grad`). -/
def grad {k : ℕ} (f : (Fin k → ℝ) → ℝ) (x : Fin k → ℝ) : Fin k → ℝ :=
  fun i => fderiv ℝ f x (Pi.single i 1)

end

end ORCore
