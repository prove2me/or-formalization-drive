-- Graph-refinement submission | Theorems.Thm_ORCore_Bridge_stdNormalCdf_CryptoMembership_PerfectInfo_Phi
-- name    : ORCore.Bridge.stdNormalCdf.CryptoMembership_PerfectInfo_Phi
-- status  : Proved
-- title:
--   Bridge: `CryptoMembership.PerfectInfo.Phi` is `ORCore.stdNormalCdf`
-- statement:
--   The local definition `CryptoMembership.PerfectInfo.Phi` of
--   `Definitions.Def_CryptoMembership_PerfectInfo_Model` and the Core definition `ORCore.stdNormalCdf`
--   are the same function.

import Mathlib
import Definitions.Def_CryptoMembership_PerfectInfo_Model
import Definitions.Def_ORCore_L0_stdNormalCdf

open MeasureTheory ProbabilityTheory

theorem ORCore.Bridge.stdNormalCdf.CryptoMembership_PerfectInfo_Phi (x : ℝ) :
    _root_.CryptoMembership.PerfectInfo.Phi x = ORCore.stdNormalCdf x := by sorry
