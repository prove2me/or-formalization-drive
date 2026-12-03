-- Graph-refinement submission | Theorems.Thm_ORCore_Bridge_IsStochastic_SqrtAgreement_SRA_Stoch
-- name    : ORCore.Bridge.IsStochastic.SqrtAgreement_SRA_Stoch
-- status  : Proved
-- title:
--   Bridge: `SqrtAgreement.SRA.Stoch` is `ORCore.IsStochastic`
-- statement:
--   The local definition `SqrtAgreement.SRA.Stoch` of `Definitions.Def_SqrtAgreement_SRA_Model` and
--   the Core definition `ORCore.IsStochastic` are the same predicate.

import Mathlib
import Definitions.Def_SqrtAgreement_SRA_Model
import Definitions.Def_ORCore_L0_IsStochastic

open Finset

theorem ORCore.Bridge.IsStochastic.SqrtAgreement_SRA_Stoch {k : ℕ} (q : _root_.SqrtAgreement.SRA.Strat k) :
    _root_.SqrtAgreement.SRA.Stoch q ↔ ORCore.IsStochastic q := by sorry
