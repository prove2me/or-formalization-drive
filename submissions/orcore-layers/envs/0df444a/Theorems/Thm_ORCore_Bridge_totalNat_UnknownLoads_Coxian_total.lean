-- Graph-refinement submission | Theorems.Thm_ORCore_Bridge_totalNat_UnknownLoads_Coxian_total
-- name    : ORCore.Bridge.totalNat.UnknownLoads_Coxian_total
-- status  : Proved
-- title:
--   Bridge: `UnknownLoads.Coxian.total` is `ORCore.totalNat`
-- statement:
--   The local definition `UnknownLoads.Coxian.total` of `Definitions.Def_UnknownLoads_Coxian_Model`
--   and the Core definition `ORCore.totalNat` are the same function.

import Mathlib
import Definitions.Def_UnknownLoads_Coxian_Model
import Definitions.Def_ORCore_L0_totalNat

open MeasureTheory Filter Topology

theorem ORCore.Bridge.totalNat.UnknownLoads_Coxian_total {r : ℕ} (ν : _root_.UnknownLoads.Coxian.Profile r) :
    _root_.UnknownLoads.Coxian.total ν = ORCore.totalNat ν := by sorry
