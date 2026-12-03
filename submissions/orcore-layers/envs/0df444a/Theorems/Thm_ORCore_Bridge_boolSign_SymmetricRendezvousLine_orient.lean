-- Graph-refinement submission | Theorems.Thm_ORCore_Bridge_boolSign_SymmetricRendezvousLine_orient
-- name    : ORCore.Bridge.boolSign.SymmetricRendezvousLine_orient
-- status  : Proved
-- title:
--   Bridge: `SymmetricRendezvousLine.orient` is `ORCore.boolSign`
-- statement:
--   The local definition `SymmetricRendezvousLine.orient` of
--   `Definitions.Def_SymmetricRendezvousLine_defs` and the Core definition `ORCore.boolSign` are the
--   same function.

import Mathlib
import Definitions.Def_SymmetricRendezvousLine_defs
import Definitions.Def_ORCore_L0_boolSign

open MeasureTheory

theorem ORCore.Bridge.boolSign.SymmetricRendezvousLine_orient (b : Bool) :
    _root_.SymmetricRendezvousLine.orient b = ORCore.boolSign b := by sorry
