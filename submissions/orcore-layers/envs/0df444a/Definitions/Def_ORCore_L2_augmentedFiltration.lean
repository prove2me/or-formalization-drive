-- Graph-refinement submission | Definitions.Def_ORCore_L2_augmentedFiltration
-- name    : ORCore_L2_augmentedFiltration
-- status  : Definition
-- title:
--   augmentedFiltration: the shared form of 2 local definitions (2 files, 8 works)
-- statement:
--   Layer 2 of the layered Core. This definition has the same body as 2 definitions of the base
--   snapshot, written in 2 definition files under names such as `augmentedFiltration`,
--   `augFiltration`. Text taken from `ReflectedBSDE.Existence.augmentedFiltration` in
--   `Definitions.Def_ReflectedBSDE_Existence_Setting`.

import Mathlib
import Definitions.Def_ORCore_L0_nullSigma
import Definitions.Def_Peng1990_SMP_Stochastic

open MeasureTheory ProbabilityTheory Set
open scoped NNReal ENNReal

namespace ORCore

noncomputable section

/-- Shared form of 2 local definitions (`augmentedFiltration`, `augFiltration`). -/
def augmentedFiltration {Ω : Type*} [mΩ : MeasurableSpace Ω] {d : ℕ} (P : Measure Ω) {B : NNReal → Ω → Fin d → ℝ} (hB : _root_.Peng1990.SMP.IsStdBrownian P B) : Filtration NNReal mΩ where
  seq t := _root_.Peng1990.SMP.brownianFiltration hB t ⊔ ORCore.nullSigma P
  mono' _ _ hst := sup_le_sup_right ((_root_.Peng1990.SMP.brownianFiltration hB).mono hst) _
  le' t := sup_le ((_root_.Peng1990.SMP.brownianFiltration hB).le t)
    (MeasurableSpace.generateFrom_le fun _ hN => hN.1)

end

end ORCore
