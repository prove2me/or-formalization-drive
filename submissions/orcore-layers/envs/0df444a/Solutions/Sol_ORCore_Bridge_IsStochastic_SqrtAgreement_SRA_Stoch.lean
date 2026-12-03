-- Prove2me | solution 1 for ORCore.Bridge.IsStochastic.SqrtAgreement_SRA_Stoch

import Mathlib
import Definitions.Def_SqrtAgreement_SRA_Model
import Definitions.Def_ORCore_L0_IsStochastic

open Finset

theorem solution {k : ℕ} (q : _root_.SqrtAgreement.SRA.Strat k) :
    _root_.SqrtAgreement.SRA.Stoch q ↔ ORCore.IsStochastic q :=
  Iff.rfl
