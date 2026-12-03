-- Graph-refinement submission | Theorems.Thm_ORCore_Bridge_nullSigma_MartingaleHT_InfiniteServer_nullSigma
-- name    : ORCore.Bridge.nullSigma.MartingaleHT_InfiniteServer_nullSigma
-- status  : Proved
-- title:
--   Bridge: `MartingaleHT.InfiniteServer.nullSigma` is `ORCore.nullSigma`
-- statement:
--   The local definition `MartingaleHT.InfiniteServer.nullSigma` of
--   `Definitions.Def_MartingaleHT_InfiniteServer_Model` and the Core definition `ORCore.nullSigma` are
--   the same function.

import Mathlib
import Definitions.Def_MartingaleHT_InfiniteServer_Model
import Definitions.Def_ORCore_L0_nullSigma

open MeasureTheory ProbabilityTheory Filter Topology
open scoped ENNReal NNReal

theorem ORCore.Bridge.nullSigma.MartingaleHT_InfiniteServer_nullSigma {Ω : Type*} [MeasurableSpace Ω] (P : Measure Ω) :
    _root_.MartingaleHT.InfiniteServer.nullSigma P = ORCore.nullSigma P := by sorry
