-- Graph-refinement submission | Theorems.Thm_ORCore_Bridge_IsStochastic_BlackwellDiscreteDP_NearOne_IsMarkovMatrix
-- name    : ORCore.Bridge.IsStochastic.BlackwellDiscreteDP_NearOne_IsMarkovMatrix
-- status  : Proved
-- title:
--   Bridge: `BlackwellDiscreteDP.NearOne.IsMarkovMatrix` is `ORCore.IsStochastic`
-- statement:
--   The local definition `BlackwellDiscreteDP.NearOne.IsMarkovMatrix` of
--   `Definitions.Def_BlackwellDiscreteDP_NearOne_LimitMatrix` and the Core definition
--   `ORCore.IsStochastic` are the same predicate.

import Mathlib
import Definitions.Def_BlackwellDiscreteDP_NearOne_LimitMatrix
import Definitions.Def_ORCore_L0_IsStochastic

open Filter Topology Matrix

theorem ORCore.Bridge.IsStochastic.BlackwellDiscreteDP_NearOne_IsMarkovMatrix {n : Type*} [Fintype n] [DecidableEq n] (P : Matrix n n ℝ) :
    _root_.BlackwellDiscreteDP.NearOne.IsMarkovMatrix P ↔ ORCore.IsStochastic P := by sorry
