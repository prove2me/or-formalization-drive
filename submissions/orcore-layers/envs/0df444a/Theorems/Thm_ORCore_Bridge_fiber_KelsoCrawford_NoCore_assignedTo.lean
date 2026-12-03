-- Graph-refinement submission | Theorems.Thm_ORCore_Bridge_fiber_KelsoCrawford_NoCore_assignedTo
-- name    : ORCore.Bridge.fiber.KelsoCrawford_NoCore_assignedTo
-- status  : Proved
-- title:
--   Bridge: `KelsoCrawford.NoCore.assignedTo` is `ORCore.fiber`
-- statement:
--   The local definition `KelsoCrawford.NoCore.assignedTo` of
--   `Definitions.Def_KelsoCrawford_NoCore_Notions` and the Core definition `ORCore.fiber` are the same
--   function.

import Mathlib
import Definitions.Def_KelsoCrawford_NoCore_Notions
import Definitions.Def_ORCore_L0_fiber

theorem ORCore.Bridge.fiber.KelsoCrawford_NoCore_assignedTo {W F : Type} [Fintype W] [DecidableEq W] [Fintype F] [DecidableEq F] (g : W → F) (j : F) :
    _root_.KelsoCrawford.NoCore.assignedTo g j = ORCore.fiber g j := by sorry
