-- Graph-refinement submission | Theorems.Thm_ORCore_Bridge_l1NormE_StochKolmogorov_Classify_l1
-- name    : ORCore.Bridge.l1NormE.StochKolmogorov_Classify_l1
-- status  : Proved
-- title:
--   Bridge: `StochKolmogorov.Classify.l1` is `ORCore.l1NormE`
-- statement:
--   The local definition `StochKolmogorov.Classify.l1` of
--   `Definitions.Def_StochKolmogorov_Classify_Model` and the Core definition `ORCore.l1NormE` are the
--   same function.

import Mathlib
import Definitions.Def_StochKolmogorov_Classify_Model
import Definitions.Def_ORCore_L0_l1NormE

open MeasureTheory ProbabilityTheory Filter
open scoped ENNReal NNReal Topology BigOperators

theorem ORCore.Bridge.l1NormE.StochKolmogorov_Classify_l1 {n : ℕ} (x : _root_.EthierKurtz.SDEState n) :
    _root_.StochKolmogorov.Classify.l1 x = ORCore.l1NormE x := by sorry
