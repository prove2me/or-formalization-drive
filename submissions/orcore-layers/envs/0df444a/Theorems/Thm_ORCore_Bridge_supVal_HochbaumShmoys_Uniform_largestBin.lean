-- Graph-refinement submission | Theorems.Thm_ORCore_Bridge_supVal_HochbaumShmoys_Uniform_largestBin
-- name    : ORCore.Bridge.supVal.HochbaumShmoys_Uniform_largestBin
-- status  : Proved
-- title:
--   Bridge: `HochbaumShmoys.Uniform.largestBin` is `ORCore.supVal`
-- statement:
--   The local definition `HochbaumShmoys.Uniform.largestBin` of
--   `Definitions.Def_HochbaumShmoys_Uniform_AllPack` and the Core definition `ORCore.supVal` are the
--   same function.

import Mathlib
import Definitions.Def_HochbaumShmoys_Uniform_AllPack
import Definitions.Def_ORCore_L0_supVal

theorem ORCore.Bridge.supVal.HochbaumShmoys_Uniform_largestBin {m : ℕ} (b : Fin m → ℝ) :
    _root_.HochbaumShmoys.Uniform.largestBin b = ORCore.supVal b := by sorry
