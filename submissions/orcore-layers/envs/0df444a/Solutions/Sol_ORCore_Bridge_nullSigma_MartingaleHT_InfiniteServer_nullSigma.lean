-- Prove2me | solution 1 for ORCore.Bridge.nullSigma.MartingaleHT_InfiniteServer_nullSigma

import Mathlib
import Definitions.Def_MartingaleHT_InfiniteServer_Model
import Definitions.Def_ORCore_L0_nullSigma

open MeasureTheory ProbabilityTheory Filter Topology
open scoped ENNReal NNReal

theorem solution {Ω : Type*} [MeasurableSpace Ω] (P : Measure Ω) :
    _root_.MartingaleHT.InfiniteServer.nullSigma P = ORCore.nullSigma P :=
  rfl
