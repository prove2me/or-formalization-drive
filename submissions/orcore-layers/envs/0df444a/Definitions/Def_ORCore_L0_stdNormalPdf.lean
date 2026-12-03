-- Graph-refinement submission | Definitions.Def_ORCore_L0_stdNormalPdf
-- name    : ORCore_L0_stdNormalPdf
-- status  : Definition
-- title:
--   stdNormalPdf: the shared form of 8 local definitions (8 files, 8 works)
-- statement:
--   Layer 0 of the layered Core. This definition has the same body as 8 definitions of the base
--   snapshot, written in 8 definition files under names such as `phi`, `φ`, `stdNormalPDF`, `density`.
--   Text taken from `OAI.UniformSparsestCut.GaussianCDF.φ` in `Definitions.Def_OAIQWUS000`.

import Mathlib

open scoped BigOperators Topology NNReal RealInnerProductSpace InnerProductSpace Matrix ContDiff ENNReal
open MeasureTheory ProbabilityTheory Set Filter Matrix

namespace ORCore

noncomputable section

/-- Shared form of 8 local definitions (`phi`, `φ`, `stdNormalPDF`, `density`). -/
def stdNormalPdf (x : ℝ) : ℝ := gaussianPDFReal 0 1 x

end

end ORCore
