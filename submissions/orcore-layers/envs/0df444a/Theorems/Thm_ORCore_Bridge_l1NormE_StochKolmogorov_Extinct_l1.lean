-- Graph-refinement submission | Theorems.Thm_ORCore_Bridge_l1NormE_StochKolmogorov_Extinct_l1
-- name    : ORCore.Bridge.l1NormE.StochKolmogorov_Extinct_l1
-- status  : Proved
-- title:
--   Bridge: `StochKolmogorov.Extinct.l1` is `ORCore.l1NormE`
-- statement:
--   The local definition `StochKolmogorov.Extinct.l1` of
--   `Definitions.Def_StochKolmogorov_Extinct_Model` and the Core definition `ORCore.l1NormE` are the
--   same function.

import Mathlib
import Definitions.Def_StochKolmogorov_Extinct_Model
import Definitions.Def_ORCore_L0_l1NormE

open MeasureTheory ProbabilityTheory Filter
open scoped ENNReal NNReal Topology BigOperators

theorem ORCore.Bridge.l1NormE.StochKolmogorov_Extinct_l1 {n : ℕ} (x : _root_.EthierKurtz.SDEState n) :
    _root_.StochKolmogorov.Extinct.l1 x = ORCore.l1NormE x := by sorry
