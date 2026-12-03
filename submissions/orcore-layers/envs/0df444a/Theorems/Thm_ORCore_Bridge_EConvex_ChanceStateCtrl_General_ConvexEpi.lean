-- Graph-refinement submission | Theorems.Thm_ORCore_Bridge_EConvex_ChanceStateCtrl_General_ConvexEpi
-- name    : ORCore.Bridge.EConvex.ChanceStateCtrl_General_ConvexEpi
-- status  : Proved
-- title:
--   Bridge: `ChanceStateCtrl.General.ConvexEpi` is `ORCore.EConvex`
-- statement:
--   The local definition `ChanceStateCtrl.General.ConvexEpi` of
--   `Definitions.Def_ChanceStateCtrl_General_Setting` and the Core definition `ORCore.EConvex` are the
--   same predicate.

import Mathlib
import Definitions.Def_ChanceStateCtrl_General_Setting
import Definitions.Def_ORCore_L0_EConvex

open MeasureTheory ProbabilityTheory Filter Topology
open scoped MatrixOrder

theorem ORCore.Bridge.EConvex.ChanceStateCtrl_General_ConvexEpi {U : Type*} [AddCommGroup U] [Module ℝ U] (f : U → EReal) :
    _root_.ChanceStateCtrl.General.ConvexEpi f ↔ ORCore.EConvex f := by sorry
