-- Prove2me | solution 1 for ORCore.Bridge.stdNormalCdf.ServiceParts_Allocation_stdNormalCdf

import Mathlib
import Definitions.Def_ServiceParts_Allocation_PoolingSystem
import Definitions.Def_ORCore_L0_stdNormalCdf

open MeasureTheory ProbabilityTheory

theorem solution (x : ℝ) :
    _root_.ServiceParts.Allocation.stdNormalCdf x = ORCore.stdNormalCdf x :=
  rfl
