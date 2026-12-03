-- Prove2me | solution 1 for ORCore.Bridge.EConvex.ChanceStateCtrl_General_ConvexEpi

import Mathlib
import Definitions.Def_ChanceStateCtrl_General_Setting
import Definitions.Def_ORCore_L0_EConvex

open MeasureTheory ProbabilityTheory Filter Topology
open scoped MatrixOrder

theorem solution {U : Type*} [AddCommGroup U] [Module ℝ U] (f : U → EReal) :
    _root_.ChanceStateCtrl.General.ConvexEpi f ↔ ORCore.EConvex f :=
  Iff.rfl
