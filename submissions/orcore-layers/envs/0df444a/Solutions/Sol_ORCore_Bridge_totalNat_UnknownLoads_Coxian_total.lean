-- Prove2me | solution 1 for ORCore.Bridge.totalNat.UnknownLoads_Coxian_total

import Mathlib
import Definitions.Def_UnknownLoads_Coxian_Model
import Definitions.Def_ORCore_L0_totalNat

open MeasureTheory Filter Topology

theorem solution {r : ℕ} (ν : _root_.UnknownLoads.Coxian.Profile r) :
    _root_.UnknownLoads.Coxian.total ν = ORCore.totalNat ν :=
  rfl
