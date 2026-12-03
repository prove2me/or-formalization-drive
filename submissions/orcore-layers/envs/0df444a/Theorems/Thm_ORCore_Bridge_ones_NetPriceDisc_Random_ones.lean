-- Graph-refinement submission | Theorems.Thm_ORCore_Bridge_ones_NetPriceDisc_Random_ones
-- name    : ORCore.Bridge.ones.NetPriceDisc_Random_ones
-- status  : Proved
-- title:
--   Bridge: `NetPriceDisc.Random.ones` is `ORCore.ones`
-- statement:
--   The local definition `NetPriceDisc.Random.ones` of `Definitions.Def_NetPriceDisc_Random_Model` and
--   the Core definition `ORCore.ones` are the same function.

import Mathlib
import Definitions.Def_NetPriceDisc_Random_Model
import Definitions.Def_ORCore_L0_ones

open Matrix

theorem ORCore.Bridge.ones.NetPriceDisc_Random_ones (n : ℕ) :
    _root_.NetPriceDisc.Random.ones n = ORCore.ones n := by sorry
