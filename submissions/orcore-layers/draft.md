# OR Core 草稿：300 个定义候选和 80 个定理候选

这是 Lean 验证和逐个审阅之前的草稿，里面有会被删掉的条目。
定义 300 个，全部是平台上已有的定义，Core 只是指向它，不新写。其中 209 个在别的文件里还有副本：选最好的一份作为 Core，其余副本各配一条“等价于 Core 这一份”的桥（共 1518 条待验证）。
按层：第 0 层 257 个，第 1 层 35 个，第 2 层 8 个。

每条的顺序就是被挑中的顺序。“篇”是用到它的 work 数，“文件”是有它副本的定义文件数，“写法”是不同文本写法的数量。

## 定义

### 1. IsProbVec（第 0 层）
64 篇，42 个文件，6 种写法 | 全局榜 第 1 | 领域：nash-equilibrium、game-theory、reinforcement-learning
采用：`AGT.IsLottery`，在 `Definitions.Def_agt_games`
其他副本的名字：`IsProbVec` 11、`IsDist` 10、`IsSchedule` 5、`IsDistribution` 2、`InSimplex` 2

```lean
def IsLottery {α : Type*} [Fintype α] (p : α → ℝ) : Prop :=
  (∀ a, 0 ≤ p a) ∧ ∑ a, p a = 1
```

### 2. eucNorm（第 0 层）
64 篇，89 个文件，6 种写法 | 全局榜 第 2 | 领域：linear-programming、concentration、regret
采用：`TensorNP.SymEigen.l2norm`，在 `Definitions.Def_TensorNP_SymEigen_Defs`
其他副本的名字：`eucNorm` 14、`norm2` 13、`euclNorm` 12、`l1` 10、`l1Norm` 9

```lean
noncomputable def l2norm {ι : Type*} [Fintype ι] (x : ι → ℝ) : ℝ :=
  Real.sqrt (∑ i, x i ^ 2)
```

### 3. Standing（第 0 层）
25 篇，29 个文件，27 种写法 | 全局榜 第 3 | 领域：comparative-statics、best-response、pricing
采用：`CustomerVoice.ONoOther.Model.Standing`，在 `Definitions.Def_CustomerVoice_ONoOther_Setting`
其他副本的名字：`Standing` 29

```lean
def Model.Standing (M : Model) : Prop :=
  0 < M.θL ∧ M.θL < M.θH ∧
  0 < M.α ∧ M.α < 1 ∧
  0 < M.γ ∧ M.γ < 1 ∧
  0 < M.k ∧ 0 < M.s
```

### 4. Standing_f98a（第 0 层）
17 篇，21 个文件，17 种写法 | 全局榜 第 4 | 领域：monopoly-pricing、supply-chain、comparative-statics
采用：`AccelScal.FCMonopoly.Tech.Standing`，在 `Definitions.Def_AccelScal_FCMonopoly_Setting`
其他副本的名字：`Standing` 21

```lean
def Standing (T : Tech) : Prop :=
  0 < T.A ∧ 0 < T.η ∧ 0 ≤ T.β ∧ T.β < 1 ∧ 0 ≤ T.γ ∧ T.γ < 1 ∧ T.β + T.γ < 1 ∧ 1 < T.A * T.η
```

### 5. frobNorm（第 0 层）
34 篇，40 个文件，12 种写法 | 全局榜 第 5 | 领域：semidefinite-programming、probability、concentration
采用：`GaussianMatrix.frobSq`，在 `Definitions.Def_GaussianMatrix_basic`
其他副本的名字：`frobNorm` 17、`frobSq` 10、`frob` 6、`frob2` 2、`frobeniusNorm` 2

```lean
def frobSq {m n : Type*} [Fintype m] [Fintype n] (A : Matrix m n ℝ) : ℝ :=
  ∑ i, ∑ j, A i j ^ 2
```

### 6. Graph（第 0 层）
7 篇，6 个文件，1 种写法 | 全局榜 第 6 | 领域：matching、lower-bound、duality
采用：`EdmondsMatching65.Polyhedron.Graph`，在 `Definitions.Def_EdmondsMatching65_Polyhedron_Graph`
其他副本的名字：`Graph` 6

```lean
structure Graph (V E : Type*) where
  
  ends : E → Sym2 V
  
  loopless : ∀ e, ¬ (ends e).IsDiag
```

### 7. Phi（第 0 层）
25 篇，18 个文件，3 种写法 | 全局榜 第 7 | 领域：inventory、gaussian、queueing
采用：`Cohen2019.Robust.Phi`，在 `Definitions.Def_Cohen2019_Robust_Phi`
其他副本的名字：`Phi` 9、`stdNormalCDF` 3、`stdNormalCdf` 3、`stdCdf` 2、`Φ` 1

```lean
noncomputable def Phi (t : ℝ) : ℝ := cdf (gaussianReal 0 1) t
```

### 8. dot（第 0 层）
42 篇，45 个文件，4 种写法 | 全局榜 第 8 | 领域：linear-programming、markov-chain、convex-optimization
采用：`SteinitzExchange.Duality.pairing`，在 `Definitions.Def_SteinitzExchange_Duality_IntegralBaseSet`
其他副本的名字：`dot` 10、`pairing` 8、`expect` 4、`objective` 3、`primalObjective` 2

```lean
def pairing {V : Type*} [Fintype V] (p b : V → ℝ) : ℝ :=
  ∑ v, p v * b v
```

### 9. tail（第 0 层）
17 篇，18 个文件，4 种写法 | 全局榜 第 9 | 领域：revenue-management、newsvendor、best-response
采用：`ReedGGN.SystemEq.G`，在 `Definitions.Def_ReedGGN_SystemEq_QueueLength`
其他副本的名字：`tail` 5、`Fbar` 3、`survival` 2、`Gbar` 1、`ccdf` 1

```lean
noncomputable def G (μ : Measure ℝ) (x : ℝ) : ℝ :=
  (μ (Set.Ioi x)).toReal
```

### 10. IsTransitionKernel（第 0 层）
16 篇，1 个文件，1 种写法 | 全局榜 第 10 | 领域：reinforcement-learning、markov-decision-process、dynamic-programming
采用：`FoundationsML.ReinforcementLearning.IsTransitionKernel`，在 `Definitions.Def_FoundationsML_ReinforcementLearning_IsTransitionKernel`

```lean
def IsTransitionKernel {S A : Type*} [Fintype S] (P : S → A → S → ℝ) : Prop :=
  ∀ (s : S) (a : A), (∀ s' : S, 0 ≤ P s a s') ∧ ∑ s' : S, P s a s' = 1
```

### 11. IsStdBrownian（第 0 层）
19 篇，1 个文件，1 种写法 | 全局榜 第 11 | 领域：stochastic-control、mean-field-games、optimal-stopping
采用：`Peng1990.SMP.IsStdBrownian`，在 `Definitions.Def_Peng1990_SMP_Stochastic`

```lean
structure IsStdBrownian {d : ℕ} (P : Measure Ω) (B : NNReal → Ω → Fin d → ℝ) : Prop where
  meas : ∀ t, Measurable (B t)
  brownian : ∀ j : Fin d, IsBrownianReal (fun t ω => B t ω j) P
  indep : iIndepFun (fun (j : Fin d) (ω : Ω) (t : NNReal) => B t ω j) P
```

### 12. frob（第 0 层）
25 篇，26 个文件，5 种写法 | 全局榜 第 12 | 领域：semidefinite-programming、linear-programming、markov-chain
采用：`AssignmentGame.CoreLP.primalObj`，在 `Definitions.Def_AssignmentGame_CoreLP_Game`
其他副本的名字：`frob` 9、`frobInner` 6、`traceInner` 2、`cost` 2、`primalObj` 1

```lean
def primalObj (a : M → N → ℝ) (x : M → N → ℝ) : ℝ :=
  ∑ i, ∑ j, a i j * x i j
```

### 13. mass（第 0 层）
21 篇，27 个文件，1 种写法 | 全局榜 第 13 | 领域：fair-division、linear-programming、network-flows
采用：`FordFulkerson58.ArcChain.chainLength`，在 `Definitions.Def_FordFulkerson58_ArcChain_Labeling`
其他副本的名字：`mass` 2、`SumOver` 2、`xSum` 2、`xsum` 2、`setTime` 1

```lean
def chainLength (l : E → ℝ) (C : Finset E) : ℝ :=
  ∑ e ∈ C, l e
```

### 14. ContractData（第 0 层）
7 篇，1 个文件，1 种写法 | 全局榜 第 14 | 领域：supply-chain、newsvendor、comparative-statics
采用：`SupplyChainTheory.ContractData`，在 `Definitions.Def_SupplyChainTheory_contracts`

```lean
structure ContractData where
  r : ℝ
  cs : ℝ
  cr : ℝ
  ps : ℝ
  pr : ℝ
  v : ℝ
  cs_nonneg : 0 ≤ cs
  ps_nonneg : 0 ≤ ps
  pr_nonneg : 0 ≤ pr
  v_nonneg : 0 ≤ v
  v_lt_cr : v < cr
  profitable : cs + cr < r
```

### 15. sgn（第 0 层）
21 篇，26 个文件，2 种写法 | 全局榜 第 15 | 领域：learning-theory、regret、lower-bound
采用：`DRLogReg.Reformulation.sgn`，在 `Definitions.Def_DRLogReg_Reformulation_Core`
其他副本的名字：`sgn` 8、`pm` 3、`spin` 3、`signVal` 3、`sign` 2

```lean
def sgn (y : Bool) : ℝ := if y then 1 else -1
```

### 16. CircNetwork（第 0 层）
3 篇，1 个文件，1 种写法 | 全局榜 第 16 | 领域：network-flows
采用：`CycleCanceling.MinMean.CircNetwork`，在 `Definitions.Def_CycleCanceling_MinMean_Network`

```lean
structure CircNetwork (V : Type*) [Fintype V] [DecidableEq V] where
  
  E : Finset (V × V)
  
  u : V → V → ℝ
  
  c : V → V → ℝ
  
  symm : ∀ v w, (v, w) ∈ E ↔ (w, v) ∈ E
  
  cost_antisymm : ∀ v w, (v, w) ∈ E → c v w = -c w v
```

### 17. bregman（第 0 层）
6 篇，6 个文件，2 种写法 | 全局榜 第 17 | 领域：convex-optimization、convergence-rate、strong-convexity
采用：`BeckTeboulleMD.EMDA.bregman`，在 `Definitions.Def_BeckTeboulleMD_EMDA_Setting`
其他副本的名字：`bregman` 4、`bregmanDiv` 2

```lean
noncomputable def bregman {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]
    (ψ : E → ℝ) (x y : E) : ℝ :=
  ψ x - ψ y - fderiv ℝ ψ y (x - y)
```

### 18. Standing_5def（第 0 层）
12 篇，13 个文件，13 种写法 | 全局榜 第 18 | 领域：dynamic-programming、value-function、threshold-policy
采用：`SolarNonOwn.BizChoice.Standing`，在 `Definitions.Def_SolarNonOwn_BizChoice_ClosedForms`
其他副本的名字：`Standing` 13

```lean
def Standing (prm : Params) : Prop :=
  ModelAssumptions prm ∧ prm.beta < prm.r ∧ prm.alpha < Acon prm
```

### 19. Standing_ac66（第 0 层）
11 篇，14 个文件，12 种写法 | 全局榜 第 19 | 领域：nash-bargaining、value-function、subgame-perfect-equilibrium
采用：`SuspensionContract.AlwaysWork.Params.Standing`，在 `Definitions.Def_SuspensionContract_AlwaysWork_Setting`
其他副本的名字：`Standing` 14

```lean
def Standing : Prop :=
  (0 ≤ P.μlow ∧ P.μlow < P.μ) ∧ (0 < P.b ∧ P.b ≤ P.c) ∧ 0 < P.K ∧ (0 < P.r ∧ P.r ≤ P.ρ) ∧
    P.c < P.R * (P.μ - P.μlow)
```

### 20. IsSubmodular（第 0 层）
15 篇，3 个文件，2 种写法 | 全局榜 第 20 | 领域：approximation-algorithms、randomized-algorithms、probability
采用：`NonmonotoneSubmod.Shared.Submodular`，在 `Definitions.Def_NonmonotoneSubmod_Shared_Submodular`
其他副本的名字：`IsSubmodular` 2、`Submodular` 1

```lean
def Submodular {X : Type} [Fintype X] [DecidableEq X] (f : Finset X → ℝ) : Prop :=
  ∀ S T : Finset X, f (S ∪ T) + f (S ∩ T) ≤ f S + f T
```

### 21. DemandLaw（第 0 层）
6 篇，1 个文件，1 种写法 | 全局榜 第 21 | 领域：inventory、lost-sales、approximation
采用：`CappedBaseStock.DemandLaw`，在 `Definitions.Def_CappedBaseStock_Model`

```lean
structure DemandLaw where
  law : Measure NNReal
  probability : IsProbabilityMeasure law
  finiteMean : Integrable (fun d : NNReal => (d : ℝ)) law
  positiveMean : 0 < ∫ d : NNReal, (d : ℝ) ∂law
```

### 22. productMeasure（第 0 层）
20 篇，3 个文件，1 种写法 | 全局榜 第 22 | 领域：game-theory、nash-equilibrium、price-of-anarchy
采用：`OAI.KServer.PartitionProbabilities.productWeight`，在 `Definitions.Def_OAIQ17Ks000`
其他副本的名字：`productMeasure` 1、`productWeight` 1、`profileProb` 1

```lean
def productWeight (w : ∀ i, Ω i → ℝ) (o : ∀ i, Ω i) : ℝ := ∏ i, w i (o i)
```

### 23. Hpoly（第 0 层）
6 篇，1 个文件，1 种写法 | 全局榜 第 23 | 领域：polyhedra、network-flows
采用：`Hirsch.Hpoly`，在 `Definitions.Def_Hirsch_model`

```lean
def Hpoly {d n : ℕ} (a : Fin n → EuclideanSpace ℝ (Fin d)) (b : Fin n → ℝ) :
    Set (EuclideanSpace ℝ (Fin d)) :=
  {x | ∀ i, ⟪a i, x⟫ ≤ b i}
```

### 24. mean（第 0 层）
16 篇，18 个文件，1 种写法 | 全局榜 第 24 | 领域：newsvendor、supply-chain、queueing
采用：`SupplyChainTheory.meanDemand`，在 `Definitions.Def_SupplyChainTheory_contracts`
其他副本的名字：`mean` 7、`meanDemand` 2、`meanOf` 2、`claimMean` 1、`rhobar` 1

```lean
noncomputable def meanDemand (D : Measure ℝ) : ℝ := ∫ d, d ∂D
```

### 25. distFn（第 0 层）
7 篇，4 个文件，1 种写法 | 全局榜 第 25 | 领域：stochastic-dominance、inventory、regret
采用：`TailRiskSharing.VaRConv.distFn`，在 `Definitions.Def_TailRiskSharing_VaRConv_Setting`
其他副本的名字：`distFn` 2、`demandCdf` 1、`distFun` 1

```lean
noncomputable def distFn (P : Measure Ω) (X : Ω → ℝ) (x : ℝ) : ℝ := P.real {ω | X ω ≤ x}
```

### 26. Standing_99ef（第 0 层）
10 篇，11 个文件，11 种写法 | 全局榜 第 26 | 领域：nash-equilibrium、asymptotics、welfare
采用：`CropMSP.MarketUnc.Params.Standing`，在 `Definitions.Def_CropMSP_MarketUnc_Model`
其他副本的名字：`Standing` 11

```lean
def Params.Standing (P : Params) : Prop :=
  0 < P.α ∧ P.α < 1 / 2 ∧ 0 < P.θ ∧ 1 + P.θ < P.a ∧ tau0 P < 1
```

### 27. vmax（第 0 层）
30 篇，29 个文件，4 种写法 | 全局榜 第 27 | 领域：linear-convergence、optimal-stopping、scheduling
采用：`ImprovedLinBandits.UCBDelta.bestMean`，在 `Definitions.Def_ImprovedLinBandits_UCBDelta_armModel`
其他副本的名字：`vmax` 3、`top` 3、`lamMax` 2、`rMax` 2、`ymax` 2

```lean
noncomputable def bestMean {d : ℕ} (μ : Fin d → ℝ) : ℝ :=
  ⨆ i, μ i
```

### 28. Standing_fe70（第 0 层）
9 篇，9 个文件，9 种写法 | 全局榜 第 28 | 领域：comparative-statics、nash-equilibrium、subgame-perfect-equilibrium
采用：`CostlyPriceInterp.MarketEq.Params.Standing`，在 `Definitions.Def_CostlyPriceInterp_MarketEq_Model`
其他副本的名字：`Standing` 9

```lean
def Params.Standing (P : Params) : Prop :=
  0 < P.tv ∧ 0 < P.txi ∧ 0 < P.teps ∧ 0 < P.te ∧ 0 < P.tu ∧ 0 < P.teta ∧ 0 < P.gam
```

### 29. expectedPayoff（第 1 层）
17 篇，1 个文件，1 种写法 | 全局榜 第 29 | 领域：nash-equilibrium、game-theory、price-of-anarchy
采用：`AGT.expectedPayoff`，在 `Definitions.Def_agt_games`
建立在：`productMeasure`

```lean
def expectedPayoff (u : ι → (∀ i, S i) → ℝ) (σ : ∀ i, S i → ℝ) (i : ι) : ℝ :=
  ∑ s : ∀ j, S j, profileProb σ s * u i s
```

### 30. bundleUtility（第 0 层）
7 篇，3 个文件，1 种写法 | 全局榜 第 30 | 领域：price-of-anarchy、fair-division、potential-function
采用：`KellyStochasticNetworks.linkFlow`，在 `Definitions.Def_KellyStochasticNetworks_Wardrop`
其他副本的名字：`bundleUtility` 1、`rowVal` 1、`linkFlow` 1

```lean
def linkFlow {J R : ℕ} (A : Fin J → Fin R → ℝ) (x : Fin R → ℝ) (j : Fin J) : ℝ :=
  ∑ r, A j r * x r
```

### 31. IsStationary（第 1 层）
23 篇，16 个文件，10 种写法 | 全局榜 第 31 | 领域：markov-chain、markov-decision-process、concentration
采用：`MarkovMixing.IsStationary`，在 `Definitions.Def_mm_basic`
其他副本的名字：`IsStationary` 8、`IsStationaryDist` 6、`IsCentrality` 1、`IsStationaryDistribution` 1
建立在：`IsProbVec`

```lean
def IsStationary (P : Matrix V V ℝ) (π : V → ℝ) : Prop :=
  IsDist π ∧ Matrix.vecMul π P = π
```

### 32. Fbar（第 0 层）
4 篇，4 个文件，2 种写法 | 全局榜 第 32 | 领域：dynamic-pricing、revenue-management、concavity
采用：`FVRPricing.DecayBalancing.Fbar`，在 `Definitions.Def_FVRPricing_DecayBalancing_ReservationLaw`
其他副本的名字：`Fbar` 4

```lean
noncomputable def Fbar (f : ℝ → ℝ) (p : ℝ) : ℝ := ∫ s in Set.Ioi p, f s
```

### 33. c_a211（第 1 层）
7 篇，1 个文件，1 种写法 | 全局榜 第 33 | 领域：supply-chain、newsvendor、comparative-statics
采用：`SupplyChainTheory.ContractData.c`，在 `Definitions.Def_SupplyChainTheory_contracts`
建立在：`ContractData`

```lean
def c (P : ContractData) : ℝ := P.cs + P.cr
```

### 34. EConvex（第 0 层）
17 篇，11 个文件，3 种写法 | 全局榜 第 34 | 领域：convex-analysis、convex-optimization、stochastic-programming
采用：`DualityStability.WeakDuality.EpigraphConvex`，在 `Definitions.Def_DualityStability_WeakDuality_ConvexFunctions`
其他副本的名字：`EConvex` 5、`ConvexEpi` 2、`ConvexFn` 1、`EpiConvex` 1、`EpigraphConvex` 1

```lean
def EpigraphConvex (f : E → EReal) : Prop :=
  Convex ℝ {p : E × ℝ | f p.1 ≤ (p.2 : EReal)}
```

### 35. IsProper（第 0 层）
19 篇，15 个文件，9 种写法 | 全局榜 第 35 | 领域：nonconvex-optimization、convex-analysis、convex-optimization
采用：`NonconvexSplitting.Shared.IsProperFn`，在 `Definitions.Def_NonconvexSplitting_Shared_StandingAssumptions`
其他副本的名字：`IsProper` 4、`IsProperFn` 4、`EProper` 3、`IsProperConvex` 2、`ProperConvex` 2

```lean
def IsProperFn {X : Type*} (f : X → EReal) : Prop :=
  (∀ y, f y ≠ ⊥) ∧ ∃ y, f y ≠ ⊤
```

### 36. IsRegularSubgrad（第 0 层）
15 篇，1 个文件，1 种写法 | 全局榜 第 36 | 领域：nonconvex-optimization、value-function、linear-convergence
采用：`NonconvexSplitting.Shared.IsRegularSubgrad`，在 `Definitions.Def_NonconvexSplitting_Shared_LimitingSubdiff`

```lean
def IsRegularSubgrad {X : Type*} [NormedAddCommGroup X] [InnerProductSpace ℝ X]
    (f : X → EReal) (x v : X) : Prop :=
  f x ≠ ⊤ ∧ ∀ ε : ℝ, 0 < ε → ∀ᶠ z in 𝓝 x,
    f x + ((⟪v, z - x⟫_ℝ - ε * ‖z - x‖ : ℝ) : EReal) ≤ f z
```

### 37. Design（第 0 层）
3 篇，3 个文件，1 种写法 | 全局榜 第 37 | 领域：probability、mechanism-design、value-function
采用：`DiscServLine.SPT.Design`，在 `Definitions.Def_DiscServLine_SPT_Model`
其他副本的名字：`Design` 1、`Model` 1、`Triplet` 1

```lean
structure Design where
  lo : ℝ
  hi : ℝ
  μ : Measure ℝ
```

### 38. baseProfit（第 0 层）
5 篇，6 个文件，1 种写法 | 全局榜 第 38 | 领域：dynamic-pricing、stability、dynamic-programming
采用：`SLPEPricing.Regret.r`，在 `Definitions.Def_SLPEPricing_Regret_Model`
其他副本的名字：`baseProfit` 3、`revRate` 1、`revenue` 1、`cost` 1、`r` 1

```lean
def r (d : ℝ → ℝ) (p : ℝ) : ℝ := p * d p
```

### 39. ones（第 0 层）
12 篇，14 个文件，1 种写法 | 全局榜 第 39 | 领域：linear-programming、gaussian、queueing
采用：`RiskEU.OOSUVar.ones`，在 `Definitions.Def_RiskEU_OOSUVar_Setting`
其他副本的名字：`ones` 8、`d19` 1、`d6` 1、`eN` 1、`allOnes` 1

```lean
def ones (N : ℕ) : Fin N → ℝ := fun _ => 1
```

### 40. partialSum（第 0 层）
18 篇，14 个文件，2 种写法 | 全局榜 第 40 | 领域：poisson-process、regret、queueing
采用：`QueueingFundamentals.Foundations.arrivalTime`，在 `Definitions.Def_QueueingFundamentals_Foundations_ArrivalProcess`
其他副本的名字：`partialSum` 2、`S` 2、`arrival` 2、`nTilde` 1、`Nw` 1

```lean
def arrivalTime {Ω : Type*} (T : ℕ → Ω → ℝ) (n : ℕ) (ω : Ω) : ℝ :=
  ∑ i ∈ Finset.range n, T i ω
```

### 41. mnlObjective（第 0 层）
9 篇，1 个文件，1 种写法 | 全局榜 第 41 | 领域：multinomial-logit、assortment-optimization、revenue-management
采用：`ChoiceCDLP.MNL.mnlObjective`，在 `Definitions.Def_ChoiceCDLP_MNL_mnlObjective`

```lean
noncomputable def mnlObjective {ι : Type*} (v w : ι → ℝ) (v₀ : ℝ) (S : Finset ι) : ℝ :=
  (∑ j ∈ S, w j * v j) / (∑ j ∈ S, v j + v₀)
```

### 42. IsPolicy（第 0 层）
19 篇，11 个文件，4 种写法 | 全局榜 第 42 | 领域：markov-decision-process、reinforcement-learning、stochastic-approximation
采用：`FoundationsML.ReinforcementLearning.IsPolicy`，在 `Definitions.Def_FoundationsML_ReinforcementLearning_IsPolicy`
其他副本的名字：`IsPolicy` 8、`IsSelKernel` 1、`IsStationaryRandomized` 1、`IsUtilityProfile` 1

```lean
def IsPolicy {S A : Type*} [Fintype A] (π : S → A → ℝ) : Prop :=
  ∀ s : S, (∀ a : A, 0 ≤ π s a) ∧ ∑ a : A, π s a = 1
```

### 43. ListsJobs（第 0 层）
10 篇，4 个文件，1 种写法 | 全局榜 第 43 | 领域：scheduling、reduction、dynamic-programming
采用：`MooreLateJobs.Shared.IsSchedule`，在 `Definitions.Def_MooreLateJobs_Shared_completionTime`
其他副本的名字：`ListsJobs` 1、`IsOrdering` 1、`IsSchedule` 1、`IsTourOn` 1

```lean
def IsSchedule {ι : Type*} (J : Finset ι) (l : List ι) : Prop :=
  l.Nodup ∧ ∀ x, x ∈ l ↔ x ∈ J
```

### 44. IsMixed（第 1 层）
18 篇，2 个文件，1 种写法 | 全局榜 第 44 | 领域：game-theory、nash-equilibrium、price-of-anarchy
采用：`AGT.IsMixedProfile`，在 `Definitions.Def_agt_games`
其他副本的名字：`IsMixed` 1、`IsMixedProfile` 1
建立在：`IsProbVec`

```lean
def IsMixedProfile (σ : ∀ i, S i → ℝ) : Prop :=
  ∀ i, IsLottery (σ i)
```

### 45. StochasticBandit（第 0 层）
10 篇，1 个文件，1 种写法 | 全局榜 第 45 | 领域：concentration、regret、lower-bound
采用：`BanditAlgorithm.StochasticBandit`，在 `Definitions.Def_StochasticBandit`

```lean
structure StochasticBandit (k : ℕ) where
  
  P : Fin k → Measure ℝ
  
  prob : ∀ i, IsProbabilityMeasure (P i)
```

### 46. IsMixedNash（第 2 层）
12 篇，1 个文件，1 种写法 | 领域 nash-equilibrium 第 5 | 领域：nash-equilibrium、game-theory、price-of-anarchy
采用：`AGT.IsMixedNash`，在 `Definitions.Def_agt_games`
建立在：`expectedPayoff`、`IsProbVec`、`IsMixed`

```lean
def IsMixedNash (u : ι → (∀ i, S i) → ℝ) (σ : ∀ i, S i → ℝ) : Prop :=
  IsMixedProfile σ ∧
    ∀ i (τ : S i → ℝ), IsLottery τ →
      expectedPayoff u (Function.update σ i τ) i ≤ expectedPayoff u σ i
```

### 47. completionTime（第 1 层）
7 篇，1 个文件，1 种写法 | 领域 scheduling 第 2 | 领域：scheduling、reduction、dynamic-programming
采用：`MooreLateJobs.Shared.completionTime`，在 `Definitions.Def_MooreLateJobs_Shared_completionTime`
建立在：`completionAt`

```lean
def completionTime {ι : Type*} [DecidableEq ι] (t : ι → ℝ) (l : List ι) (j : ι) : ℝ :=
  completionAt t l (l.idxOf j)
```

### 48. Adj（第 0 层）
10 篇，1 个文件，1 种写法 | 全局榜 第 46 | 领域：probability、polyhedra、gaussian
采用：`Hirsch.Adj`，在 `Definitions.Def_Hirsch_model`

```lean
def Adj {E : Type*} [AddCommGroup E] [Module ℝ E] (P : Set E) (u v : E) : Prop :=
  u ≠ v ∧ IsExtreme ℝ P (segment ℝ u v)
```

### 49. LimitingSubdiff（第 1 层）
13 篇，1 个文件，1 种写法 | 全局榜 第 47 | 领域：nonconvex-optimization、linear-convergence、convex-analysis
采用：`NonconvexSplitting.Shared.LimitingSubdiff`，在 `Definitions.Def_NonconvexSplitting_Shared_LimitingSubdiff`
建立在：`IsRegularSubgrad`

```lean
def LimitingSubdiff {X : Type*} [NormedAddCommGroup X] [InnerProductSpace ℝ X]
    (f : X → EReal) (x : X) : Set X :=
  {v | f x ≠ ⊤ ∧ ∃ xs vs : ℕ → X,
    Tendsto xs atTop (𝓝 x) ∧ Tendsto (fun t => f (xs t)) atTop (𝓝 (f x)) ∧
    Tendsto vs atTop (𝓝 v) ∧ ∀ t, IsRegularSubgrad f (xs t) (vs t)}
```

### 50. WeakTendsto（第 0 层）
13 篇，4 个文件，3 种写法 | 领域 convex-optimization 第 2 | 领域：convex-optimization、primal-dual、convex-analysis
采用：`ThreeOpSplitting.Convergence.WeakTendsto`，在 `Definitions.Def_ThreeOpSplitting_Convergence_WeakConvergence`
其他副本的名字：`WeakTendsto` 2、`WeakConv` 2

```lean
def WeakTendsto {H : Type*} [NormedAddCommGroup H] [InnerProductSpace ℝ H]
    (u : ℕ → H) (x : H) : Prop :=
  ∀ y : H, Tendsto (fun k => ⟪u k, y⟫_ℝ) atTop (𝓝 ⟪x, y⟫_ℝ)
```

### 51. MDC（第 0 层）
4 篇，2 个文件，1 种写法 | 全局榜 第 48 | 领域：average-cost、dynamic-programming、markov-decision-process
采用：`SennottDP.AvgFinite.MDC`，在 `Definitions.Def_SennottDP_AvgFinite_Model`
其他副本的名字：`MDC` 2

```lean
structure MDC (S : Type*) (Act : Type*) [Countable S] where
  
  A : S → Finset Act
  
  A_nonempty : ∀ i, (A i).Nonempty
  
  C : S → Act → NNReal
  
  P : S → Act → S → ENNReal
  
  P_sum : ∀ i a, tsum_  j, P i a j = 1
```

### 52. binaryKL（第 0 层）
10 篇，5 个文件，1 种写法 | 领域 regret 第 3 | 领域：regret、lower-bound、concentration
采用：`RegretBandits.Stochastic.klBern`，在 `Definitions.Def_RegretBandits_Stochastic_klBernoulli`
其他副本的名字：`binaryKL` 1、`klBer` 1、`klBern` 1、`kl` 1、`bernoulliRelativeEntropy` 1

```lean
noncomputable def klBern (p q : ℝ) : ℝ :=
  p * Real.log (p / q) + (1 - p) * Real.log ((1 - p) / (1 - q))
```

### 53. transportCost（第 0 层）
13 篇，1 个文件，1 种写法 | 领域 distributionally-robust-optimization 第 1 | 领域：distributionally-robust-optimization、wasserstein、duality
采用：`RWPI.SqrtLasso.transportCost`，在 `Definitions.Def_RWPI_SqrtLasso_transportCost`

```lean
noncomputable def transportCost {Z : Type*} [MeasurableSpace Z] (c : Z → Z → ENNReal)
    (P Q : Measure Z) : ENNReal :=
  ⨅ (π : Measure (Z × Z)) (_ : IsProbabilityMeasure π ∧ π.map Prod.fst = P ∧ π.map Prod.snd = Q),
    ∫⁻ w, c w.1 w.2 ∂π
```

### 54. MDP（第 0 层）
4 篇，1 个文件，1 种写法 | 全局榜 第 49 | 领域：average-cost、markov-decision-process、inventory
采用：`FeinbergLiang.ACOE.MDP`，在 `Definitions.Def_FeinbergLiang_ACOE_MDP`

```lean
structure MDP (X A : Type*) [MeasurableSpace X] [MeasurableSpace A] where
  
  lower : ℝ
  
  cost : X → A → ENNReal
  
  q : Kernel (X × A) X
  [isMarkov : IsMarkovKernel q]
```

### 55. IndicatorVec（第 0 层）
23 篇，33 个文件，3 种写法 | 全局榜 第 50 | 领域：graph-theory、duality、linear-programming
采用：`ChvatalPolytopes.Perfect.incidenceVector`，在 `Definitions.Def_ChvatalPolytopes_Perfect_StablePolytope`
其他副本的名字：`IndicatorVec` 8、`incidenceVector` 4、`indicator` 4、`chi` 3、`indicatorVec` 2

```lean
def incidenceVector {V : Type*} [DecidableEq V] (s : Finset V) : V → ℝ :=
  fun u => if u ∈ s then 1 else 0
```

### 56. expect（第 0 层）
9 篇，1 个文件，1 种写法 | 全局榜 第 51 | 领域：stochastic-programming、distributionally-robust-optimization、risk-measures
采用：`DupacovaWets.Consistency.expect`，在 `Definitions.Def_DupacovaWets_Consistency_expect`

```lean
noncomputable def expect {Ξ : Type*} [MeasurableSpace Ξ] (Q : Measure Ξ) (g : Ξ → EReal) :
    EReal :=
  if ∫⁻ ξ, (g ξ).toENNReal ∂Q = ∞ then ⊤
  else ((∫⁻ ξ, (g ξ).toENNReal ∂Q : ENNReal) : EReal) - ((∫⁻ ξ, (-g ξ).toENNReal ∂Q : ENNReal) : EReal)
```

### 57. IsProj（第 0 层）
15 篇，14 个文件，4 种写法 | 全局榜 第 52 | 领域：strong-convexity、stochastic-optimization、regret
采用：`UnderstandingML.IsProjection`，在 `Definitions.Def_UnderstandingML_SGD`
其他副本的名字：`IsProj` 9、`IsNearestPoint` 2、`IsProjection` 2、`IsNearest` 1

```lean
def IsProjection (H : Set (Vec d)) (w v : Vec d) : Prop :=
  v ∈ H ∧ ∀ x ∈ H, ‖v - w‖ ≤ ‖x - w‖
```

### 58. nbr（第 0 层）
13 篇，19 个文件，1 种写法 | 全局榜 第 53 | 领域：multinomial-logit、assortment-optimization、revenue-management
采用：`RetailVariety.Structure.popularSet`，在 `Definitions.Def_RetailVariety_Structure_Model`
其他副本的名字：`nbr` 6、`prefixJobs` 2、`complete` 2、`prefixSet` 2、`baseSet` 1

```lean
def popularSet (n i : ℕ) : Finset (Fin n) :=
  Finset.univ.filter (fun j : Fin n => j.val < i)
```

### 59. totalDemand（第 0 层）
16 篇，22 个文件，1 种写法 | 全局榜 第 54 | 领域：scheduling、price-of-anarchy、dynamic-programming
采用：`OAI.BinPackingGap.FractionalCover.objective`，在 `Definitions.Def_BinPackingGap`
其他副本的名字：`totalDemand` 6、`total` 3、`objective` 1、`primalValue` 1、`tme` 1

```lean
def objective (w : C → ℝ) : ℝ := ∑ c, w c
```

### 60. IsStochastic（第 0 层）
14 篇，10 个文件，1 种写法 | 领域 markov-chain 第 3 | 领域：markov-chain、markov-decision-process、dynamic-programming
采用：`ObsCostMDP.WellPosed.IsStochastic`，在 `Definitions.Def_ObsCostMDP_WellPosed_OCM`
其他副本的名字：`IsStochastic` 6、`IsMarkovMatrix` 1、`IsRoutingMatrix` 1、`Stoch` 1、`IsTransitionMatrix` 1

```lean
def IsStochastic {X : Type*} [Fintype X] (P : Matrix X X ℝ) : Prop :=
  (∀ x y, 0 ≤ P x y) ∧ ∀ x, ∑ y, P x y = 1
```

### 61. IsIIDSample（第 0 层）
3 篇，3 个文件，1 种写法 | 领域 stochastic-programming 第 3 | 领域：sample-average-approximation、stochastic-programming、large-deviations
采用：`SolutionQuality.SRP.IsIIDSample`，在 `Definitions.Def_SolutionQuality_SRP_Setting`
其他副本的名字：`IsIIDSample` 3

```lean
def IsIIDSample {Ω : Type*} [MeasurableSpace Ω] (P : Measure Ω) (μ : Measure Ξ)
    (ξ : ℕ → Ω → Ξ) : Prop :=
  (∀ i, Measurable (ξ i)) ∧ iIndepFun ξ P ∧ ∀ i, P.map (ξ i) = μ
```

### 62. alpha（第 0 层）
12 篇，12 个文件，9 种写法 | 全局榜 第 55 | 领域：pricing、markov-decision-process、convex-optimization
采用：`MarketFreeze.Hetero.beta`，在 `Definitions.Def_MarketFreeze_Hetero_Model`
其他副本的名字：`alpha` 5、`beta` 3、`alphaAVC` 1、`alpha1` 1、`alpha2` 1

```lean
noncomputable def beta (n : ℝ) : ℝ := 1 / (1 + n)
```

### 63. clockLaw（第 0 层）
6 篇，7 个文件，2 种写法 | 领域 dynamic-pricing 第 2 | 领域：dynamic-pricing、revenue-management、probability
采用：`LimitedSwitching.HighProb.expLaw`，在 `Definitions.Def_LimitedSwitching_HighProb_Setting`
其他副本的名字：`clockLaw` 5、`expLaw` 1、`exponentialWeights` 1

```lean
noncomputable def expLaw (n : ℕ) : Measure (Fin n → ℝ) := Measure.pi (fun _ => expMeasure 1)
```

### 64. InducedTransition（第 0 层）
13 篇，1 个文件，1 种写法 | 领域 markov-decision-process 第 3 | 领域：markov-decision-process、reinforcement-learning、stochastic-approximation
采用：`FoundationsML.ReinforcementLearning.InducedTransition`，在 `Definitions.Def_FoundationsML_ReinforcementLearning_InducedTransition`

```lean
noncomputable def InducedTransition {S A : Type*} [Fintype A]
    (π : S → A → ℝ) (P : S → A → S → ℝ) (s s' : S) : ℝ :=
  ∑ a : A, π s a * P s a s'
```

### 65. RelStruct（第 0 层）
3 篇，1 个文件，1 种写法 | 全局榜 第 56 | 领域：无
采用：`PCSPBLPAff.Symmetric.RelStruct`，在 `Definitions.Def_PCSPBLPAff_Symmetric_Setting`

```lean
structure RelStruct (τ : Type) (ar : τ → ℕ) (A : Type) where
  rel : (R : τ) → Set (Fin (ar R) → A)
```

### 66. SetCoverInstance（第 0 层）
3 篇，1 个文件，1 种写法 | 领域 online-algorithms 第 1 | 领域：online-algorithms、primal-dual、competitive-ratio
采用：`OnlinePrimalDual.OnlineSetCover.SetCoverInstance`，在 `Definitions.Def_OnlinePrimalDual_OnlineSetCover_SetCoverInstance`

```lean
structure SetCoverInstance (E T : Type*) [Fintype E] [Fintype T] [DecidableEq T] where
  
  elemSets : E → Finset T
  
  c : T → ℝ
  hc_pos : ∀ t, 0 < c t
```

### 67. itoStepSum（第 0 层）
34 篇，2 个文件，1 种写法 | 领域 optimal-stopping 第 1 | 领域：optimal-stopping、stochastic-control、nash-equilibrium
采用：`EthierKurtz.itoStepSum`，在 `Definitions.Def_EthierKurtz_itoStepSum`
其他副本的名字：`itoStepSum` 2

```lean
noncomputable def itoStepSum (W : NNReal → Ω → ℝ) (t : NNReal) (n : ℕ)
    (a : ℕ → Ω → ℝ) (ω : Ω) : ℝ :=
  ∑ k ∈ Finset.range (2 ^ n), a k ω *
    (W (((k : NNReal) + 1) * t / (2 : NNReal) ^ n) ω -
      W ((k : NNReal) * t / (2 : NNReal) ^ n) ω)
```

### 68. Cell（第 0 层）
5 篇，6 个文件，1 种写法 | 全局榜 第 57 | 领域：gaussian、probability、linear-programming
采用：`NetInspect.Rate.ActEx`，在 `Definitions.Def_NetInspect_Rate_Model`
其他副本的名字：`Cell` 2、`ActEx` 1、`KConfig` 1、`JobType` 1、`DSet` 1

```lean
abbrev ActEx (α : Type*) (b : ℕ) := {X : Finset α // X.card = b}
```

### 69. cdfOf（第 0 层）
8 篇，7 个文件，2 种写法 | 领域 newsvendor 第 2 | 领域：newsvendor、regret、concentration
采用：`CrowdContest.Pooling.cdf`，在 `Definitions.Def_CrowdContest_Pooling_Density`
其他副本的名字：`cdfOf` 2、`noiseCDF` 2、`demandCDF` 1、`cdf` 1、`demandCdf` 1

```lean
noncomputable def cdf (ψ : ℝ → ℝ) (x : ℝ) : ℝ :=
  ∫ t in Set.Iic x, ψ t
```

### 70. Standing_cc85（第 0 层）
6 篇，6 个文件，6 种写法 | 全局榜 第 58 | 领域：threshold、monotonicity、bayesian-learning
采用：`NonExclEncroach.Channels.Standing`，在 `Definitions.Def_NonExclEncroach_Channels_Model`
其他副本的名字：`Standing` 6

```lean
def Standing (θ c : ℝ) : Prop := 0 < θ ∧ θ < 1 ∧ c0 θ < c ∧ c < c3 θ
```

### 71. supp（第 0 层）
18 篇，26 个文件，4 种写法 | 全局榜 第 59 | 领域：linear-programming、concentration、equilibrium
采用：`LeightonRao.Product.support`，在 `Definitions.Def_LeightonRao_Product_Setting`
其他副本的名字：`supp` 15、`SuppPosR` 2、`active` 2、`support` 2、`Mplus` 1

```lean
noncomputable def support (π : V → ℝ) : Finset V :=
  Finset.univ.filter (fun u => π u ≠ 0)
```

### 72. quadForm（第 0 层）
8 篇，5 个文件，3 种写法 | 领域 semidefinite-programming 第 4 | 领域：semidefinite-programming、robust-optimization、markov-decision-process
采用：`ConvexOptimization.quadForm`，在 `Definitions.Def_ConvexOptimization_quadraticForms`
其他副本的名字：`quadForm` 2、`quad` 2、`quadFn` 1

```lean
def quadForm {nn : ℕ} (F : Matrix (Fin nn) (Fin nn) ℝ)
    (g : Fin nn → ℝ) (h : ℝ) (x : Fin nn → ℝ) : ℝ :=
  x ⬝ᵥ F.mulVec x + 2 * (g ⬝ᵥ x) + h
```

### 73. tangentSpace（第 0 层）
6 篇，2 个文件，1 种写法 | 全局榜 第 60 | 领域：linear-algebra
采用：`ClarkeStrat.KL.tangentSpace`，在 `Definitions.Def_ClarkeStrat_KL_Setting`
其他副本的名字：`tangentSpace` 2

```lean
def tangentSpace {F : Type*} [NormedAddCommGroup F] [NormedSpace ℝ F] (M : Set F) (x : F) :
    Submodule ℝ F :=
  Submodule.span ℝ (tangentConeAt ℝ M x)
```

### 74. eExp（第 0 层）
11 篇，7 个文件，2 种写法 | 全局榜 第 62 | 领域：distributionally-robust-optimization、optimal-transport、duality
采用：`ModelRiskOT.Duality.extIntegral`，在 `Definitions.Def_ModelRiskOT_Duality_extIntegral`
其他副本的名字：`eExp` 3、`extIntegral` 2、`eMean` 1、`extExp` 1

```lean
noncomputable def extIntegral {X : Type*} [MeasurableSpace X] (ν : Measure X) (φ : X → EReal) :
    EReal :=
  ((∫⁻ x, (φ x).toENNReal ∂ν : ENNReal) : EReal) - ((∫⁻ x, (-φ x).toENNReal ∂ν : ENNReal) : EReal)
```

### 75. conj（第 0 层）
8 篇，5 个文件，2 种写法 | 领域 convex-analysis 第 3 | 领域：convex-analysis、convex-optimization、stochastic-programming
采用：`MoreauProx.Characterization.conj`，在 `Definitions.Def_MoreauProx_Characterization_GammaZero`
其他副本的名字：`conj` 5

```lean
noncomputable def conj {H : Type*} [NormedAddCommGroup H] [InnerProductSpace ℝ H]
    (f : H → EReal) (y : H) : EReal :=
  ⨆ x : H, ((⟪x, y⟫_ℝ : ℝ) : EReal) - f x
```

### 76. Theta（第 0 层）
13 篇，17 个文件，8 种写法 | 全局榜 第 63 | 领域：equilibrium、pricing、markov-decision-process
采用：`CyberShare.Sharing.pos`，在 `Definitions.Def_CyberShare_Sharing_Model`
其他副本的名字：`Theta` 5、`pos` 4、`theta1` 4、`theta2` 4、`theta` 3

```lean
def pos (x : ℝ) : ℝ := max x 0
```

### 77. CongestionGame（第 0 层）
4 篇，3 个文件，1 种写法 | 全局榜 第 64 | 领域：price-of-anarchy、nash-equilibrium、game-theory
采用：`CongestionPoA.AsymSum.CongestionGame`，在 `Definitions.Def_CongestionPoA_AsymSum_Model`
其他副本的名字：`CongestionGame` 3

```lean
structure CongestionGame (ι : Type*) (E : Type*) where
  
  strategies : ι → Finset (Finset E)
  
  latency : E → ℕ → ℝ
```

### 78. IsProjOnto（第 0 层）
7 篇，1 个文件，1 种写法 | 领域 stochastic-approximation 第 1 | 领域：stochastic-approximation、convergence-rate、optimization
采用：`SpectralProjGrad.Shared.IsProjOnto`，在 `Definitions.Def_SpectralProjGrad_Shared_IsProjOnto`

```lean
def IsProjOnto {n : ℕ} (Ω : Set (EuclideanSpace ℝ (Fin n)))
    (P : EuclideanSpace ℝ (Fin n) → EuclideanSpace ℝ (Fin n)) : Prop :=
  ∀ z : EuclideanSpace ℝ (Fin n), P z ∈ Ω ∧ ∀ y ∈ Ω, ‖z - P z‖ ≤ ‖z - y‖
```

### 79. hess（第 0 层）
5 篇，5 个文件，1 种写法 | 全局榜 第 65 | 领域：linear-algebra、nonconvex-optimization
采用：`NonconvexSplitting.Shared.hess`，在 `Definitions.Def_NonconvexSplitting_Shared_StandingAssumptions`
其他副本的名字：`hess` 3、`hessian` 2

```lean
noncomputable def hess {n : ℕ} (f : EuclideanSpace ℝ (Fin n) → ℝ)
    (x : EuclideanSpace ℝ (Fin n)) : EuclideanSpace ℝ (Fin n) →L[ℝ] EuclideanSpace ℝ (Fin n) :=
  fderiv ℝ (gradient f) x
```

### 80. BertsekasSSPModel（第 0 层）
4 篇，1 个文件，1 种写法 | 全局榜 第 66 | 领域：dynamic-programming、linear-programming、markov-decision-process
采用：`BertsekasSSPModel`，在 `Definitions.Def_BertsekasSSPModel`

```lean
structure BertsekasSSPModel (n : ℕ) (C : Type) [Fintype C] where
  U : Fin n → Finset C
  hU : ∀ i, (U i).Nonempty
  p : Fin n → C → Fin n → ℝ
  g : Fin n → C → ℝ
  hp_nonneg : ∀ i u j, 0 ≤ p i u j
  hp_sum : ∀ i, ∀ u ∈ U i, ∑ j, p i u j ≤ 1
```

### 81. revenue（第 1 层）
5 篇，6 个文件，3 种写法 | 领域 multinomial-logit 第 3 | 领域：multinomial-logit、assortment-optimization、regret
采用：`MNLTrisection.Adaptive.rev`，在 `Definitions.Def_MNLTrisection_Adaptive_Model`
其他副本的名字：`revenue` 2、`rev` 2、`single` 2
建立在：`mnlObjective`

```lean
noncomputable def rev {N : ℕ} (v r : Fin N → ℝ) (S : Finset (Fin N)) : ℝ :=
  mnlObjective v r 1 S
```

### 82. valueAtRisk（第 0 层）
5 篇，1 个文件，1 种写法 | 全局榜 第 67 | 领域：distributionally-robust-optimization、vehicle-routing、convexity
采用：`MultistageStochastic.valueAtRisk`，在 `Definitions.Def_MultistageStochastic_RiskFunctional`

```lean
noncomputable def valueAtRisk (P : Measure Ω) (Y : Ω → ℝ) (α : ℝ) : ℝ :=
  sInf {y : ℝ | ENNReal.ofReal α ≤ P {ω | Y ω ≤ y}}
```

### 83. IsDPolytope（第 0 层）
3 篇，5 个文件，1 种写法 | 全局榜 第 68 | 领域：无
采用：`Grunbaum2003.IsDPolytope`，在 `Definitions.Def_Grunbaum2003_IsDPolytope`
其他副本的名字：`IsDPolytope` 4、`auto_GRU_M05_PRESCRIBED_IsDPolytope` 1

```lean
def IsDPolytope {d : ℕ} (P : Set (Fin d → ℝ)) : Prop :=
  (∃ V : Set (Fin d → ℝ), V.Finite ∧ V.Nonempty ∧ P = convexHull ℝ V) ∧
    affineSpan ℝ P = ⊤
```

### 84. IsMonotoneOp（第 0 层）
10 篇，3 个文件，2 种写法 | 全局榜 第 69 | 领域：primal-dual、semidefinite-programming、convex-optimization
采用：`ThreeOpSplitting.Convergence.IsMonotoneOp`，在 `Definitions.Def_ThreeOpSplitting_Convergence_MonotoneOperators`
其他副本的名字：`IsMonotoneOp` 3

```lean
def IsMonotoneOp {H : Type*} [NormedAddCommGroup H] [InnerProductSpace ℝ H]
    (A : H → Set H) : Prop :=
  ∀ x y u v : H, u ∈ A x → v ∈ A y → 0 ≤ ⟪x - y, u - v⟫_ℝ
```

### 85. mms（第 0 层）
4 篇，1 个文件，1 种写法 | 领域 fair-division 第 1 | 领域：fair-division、mechanism-design
采用：`LittleCharity.MMS.mms`，在 `Definitions.Def_LittleCharity_MMS_Setting`

```lean
noncomputable def mms {m : ℕ} (w : Finset (Fin m) → ℝ) (k : ℕ)
    (S : Finset (Fin m)) : ℝ :=
  ⨆ f : Fin m → Fin k, ⨅ j : Fin k, w (S.filter (fun g => f g = j))
```

### 86. beta（第 0 层）
20 篇，4 个文件，4 种写法 | 领域 fixed-point 第 1 | 领域：fixed-point、variational-inequality、probability
采用：`OAI.PettyProjection.Scalar.beta`，在 `Definitions.Def_OAIQWPP000`
其他副本的名字：`beta` 3、`beta8` 1

```lean
def beta (n : ℕ) : ℝ := if n = 4 then 1 / 2 else 2 / 3
```

### 87. edgesWithin（第 0 层）
3 篇，3 个文件，2 种写法 | 领域 graph-theory 第 2 | 领域：graph-theory、spectral-graph-theory、matching
采用：`AlonMilman.Diameter.edgesWithin`，在 `Definitions.Def_AlonMilman_Diameter_edgesWithin`
其他副本的名字：`edgesWithin` 2、`inducedEdges` 1

```lean
def edgesWithin {V : Type*} [Fintype V] [DecidableEq V]
    (G : SimpleGraph V) [DecidableRel G.Adj] (A : Finset V) : Finset (Sym2 V) :=
  G.edgeFinset ∩ A.sym2
```

### 88. Poly（第 0 层）
20 篇，13 个文件，4 种写法 | 全局榜 第 73 | 领域：robust-optimization、linear-programming、concavity
采用：`LinearOptimization.polyhedron`，在 `Definitions.Def_Polyhedron`
其他副本的名字：`Poly` 9、`polyhedron` 4

```lean
def polyhedron {m n : ℕ} (A : Matrix (Fin m) (Fin n) ℝ) (b : Fin m → ℝ) :
    Set (Fin n → ℝ) :=
  {x | b ≤ A.mulVec x}
```

### 89. Policy（第 0 层）
4 篇，4 个文件，2 种写法 | 全局榜 第 74 | 领域：dynamic-programming、gittins-index、markov-decision-process
采用：`SatiaLave.MaxMin.Policy`，在 `Definitions.Def_SatiaLave_MaxMin_Model`
其他副本的名字：`Policy` 2、`Blocks` 1、`Selector` 1

```lean
abbrev Policy (S : Type*) (D : S → Type*) := (i : S) → D i
```

### 90. objective（第 0 层）
6 篇，4 个文件，1 种写法 | 全局榜 第 75 | 领域：lyapunov-function、stochastic-optimization、convex-analysis
采用：`SAGA.Convex.fAvg`，在 `Definitions.Def_SAGA_Convex_finiteSum`
其他副本的名字：`objective` 2、`fbar` 1、`fAvg` 1

```lean
noncomputable def fAvg {d n : ℕ} (f : Fin n → EuclideanSpace ℝ (Fin d) → ℝ)
    (x : EuclideanSpace ℝ (Fin d)) : ℝ :=
  (1 / (n : ℝ)) * ∑ i, f i x
```

### 91. Standing_ee63（第 0 层）
6 篇，6 个文件，6 种写法 | 全局榜 第 76 | 领域：asymptotics、subgame-perfect-equilibrium、inventory
采用：`ValueTrial.Asymptotic.Params.Standing`，在 `Definitions.Def_ValueTrial_Asymptotic_Model`
其他副本的名字：`Standing` 6

```lean
def Params.Standing (θ : Params) : Prop :=
  0 ≤ θ.pN ∧ θ.pN ≤ 1 / 2 ∧ 0 < θ.sigX ∧ 0 < θ.n0 ∧ 0 ≤ θ.c ∧ (θ.don = 0 ∨ θ.don = 1) ∧
    0 ≤ θ.IN ∧ 0 ≤ θ.IS ∧ 0 < θ.zeta ∧ 0 ≤ θ.Del ∧ 0 ≤ θ.rho ∧ θ.rho < 1
```

### 92. StationaryMDP（第 0 层）
3 篇，1 个文件，1 种写法 | 全局榜 第 77 | 领域：markov-decision-process、linear-programming、dynamic-programming
采用：`MarkovDecisionProcesses.StationaryMDP`，在 `Definitions.Def_MarkovDecisionProcesses_AverageReward`

```lean
structure StationaryMDP (S A : Type*) [Fintype S] [Fintype A] where
  
  admissible : S → Finset A
  admissible_nonempty : ∀ s, (admissible s).Nonempty
  
  reward : S → A → ℝ
  
  trans : S → A → S → ℝ
  trans_nonneg : ∀ s a j, 0 ≤ trans s a j
  trans_sum : ∀ s a, ∑ j, trans s a j = 1
```

### 93. wassersteinDistance（第 0 层）
15 篇，2 个文件，2 种写法 | 领域 optimal-transport 第 3 | 领域：wasserstein、distributionally-robust-optimization、mean-field-games
采用：`WassersteinDRO.Duality.wassersteinDistance`，在 `Definitions.Def_WassersteinDRO_Duality_wassersteinDistance`
其他副本的名字：`wassersteinDistance` 2

```lean
noncomputable def wassersteinDistance {E : Type*} [MeasurableSpace E] [NormedAddCommGroup E]
    (p : ℝ) (Q Q' : Measure E) : ENNReal :=
  (⨅ (π : Measure (E × E)) (_ : π.map Prod.fst = Q ∧ π.map Prod.snd = Q'),
      ∫⁻ x : E × E, ENNReal.ofReal (‖x.1 - x.2‖ ^ p) ∂π) ^ (1 / p)
```

### 94. PolicyValue（第 2 层）
10 篇，1 个文件，1 种写法 | 全局榜 第 78 | 领域：reinforcement-learning、markov-decision-process、dynamic-programming
采用：`FoundationsML.ReinforcementLearning.PolicyValue`，在 `Definitions.Def_FoundationsML_ReinforcementLearning_PolicyValue`
建立在：`InducedReward`、`OccupationDist`

```lean
noncomputable def PolicyValue {S A : Type*} [Fintype S] [DecidableEq S] [Fintype A]
    (π : S → A → ℝ) (P : S → A → S → ℝ) (Er : S → A → ℝ) (γ : ℝ) (s : S) : ℝ :=
  tsum_  t : ℕ, γ ^ t * ∑ s' : S, OccupationDist π P s t s' * InducedReward π Er s'
```

### 95. Edge（第 0 层）
8 篇，10 个文件，5 种写法 | 全局榜 第 79 | 领域：nash-equilibrium、linear-programming、probability
采用：`OAI.PerfectMatchingPSD.Edge`，在 `Definitions.Def_MatchingPSD`
其他副本的名字：`Edge` 5、`Pair` 3、`Pairs` 1、`Interaction` 1

```lean
abbrev Edge (n : ℕ) := {p : Fin n × Fin n // p.1 < p.2}
```

### 96. feasible（第 0 层）
5 篇，5 个文件，2 种写法 | 领域 assortment-optimization 第 3 | 领域：assortment-optimization、multinomial-logit、regret
采用：`CustAssort.Value.feasible`，在 `Definitions.Def_CustAssort_Value_Setting`
其他副本的名字：`feasible` 2、`cardFamily` 1、`sizeFeasible` 1、`assortments` 1

```lean
def feasible (n K : ℕ) : Finset (Finset (Fin n)) :=
  Finset.univ.filter (fun S => S.card ≤ K)
```

### 97. L2F（第 0 层）
21 篇，1 个文件，1 种写法 | 领域 stochastic-control 第 1 | 领域：stochastic-control、mean-field-games、value-function
采用：`Peng1990.SMP.L2F`，在 `Definitions.Def_Peng1990_SMP_Stochastic`

```lean
def L2F {E : Type*} [NormedAddCommGroup E] (𝓕 : Filtration NNReal mΩ) (P : Measure Ω)
    (T : NNReal) (φ : NNReal → Ω → E) : Prop :=
  IsStronglyProgressive 𝓕 φ ∧
    ∫⁻ ω, ∫⁻ s in Set.Icc (0 : ℝ) T, ‖φ s.toNNReal ω‖ₑ ^ 2 ∂volume ∂P < ⊤
```

### 98. piMin（第 0 层）
15 篇，19 个文件，3 种写法 | 全局榜 第 80 | 领域：linear-programming、best-response、concentration
采用：`LogSobolevMC.LowerBound.piMin`，在 `Definitions.Def_LogSobolevMC_LowerBound_Setting`
其他副本的名字：`piMin` 3、`vmin` 3、`ymin` 2、`projectLevel` 1、`pmin` 1

```lean
def piMin (π : V → ℝ) : ℝ :=
  ⨅ x, π x
```

### 99. bundle（第 0 层）
7 篇，14 个文件，1 种写法 | 全局榜 第 81 | 领域：fair-division、mechanism-design、scheduling
采用：`TwoDegenerateGraphs.classificationGroup`，在 `Definitions.Def_CompactnessAndDegeneracy`
其他副本的名字：`bundle` 3、`nbhd` 3、`taskSet` 2、`colorSet` 2、`allocBundle` 1

```lean
noncomputable def classificationGroup
    {ι γ : Type*} [Fintype ι] [DecidableEq γ]
    (classify : ι → γ) (group : γ) : Finset ι :=
  Finset.univ.filter (fun index => classify index = group)
```

### 100. completionAt（第 0 层）
7 篇，1 个文件，1 种写法 | 全局榜 第 82 | 领域：scheduling、reduction、dynamic-programming
采用：`MooreLateJobs.Shared.completionAt`，在 `Definitions.Def_MooreLateJobs_Shared_completionTime`

```lean
def completionAt {ι : Type*} (t : ι → ℝ) (l : List ι) (k : ℕ) : ℝ :=
  ((l.take (k + 1)).map t).sum
```

### 101. MarkovBanditHistory（第 0 层）
3 篇，1 个文件，1 种写法 | 领域 bandits 第 1 | 领域：bandits、gittins-index、optimal-stopping
采用：`BanditAlgorithm.MarkovBanditHistory`，在 `Definitions.Def_GittinsIndex`

```lean
abbrev MarkovBanditHistory (k : ℕ) (S : Type*) (n : ℕ) :=
  (Fin n → (Fin k → S) × Fin k) × (Fin k → S)
```

### 102. sigma（第 0 层）
16 篇，10 个文件，1 种写法 | 领域 heavy-traffic 第 1 | 领域：heavy-traffic、queueing、probability
采用：`BellWilliams2001.ThresholdPolicy.partialSum`，在 `Definitions.Def_BellWilliams2001_ThresholdPolicy_Paths`
其他副本的名字：`partialSum` 4、`A` 1、`sigma` 1、`ackAttemptRate` 1、`Lsum` 1

```lean
def partialSum (x : ℕ → ℝ) (n : ℕ) : ℝ :=
  ∑ i ∈ Finset.Icc 1 n, x i
```

### 103. IsDesingularizer（第 0 层）
6 篇，1 个文件，1 种写法 | 领域 nonconvex-optimization 第 4 | 领域：nonconvex-optimization、convex-optimization
采用：`NonconvexSplitting.ADMMKL.IsDesingularizer`，在 `Definitions.Def_NonconvexSplitting_ADMMKL_KLProperty`

```lean
def IsDesingularizer (η : ℝ) (φ : ℝ → ℝ) : Prop :=
  ContinuousOn φ (Set.Ico 0 η) ∧ ConcaveOn ℝ (Set.Ico 0 η) φ ∧
    (∀ s ∈ Set.Ico 0 η, 0 ≤ φ s) ∧ φ 0 = 0 ∧
    ContDiffOn ℝ 1 φ (Set.Ioo 0 η) ∧ ∀ s ∈ Set.Ioo 0 η, 0 < deriv φ s
```

### 104. OccupationDist（第 1 层）
10 篇，1 个文件，1 种写法 | 领域 reinforcement-learning 第 5 | 领域：reinforcement-learning、markov-decision-process、dynamic-programming
采用：`FoundationsML.ReinforcementLearning.OccupationDist`，在 `Definitions.Def_FoundationsML_ReinforcementLearning_OccupationDist`
建立在：`InducedTransition`

```lean
noncomputable def OccupationDist {S A : Type*} [Fintype S] [DecidableEq S] [Fintype A]
    (π : S → A → ℝ) (P : S → A → S → ℝ) (s0 : S) : ℕ → S → ℝ
  | 0 => fun s => if s = s0 then 1 else 0
  | (t + 1) => fun s' => ∑ s : S, OccupationDist π P s0 t s * InducedTransition π P s s'
```

### 105. poissonPmf（第 0 层）
11 篇，10 个文件，6 种写法 | 全局榜 第 84 | 领域：revenue-management、queueing、inventory
采用：`ServiceParts.StockLevels.poissonPmf`，在 `Definitions.Def_ServiceParts_StockLevels_Basic`
其他副本的名字：`poissonPmf` 3、`poissonProb` 2、`poissonWeight` 1、`poissonPMF` 1、`poisPmf` 1

```lean
noncomputable def poissonPmf (a : ℝ) (x : ℕ) : ℝ :=
  Real.exp (-a) * a ^ x / (x.factorial : ℝ)
```

### 106. specRad（第 0 层）
3 篇，2 个文件，2 种写法 | 全局榜 第 85 | 领域：spectral-graph-theory、graph-theory
采用：`WangKangXue.SpectralTuran.specRad`，在 `Definitions.Def_WangKangXue_SpectralTuran_specRad`
其他副本的名字：`specRad` 2

```lean
noncomputable def specRad {V : Type*} [Fintype V] [DecidableEq V] (G : SimpleGraph V) : ℝ := by
  classical
  exact
    if h : 0 < Fintype.card V then
      (G.isHermitian_adjMatrix ℝ).eigenvalues₀ ⟨0, h⟩
    else 0
```

### 107. specNorm（第 0 层）
18 篇，20 个文件，12 种写法 | 全局榜 第 86 | 领域：convex-optimization、semidefinite-programming、linear-convergence
采用：`SparseApprox.Greedy.opNorm2`，在 `Definitions.Def_SparseApprox_Greedy_Basic`
其他副本的名字：`specNorm` 8、`opNorm` 4、`sigmaMax` 2、`matNorm` 2、`spectralNorm` 2

```lean
noncomputable def opNorm2 {ι κ : Type*} [Fintype ι] [Fintype κ] [DecidableEq κ]
    (P : Matrix ι κ ℝ) : ℝ :=
  ‖LinearMap.toContinuousLinearMap (Matrix.toEuclideanLin P)‖
```

### 108. BanditPolicy（第 0 层）
8 篇，1 个文件，1 种写法 | 全局榜 第 87 | 领域：concentration、lower-bound
采用：`BanditAlgorithm.BanditPolicy`，在 `Definitions.Def_BanditPolicy`

```lean
structure BanditPolicy (k : ℕ) where
  
  select : (n : ℕ) → Kernel (BanditHistory k n) (Fin k)
  
  markov : ∀ n, IsMarkovKernel (select n)
```

### 109. dom（第 0 层）
7 篇，7 个文件，1 种写法 | 领域 convergence 第 1 | 领域：convergence、convex-analysis、variational-inequality
采用：`TsengBCD.Stationary.dom`，在 `Definitions.Def_TsengBCD_Stationary_Setting`
其他副本的名字：`dom` 3、`effDom` 2、`edom` 2

```lean
def dom {V : Type*} (h : V → EReal) : Set V := {x | h x ≠ ⊤}
```

### 110. risk（第 0 层）
10 篇，12 个文件，2 种写法 | 领域 learning-theory 第 2 | 领域：learning-theory、regret、online-learning
采用：`OnlineLearningOCO.OnlineToBatch.risk`，在 `Definitions.Def_OnlineLearningOCO_OnlineToBatch_Setting`
其他副本的名字：`risk` 8、`expectedLoss` 2、`objective` 1、`expectedCost` 1

```lean
noncomputable def risk {E Ψ : Type*} [MeasurableSpace Ψ] (Q : Measure Ψ) (c : E → Ψ → ℝ) (w : E) : ℝ :=
  ∫ ψ, c w ψ ∂Q
```

### 111. expectIdx（第 0 层）
5 篇，1 个文件，1 种写法 | 领域 stochastic-optimization 第 1 | 领域：stochastic-optimization、lyapunov-function、convex-analysis
采用：`SAGA.Convex.expectIdx`，在 `Definitions.Def_SAGA_Convex_sagaRun`

```lean
noncomputable def expectIdx (n k : ℕ) (g : (Fin k → Fin n) → ℝ) : ℝ :=
  (1 / (n : ℝ) ^ k) * ∑ js, g js
```

### 112. empiricalMeasure（第 0 层）
16 篇，10 个文件，2 种写法 | 领域 wasserstein 第 1 | 领域：wasserstein、distributionally-robust-optimization、duality
采用：`WassersteinDRO.Duality.empiricalDistribution`，在 `Definitions.Def_WassersteinDRO_Duality_empiricalDistribution`
其他副本的名字：`empiricalMeasure` 3、`empirical` 2、`empMeasure` 2、`empiricalDistribution` 2、`empMeas` 1

```lean
noncomputable def empiricalDistribution {E : Type*} [MeasurableSpace E] {N : ℕ}
    (ξhat : Fin N → E) : Measure E :=
  (N : ENNReal)⁻¹ • ∑ i, Measure.dirac (ξhat i)
```

### 113. Standing_b894（第 0 层）
6 篇，6 个文件，6 种写法 | 全局榜 第 88 | 领域：pricing、equilibrium、convexity
采用：`EndoCredit.Baseline.Params.Standing`，在 `Definitions.Def_EndoCredit_Baseline_Model`
其他副本的名字：`Standing` 6

```lean
def Params.Standing (p : Params) : Prop :=
  p.Core ∧ 0 < p.delta ∧ p.delta ≤ deltaBar p
```

### 114. cdf（第 0 层）
5 篇，6 个文件，1 种写法 | 全局榜 第 89 | 领域：stochastic-control、network-flows、approximation
采用：`ScarceTesting.PerfectTest.cdf`，在 `Definitions.Def_ScarceTesting_PerfectTest_Setting`
其他副本的名字：`cdf` 2、`Wbar` 1、`cumRate` 1、`edgeCost` 1、`Lambda` 1

```lean
def cdf (f : ℝ → ℝ) (x : ℝ) : ℝ := ∫ t in (0:ℝ)..x, f t
```

### 115. sqNorm（第 0 层）
16 篇，16 个文件，3 种写法 | 全局榜 第 90 | 领域：concentration、fixed-point、spectral-graph-theory
采用：`RegMCBSDE.Simulation.sqn`，在 `Definitions.Def_RegMCBSDE_Simulation_Setting`
其他副本的名字：`sqNorm` 7、`euclideanNormSq` 1、`SqNorm` 1、`lyapunovL` 1、`l2NormSq` 1

```lean
def sqn {ι : Type*} [Fintype ι] (x : ι → ℝ) : ℝ := ∑ i, x i ^ 2
```

### 116. logMGF（第 0 层）
5 篇，1 个文件，1 种写法 | 领域 large-deviations 第 1 | 领域：large-deviations、sample-average-approximation、stochastic-programming
采用：`BellWilliams2001.ThresholdPolicy.logMGF`，在 `Definitions.Def_BellWilliams2001_ThresholdPolicy_LargeDeviation`

```lean
noncomputable def logMGF {Ω : Type*} [MeasurableSpace Ω] (P : Measure Ω) (ζ : Ω → ℝ) (l : ℝ) :
    EReal :=
  ENNReal.log (∫⁻ ω, ENNReal.ofReal (Real.exp (l * ζ ω)) ∂P)
```

### 117. nashProd（第 0 层）
5 篇，5 个文件，1 种写法 | 领域 nash-bargaining 第 1 | 领域：nash-bargaining、concavity
采用：`PriceMatchNeg.Symmetric.nashProd`，在 `Definitions.Def_PriceMatchNeg_Symmetric_NashBargain`
其他副本的名字：`nashProd` 3、`nashProduct` 2

```lean
noncomputable def nashProd (θ u v : ℝ) : ℝ := u ^ θ * v ^ (1 - θ)
```

### 118. proj（第 0 层）
3 篇，4 个文件，3 种写法 | 全局榜 第 91 | 领域：variational-inequality、convex-analysis
采用：`CalamaiMore.Convergence.proj`，在 `Definitions.Def_CalamaiMore_Convergence_proj`
其他副本的名字：`proj` 4

```lean
noncomputable def proj (Ω : Set E) (x : E) : E :=
  nearestPoint Ω x
```

### 119. IsMaximalMonotone（第 1 层）
10 篇，3 个文件，2 种写法 | 全局榜 第 92 | 领域：primal-dual、semidefinite-programming、convex-optimization
采用：`ThreeOpSplitting.Convergence.IsMaximalMonotone`，在 `Definitions.Def_ThreeOpSplitting_Convergence_MonotoneOperators`
其他副本的名字：`IsMaximalMonotone` 3
建立在：`IsMonotoneOp`

```lean
def IsMaximalMonotone {H : Type*} [NormedAddCommGroup H] [InnerProductSpace ℝ H]
    (A : H → Set H) : Prop :=
  IsMonotoneOp A ∧ ∀ A' : H → Set H, IsMonotoneOp A' → (∀ x, A x ⊆ A' x) → A' = A
```

### 120. Parameters（第 0 层）
6 篇，2 个文件，1 种写法 | 全局榜 第 94 | 领域：inventory、lost-sales、approximation
采用：`CappedBaseStock.Parameters`，在 `Definitions.Def_CappedBaseStock_Model`
其他副本的名字：`Parameters` 1、`Params` 1

```lean
structure Parameters where
  L : ℕ
  leadTime_pos : 1 ≤ L
  h : ℝ
  p : ℝ
  holding_pos : 0 < h
  penalty_pos : 0 < p
```

### 121. castVec（第 0 层）
7 篇，9 个文件，1 种写法 | 全局榜 第 95 | 领域：linear-programming、convex-optimization、combinatorics
采用：`SteinitzExchange.Duality.toReal`，在 `Definitions.Def_SteinitzExchange_Duality_IntegralBaseSet`
其他副本的名字：`castVec` 3、`toReal` 3、`EmbedZR` 2、`realVec` 1

```lean
def toReal {V : Type*} (x : V → ℤ) : V → ℝ :=
  fun v => (x v : ℝ)
```

### 122. histFin（第 0 层）
6 篇，4 个文件，1 种写法 | 领域 average-cost 第 1 | 领域：average-cost、markov-decision-process、inventory
采用：`FeinbergLiang.ACOE.histFin`，在 `Definitions.Def_FeinbergLiang_ACOE_MDP`
其他副本的名字：`histFin` 4

```lean
def histFin (t : ℕ) (h : Π _ : Finset.Iic t, X × A) : Fin (t + 1) → X × A :=
  fun j => h ⟨j.val, Finset.mem_Iic.mpr (Nat.lt_succ_iff.mp j.isLt)⟩
```

### 123. wardropFeasible（第 0 层）
4 篇，1 个文件，1 种写法 | 领域 price-of-anarchy 第 7 | 领域：price-of-anarchy、nash-equilibrium、asymptotics
采用：`KellyStochasticNetworks.wardropFeasible`，在 `Definitions.Def_KellyStochasticNetworks_Wardrop`

```lean
def wardropFeasible {R Sd : ℕ} (s : Fin R → Fin Sd) (f : Fin Sd → ℝ) : Set (Fin R → ℝ) :=
  {x | (∀ r, 0 ≤ x r) ∧ ∀ σ, (∑ r ∈ Finset.univ.filter (fun r => s r = σ), x r) = f σ}
```

### 124. SupermodularOn（第 0 层）
11 篇，1 个文件，1 种写法 | 全局榜 第 96 | 领域：comparative-statics、inventory、fixed-point
采用：`Supermodularity.Monotonicity.SupermodularOn`，在 `Definitions.Def_Supermodularity_Monotonicity_SupermodularOn`

```lean
def SupermodularOn {X : Type*} [Lattice X] (f : X → ℝ) (S : Set X) : Prop :=
  ∀ ⦃x : X⦄, x ∈ S → ∀ ⦃y : X⦄, y ∈ S → f x + f y ≤ f (x ⊔ y) + f (x ⊓ y)
```

### 125. IsFeasible（第 1 层）
4 篇，1 个文件，1 种写法 | 领域 scheduling 第 4 | 领域：scheduling、dynamic-programming
采用：`LawlerPrec.MinMax.IsFeasible`，在 `Definitions.Def_LawlerPrec_MinMax_IsFeasible`
建立在：`ListsJobs`

```lean
def IsFeasible {ι : Type*} (prec : ι → ι → Prop) (J : Finset ι) (l : List ι) : Prop :=
  MooreLateJobs.Shared.IsSchedule J l ∧ l.Pairwise (fun x y => ¬ prec y x)
```

### 126. delta（第 0 层）
4 篇，5 个文件，3 种写法 | 全局榜 第 97 | 领域：inventory、competitive-ratio、revenue-management
采用：`ServiceParts.StockLevels.fdiff`，在 `Definitions.Def_ServiceParts_StockLevels_Basic`
其他副本的名字：`delta` 3、`fdiff` 1、`Delta` 1、`fdiff2` 1

```lean
def fdiff (f : ℕ → ℝ) (s : ℕ) : ℝ := f (s + 1) - f s
```

### 127. IsCadlag（第 0 层）
9 篇，3 个文件，3 种写法 | 全局榜 第 98 | 领域：queueing、heavy-traffic、stochastic-control
采用：`BellWilliams2001.ThresholdPolicy.IsCadlag`，在 `Definitions.Def_BellWilliams2001_ThresholdPolicy_Paths`
其他副本的名字：`IsCadlag` 2、`IsCadlag01` 1

```lean
def IsCadlag (x : ℝ → ℝ) : Prop :=
  (∀ t : ℝ, 0 ≤ t → ContinuousWithinAt x (Set.Ici t) t) ∧
  (∀ t : ℝ, 0 < t → ∃ l : ℝ, Tendsto x (𝓝[<] t) (𝓝 l))
```

### 128. IsRanking（第 0 层）
5 篇，6 个文件，2 种写法 | 全局榜 第 99 | 领域：approximation-algorithms、linear-programming、online-algorithms
采用：`RoundRobinEq.CancelableBluff.IsRanking`，在 `Definitions.Def_RoundRobinEq_CancelableBluff_Setting`
其他副本的名字：`IsRanking` 3、`IsOrder` 2、`IsTour` 1

```lean
def IsRanking {M : Type*} (l : List M) : Prop :=
  l.Nodup ∧ ∀ g, g ∈ l
```

### 129. column（第 0 层）
5 篇，4 个文件，1 种写法 | 全局榜 第 100 | 领域：linear-programming、nonsmooth-analysis、convergence
采用：`CandesTao.Decoding.column`，在 `Definitions.Def_CandesTao_Decoding_RestrictedIsometry`
其他副本的名字：`column` 1、`direction` 1、`normal` 1、`col` 1

```lean
def column {p m : ℕ} (F : Matrix (Fin p) (Fin m) ℝ) (j : Fin m) : Fin p → ℝ :=
  fun i => F i j
```

### 130. PhiInvReal（第 1 层）
7 篇，5 个文件，1 种写法 | 领域 gaussian 第 2 | 领域：gaussian、strong-convexity、semidefinite-programming
采用：`Cohen2019.Robust.PhiInvReal`，在 `Definitions.Def_Cohen2019_Robust_Phi`
其他副本的名字：`PhiInvReal` 1、`gaussQuantile` 1、`stdQuantile` 1、`PhiInv` 1、`normalQuantile` 1
建立在：`Phi`

```lean
noncomputable def PhiInvReal (p : ℝ) : ℝ := sInf {t : ℝ | p ≤ Phi t}
```

### 131. markovChainStep（第 0 层）
7 篇，1 个文件，1 种写法 | 领域 gittins-index 第 1 | 领域：gittins-index、bandits、markov-chain
采用：`BanditAlgorithm.markovChainStep`，在 `Definitions.Def_GittinsIndex`

```lean
noncomputable def markovChainStep (P : Kernel S S) (n : ℕ) :
    Kernel (Π _i : Finset.Iic n, S) S :=
  P.comap (fun ω ↦ ω ⟨n, Finset.mem_Iic.2 le_rfl⟩) (measurable_pi_apply _)
```

### 132. mean_0642（第 1 层）
6 篇，1 个文件，1 种写法 | 领域 lost-sales 第 3 | 领域：inventory、lost-sales、approximation
采用：`CappedBaseStock.mean`，在 `Definitions.Def_CappedBaseStock_Model`
建立在：`DemandLaw`

```lean
def mean (P : DemandLaw) : ℝ := ∫ d : NNReal, (d : ℝ) ∂P.law
```

### 133. IsItoIntegral（第 2 层）
21 篇，1 个文件，1 种写法 | 领域 mean-field-games 第 4 | 领域：stochastic-control、mean-field-games、value-function
采用：`Peng1990.SMP.IsItoIntegral`，在 `Definitions.Def_Peng1990_SMP_Stochastic`
建立在：`eval`、`SimpleIntegrand`、`L2F`

```lean
def IsItoIntegral (𝓕 : Filtration NNReal mΩ) (P : Measure Ω) (T : NNReal)
    (W : NNReal → Ω → ℝ) (H : NNReal → Ω → ℝ) (J : NNReal → Ω → ℝ) : Prop :=
  L2F 𝓕 P T H ∧ StronglyAdapted 𝓕 J ∧
    ∃ Hs : ℕ → SimpleIntegrand 𝓕 P T,
      Tendsto (fun m => ∫⁻ ω, ∫⁻ s in Set.Icc (0 : ℝ) T,
          ‖(Hs m).eval s.toNNReal ω - H s.toNNReal ω‖ₑ ^ 2 ∂volume ∂P) atTop (𝓝 0) ∧
      ∀ t ≤ T, Tendsto (fun m => ∫⁻ ω, ‖(Hs m).integral W t ω - J t ω‖ₑ ^ 2 ∂P)
          atTop (𝓝 0)
```

### 134. secondPerformance（第 1 层）
3 篇，1 个文件，1 种写法 | 领域 stochastic-dominance 第 2 | 领域：stochastic-dominance、risk-measures
采用：`DualSSD.Shared.secondPerformance`，在 `Definitions.Def_DualSSD_Shared_secondPerformance`
建立在：`distFn`

```lean
noncomputable def secondPerformance (P : Measure Ω) (X : Ω → ℝ) (η : ℝ) : ℝ :=
  ∫ ξ in Set.Iic η, distFun P X ξ
```

### 135. weight（第 0 层）
4 篇，4 个文件，1 种写法 | 全局榜 第 101 | 领域：graph-theory、linear-programming、matching
采用：`DreyfusWagner.Steiner.arcLength`，在 `Definitions.Def_DreyfusWagner_Steiner_SteinerProblem`
其他副本的名字：`weight` 1、`cost` 1、`edgeSum` 1、`arcLength` 1、`length` 1

```lean
def arcLength (ℓ : Sym2 V → ℝ) (S : Finset (Sym2 V)) : ℝ :=
  ∑ e ∈ S, ℓ e
```

### 136. bJac（第 0 层）
3 篇，2 个文件，1 种写法 | 全局榜 第 102 | 领域：nonsmooth-analysis
采用：`NonsmoothNewton.Shared.bJac`，在 `Definitions.Def_NonsmoothNewton_Shared_clarkeJac`
其他副本的名字：`bJac` 2

```lean
def bJac {E G : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]
    [NormedAddCommGroup G] [NormedSpace ℝ G] (F : E → G) (x : E) : Set (E →L[ℝ] G) :=
  {V | ∃ u : ℕ → E, Tendsto u atTop (𝓝 x) ∧ (∀ k, DifferentiableAt ℝ F (u k)) ∧
    Tendsto (fun k => fderiv ℝ F (u k)) atTop (𝓝 V)}
```

### 137. bernoulliReal（第 0 层）
11 篇，10 个文件，5 种写法 | 全局榜 第 103 | 领域：probability、bandits、lower-bound
采用：`ExploreFirst.FundIneq.bernoulliLaw`，在 `Definitions.Def_ExploreFirst_FundIneq_Setting`
其他副本的名字：`bernoulliReal` 3、`bernoulliMeasure` 2、`bern` 2、`bernoulliLaw` 2、`coin` 1

```lean
noncomputable def bernoulliLaw (p : ℝ) : Measure ℝ :=
  ENNReal.ofReal p • Measure.dirac 1 + ENNReal.ofReal (1 - p) • Measure.dirac 0
```

### 138. Profile（第 0 层）
5 篇，5 个文件，5 种写法 | 全局榜 第 104 | 领域：best-response、subgame-perfect-equilibrium
采用：`SqrtAgreement.SRA.Profile`，在 `Definitions.Def_SqrtAgreement_SRA_Model`
其他副本的名字：`Profile` 5

```lean
abbrev Profile (N M k : ℕ) := Fin N → Fin M → Strat k
```

### 139. IsMetricProjection（第 0 层）
10 篇，5 个文件，2 种写法 | 全局榜 第 105 | 领域：convex-optimization、convex-analysis、regret
采用：`RandomGradFree.Nonsmooth.IsMetricProjection`，在 `Definitions.Def_RandomGradFree_Nonsmooth_IsMetricProjection`
其他副本的名字：`IsMetricProjection` 3、`IsProj` 2

```lean
def IsMetricProjection {E : Type*} [NormedAddCommGroup E] (Q : Set E) (y z : E) : Prop :=
  z ∈ Q ∧ ∀ w ∈ Q, ‖y - z‖ ≤ ‖y - w‖
```

### 140. IsMoorePenrose（第 0 层）
4 篇，7 个文件，2 种写法 | 全局榜 第 106 | 领域：probability、linear-algebra
采用：`QuadMatIneq.Basic.IsMoorePenrose`，在 `Definitions.Def_QuadMatIneq_Basic_QMI`
其他副本的名字：`IsMoorePenrose` 6、`IsMoorePenroseInverse` 1

```lean
def IsMoorePenrose (A : Matrix a b ℝ) (X : Matrix b a ℝ) : Prop :=
  A * X * A = A ∧ X * A * X = X ∧ (A * X)ᵀ = A * X ∧ (X * A)ᵀ = X * A
```

### 141. ShapleyValue（第 0 层）
9 篇，1 个文件，1 种写法 | 领域 cooperative-games 第 1 | 领域：cooperative-games、comparative-statics、fixed-point
采用：`Supermodularity.Cooperative.ShapleyValue`，在 `Definitions.Def_Supermodularity_Cooperative_ShapleyValue`

```lean
noncomputable def ShapleyValue {n : ℕ} (f : Finset (Fin n) → ℝ) : Fin n → ℝ :=
  fun i => ∑ S ∈ (Finset.univ.erase i).powerset,
    (S.card.factorial * (n - S.card - 1).factorial : ℝ) / n.factorial *
      (f (insert i S) - f S)
```

### 142. makespan（第 1 层）
3 篇，2 个文件，2 种写法 | 领域 load-balancing 第 2 | 领域：load-balancing、nash-equilibrium、price-of-anarchy
采用：`WorstCaseEq.Identical.makespan`，在 `Definitions.Def_WorstCaseEq_Identical_Model`
其他副本的名字：`makespan` 2
建立在：`groupAggregate`

```lean
def makespan (w : Fin n → ℝ) (s : Fin n → Fin m) : ℝ :=
  Finset.univ.sup' Finset.univ_nonempty (load w s)
```

### 143. IsExpInterarrivals（第 0 层）
5 篇，1 个文件，1 种写法 | 领域 poisson-process 第 2 | 领域：poisson-process、queueing、threshold-policy
采用：`QueueingFundamentals.Foundations.IsExpInterarrivals`，在 `Definitions.Def_QueueingFundamentals_Foundations_ArrivalProcess`

```lean
structure IsExpInterarrivals {Ω : Type*} [MeasurableSpace Ω] (μ : Measure Ω) (lam : ℝ)
    (T : ℕ → Ω → ℝ) : Prop where
  measurable : ∀ i, Measurable (T i)
  indep : iIndepFun T μ
  law : ∀ i, μ.map (T i) = expMeasure lam
```

### 144. expectedObj（第 0 层）
4 篇，3 个文件，1 种写法 | 领域 sample-average-approximation 第 2 | 领域：sample-average-approximation、stochastic-programming、stochastic-approximation
采用：`SolutionQuality.SRP.expectedCost`，在 `Definitions.Def_SolutionQuality_SRP_Setting`
其他副本的名字：`objective` 1、`expectedObj` 1、`expectedCost` 1

```lean
noncomputable def expectedCost (μ : Measure Ξ) (f : E d → Ξ → ℝ) (x : E d) : ℝ :=
  ∫ s, f x s ∂μ
```

### 145. rowSum（第 0 层）
7 篇，8 个文件，2 种写法 | 全局榜 第 107 | 领域：robust-optimization、scheduling、nash-equilibrium
采用：`OAI.MaxCutGames.Repetition.rowMass`，在 `Definitions.Def_OAIQ087A003`
其他副本的名字：`rowSum` 3、`fhat` 1、`qTotFirm` 1、`totalLoad` 1、`rowMass` 1

```lean
def rowMass (h : V → A → ℝ) (v : V) : ℝ := ∑ a, h v a
```

### 146. quadForm_7bc7（第 0 层）
7 篇，5 个文件，3 种写法 | 全局榜 第 108 | 领域：distributionally-robust-optimization、strong-convexity、wasserstein
采用：`MurtyKabadi.Reduction.Q`，在 `Definitions.Def_MurtyKabadi_Reduction_QuadraticProblems`
其他副本的名字：`quadForm` 3、`qf` 1、`Q` 1

```lean
def Q {ι : Type*} [Fintype ι] (D : Matrix ι ι ℝ) (x : ι → ℝ) : ℝ :=
  x ⬝ᵥ (D *ᵥ x)
```

### 147. p_540e（第 1 层）
6 篇，1 个文件，1 种写法 | 全局榜 第 109 | 领域：supply-chain、newsvendor、inventory
采用：`SupplyChainTheory.ContractData.p`，在 `Definitions.Def_SupplyChainTheory_contracts`
建立在：`ContractData`

```lean
def p (P : ContractData) : ℝ := P.ps + P.pr
```

### 148. State（第 0 层）
5 篇，5 个文件，4 种写法 | 全局榜 第 111 | 领域：integer-programming、vehicle-routing
采用：`MillerTuckerZemlin.Formulation.Itinerary`，在 `Definitions.Def_MillerTuckerZemlin_Formulation_Model`
其他副本的名字：`State` 4、`Itinerary` 1

```lean
abbrev Itinerary (n : ℕ) := List (List (Fin (n + 1)))
```

### 149. History（第 0 层）
9 篇，9 个文件，5 种写法 | 全局榜 第 114 | 领域：regret、bandits、optimal-policy
采用：`SuttonBartoRL.BatchTD.Episode`，在 `Definitions.Def_SuttonBartoRL_BatchTD_Episodes`
其他副本的名字：`History` 8、`Episode` 1

```lean
abbrev Episode (X : Type) := List (X × ℝ)
```

### 150. IsConvexBody（第 0 层）
5 篇，4 个文件，2 种写法 | 全局榜 第 115 | 领域：convex-optimization
采用：`OAI.PettyProjection.IsConvexBody`，在 `Definitions.Def_PettyProjectionVolume`
其他副本的名字：`IsConvexBody` 4

```lean
def IsConvexBody {n : ℕ} (K : Set (Space n)) : Prop :=
  IsCompact K ∧ Convex ℝ K ∧ (interior K).Nonempty
```

### 151. couplings（第 0 层）
8 篇，5 个文件，2 种写法 | 全局榜 第 116 | 领域：wasserstein、distributionally-robust-optimization、duality
采用：`WassersteinLinOpt.Ball.couplings`，在 `Definitions.Def_WassersteinLinOpt_Ball_wassersteinDist`
其他副本的名字：`couplings` 5

```lean
def couplings {X : Type*} [MeasurableSpace X] (μ₁ μ₂ : Measure X) : Set (Measure (X × X)) :=
  {γ | γ.map Prod.fst = μ₁ ∧ γ.map Prod.snd = μ₂}
```

### 152. groupAggregate（第 0 层）
5 篇，5 个文件，1 种写法 | 全局榜 第 117 | 领域：load-balancing、nash-equilibrium、price-of-anarchy
采用：`RestrictedAssignment.Svensson.schedLoad`，在 `Definitions.Def_RestrictedAssignment_Svensson_configLP`
其他副本的名字：`groupAggregate` 2、`binLoad` 1、`schedLoad` 1、`load` 1

```lean
def schedLoad (p : J → ℝ) (σ : J → M) (i : M) : ℝ :=
  ∑ j ∈ Finset.univ.filter (fun j => σ j = i), p j
```

### 153. SVD（第 0 层）
6 篇，1 个文件，1 种写法 | 全局榜 第 118 | 领域：concentration、multinomial-logit、nonconvex-optimization
采用：`MatrixCompletion.SVD`，在 `Definitions.Def_matrix_completion_svd`

```lean
structure SVD {n1 n2 : Nat} (M : RealMatrix n1 n2) (r : Nat) where
  sigma : Fin r → Real
  u : Fin r → (Fin n1 → Real)
  v : Fin r → (Fin n2 → Real)
  sigma_pos : ∀ k, 0 < sigma k
  u_orthonormal : ∀ k l, ∑ i, u k i * u l i = if k = l then 1 else 0
  v_orthonormal : ∀ k l, ∑ j, v k j * v l j = if k = l then 1 else 0
  decomp : M = ∑ k, sigma k • Matrix.vecMulVec (u k) (v k)
```

### 154. DetailedBalance（第 0 层）
6 篇，5 个文件，1 种写法 | 领域 markov-chain 第 5 | 领域：markov-chain、probability、markov-decision-process
采用：`KellyStochasticNetworks.DetailedBalance`，在 `Definitions.Def_KellyStochasticNetworks_Balance`
其他副本的名字：`DetailedBalance` 3、`BlockingBalance` 1、`IsReversible` 1

```lean
def DetailedBalance {S : Type*} (π : S → ℝ) (q : S → S → ℝ) : Prop :=
  ∀ j k : S, π j * q j k = π k * q k j
```

### 155. IsStandardBrownian（第 0 层）
24 篇，1 个文件，1 种写法 | 全局榜 第 119 | 领域：stochastic-control、strong-convexity、lyapunov-function
采用：`EthierKurtz.IsStandardBrownian`，在 `Definitions.Def_EthierKurtz_IsStandardBrownian`

```lean
def IsStandardBrownian (P : Measure Ω) (W : NNReal → Ω → SDEState d) : Prop :=
  (∀ t, Measurable (W t)) ∧
  (∀ ω, Continuous (fun t => W t ω)) ∧
  (∀ i, IsBrownianReal (fun t ω => W t ω i) P) ∧
  iIndepFun (fun i ω t => W t ω i) P
```

### 156. marginalSet（第 0 层）
4 篇，2 个文件，1 种写法 | 全局榜 第 120 | 领域：optimal-transport、duality、markov-chain
采用：`MongeKantorovichYao.transferencePlans`，在 `Definitions.Def_MongeKantorovichYao_Defs`
其他副本的名字：`marginalSet` 1、`transferencePlans` 1

```lean
def transferencePlans (μ : Measure X) (ν : Measure Y) : Set (Measure (X × Y)) :=
  {π | IsProbabilityMeasure π ∧ π.map Prod.fst = μ ∧ π.map Prod.snd = ν}
```

### 157. InducedReward（第 0 层）
12 篇，1 个文件，1 种写法 | 领域 markov-decision-process 第 4 | 领域：reinforcement-learning、markov-decision-process、stochastic-approximation
采用：`FoundationsML.ReinforcementLearning.InducedReward`，在 `Definitions.Def_FoundationsML_ReinforcementLearning_InducedReward`

```lean
noncomputable def InducedReward {S A : Type*} [Fintype A]
    (π : S → A → ℝ) (Er : S → A → ℝ) (s : S) : ℝ :=
  ∑ a : A, π s a * Er s a
```

### 158. Op_3cf3（第 0 层）
3 篇，1 个文件，1 种写法 | 全局榜 第 121 | 领域：scheduling、approximation、reduction
采用：`JobShopLTAS.Core.Instance.Op`，在 `Definitions.Def_JobShopLTAS_Core_Instance`

```lean
abbrev Op := Σ j : Fin n, Fin (inst.μ j)
```

### 159. marg（第 0 层）
3 篇，4 个文件，1 种写法 | 全局榜 第 122 | 领域：randomized-algorithms
采用：`SubsampleSubmod.SampleGreedy.marg`，在 `Definitions.Def_SubsampleSubmod_SampleGreedy_Model`
其他副本的名字：`marg` 4

```lean
def marg {α : Type} [DecidableEq α] (f : Finset α → ℝ) (u : α) (S : Finset α) : ℝ :=
  f (insert u S) - f S
```

### 160. coveredBy（第 1 层）
3 篇，1 个文件，1 种写法 | 领域 online-algorithms 第 2 | 领域：online-algorithms、primal-dual、competitive-ratio
采用：`OnlinePrimalDual.OnlineSetCover.coveredBy`，在 `Definitions.Def_OnlinePrimalDual_OnlineSetCover_coveredBy`
建立在：`SetCoverInstance`

```lean
def coveredBy {E T : Type*} [Fintype E] [Fintype T] [DecidableEq T]
    (inst : SetCoverInstance E T) (C : Finset T) (e : E) : Prop :=
  ∃ t ∈ inst.elemSets e, t ∈ C
```

### 161. itoStepValue（第 0 层）
33 篇，1 个文件，1 种写法 | 领域 optimal-stopping 第 2 | 领域：optimal-stopping、stochastic-control、nash-equilibrium
采用：`EthierKurtz.itoStepValue`，在 `Definitions.Def_EthierKurtz_itoStepValue`

```lean
noncomputable def itoStepValue (t : NNReal) (n : ℕ) (a : ℕ → Ω → ℝ)
    (u : ℝ) (ω : Ω) : ℝ :=
  ∑ k ∈ Finset.range (2 ^ n),
    if (k : ℝ) * t.val / (2 : ℝ) ^ n < u ∧
        u ≤ ((k : ℝ) + 1) * t.val / (2 : ℝ) ^ n then a k ω else 0
```

### 162. Standing_be6a（第 0 层）
5 篇，7 个文件，7 种写法 | 全局榜 第 123 | 领域：game-theory、optimal-policy、welfare
采用：`CustomReturns.WinWin.Params.Standing`，在 `Definitions.Def_CustomReturns_WinWin_Model`
其他副本的名字：`Standing` 7

```lean
def Params.Standing (P : Params) : Prop :=
  0 < P.βc ∧ P.βc ≤ 1 ∧ 0 ≤ P.θ ∧ P.θ < 1 ∧
  0 ≤ P.ms ∧ P.ms < P.mc ∧ P.mc < 1 ∧
  0 ≤ P.ks ∧ P.ks ≤ P.kc ∧ P.kc < 1 ∧
  0 ≤ P.rc ∧ P.rc < 1 ∧ P.rc ≤ P.rs ∧
  P.μc * (1 - P.βc) < P.ms ∧
  P.kc < P.μc ∧ P.ks < P.μs ∧
  P.kc < P.mc + P.rc * (1 - P.mc) ∧
  P.ks < P.ms + P.rs * (1 - P.ms)
```

### 163. IsNonneg（第 0 层）
8 篇，8 个文件，2 种写法 | 全局榜 第 124 | 领域：regret、approximation-algorithms、online-learning
采用：`StochSchedPrec.InForest.IsNonneg`，在 `Definitions.Def_StochSchedPrec_InForest_Model`
其他副本的名字：`IsNonneg` 2、`IsNonnegativeProfile` 1、`Feasible` 1、`IsSignal` 1、`Nonneg` 1

```lean
def IsNonneg (p : V → ℝ) : Prop :=
  ∀ j, 0 ≤ p j
```

### 164. stageCost（第 0 层）
5 篇，2 个文件，1 种写法 | 领域 newsvendor 第 3 | 领域：newsvendor、inventory、principal-agent
采用：`InventoryControl.newsboyLoss`，在 `Definitions.Def_InventoryControl_newsboy`
其他副本的名字：`stageCost` 1、`newsboyLoss` 1

```lean
noncomputable def newsboyLoss (co cu S x : ℝ) : ℝ := co * max (S - x) 0 + cu * max (x - S) 0
```

### 165. Tree（第 0 层）
4 篇，2 个文件，1 种写法 | 全局榜 第 125 | 领域：operations-research、stochastic-programming、convex-optimization
采用：`StochasticProg.Multistage.Tree`，在 `Definitions.Def_StochasticProg_Multistage_Tree`
其他副本的名字：`Tree` 2

```lean
structure Tree (H : ℕ) where
  Node : Type
  fintypeNode : Fintype Node
  decEqNode : DecidableEq Node
  stage : Node → Fin H
  anc : Node → Node
  anc_stage : ∀ j : Node, (stage j).val ≠ 0 → (stage (anc j)).val + 1 = (stage j).val
  root : Node
  root_stage : (stage root).val = 0
  root_unique : ∀ j : Node, (stage j).val = 0 → j = root
```

### 166. nominalRisk（第 0 层）
6 篇，5 个文件，1 种写法 | 全局榜 第 126 | 领域：wasserstein、distributionally-robust-optimization、asymptotics
采用：`WassersteinDRO.Duality.nominalRisk`，在 `Definitions.Def_WassersteinDRO_Duality_nominalRisk`
其他副本的名字：`mean` 2、`nominalRisk` 2、`abar` 1、`kbar` 1

```lean
noncomputable def nominalRisk {E : Type*} [MeasurableSpace E] (Q : Measure E) (ℓ : E → ℝ) : ℝ :=
  ∫ x, ℓ x ∂Q
```

### 167. IsProperClosedConvex（第 0 层）
9 篇，2 个文件，2 种写法 | 全局榜 第 128 | 领域：convex-optimization、convergence-rate、primal-dual
采用：`ThreeOpSplitting.ConvexRates.IsProperClosedConvex`，在 `Definitions.Def_ThreeOpSplitting_ConvexRates_Problem`
其他副本的名字：`IsProperClosedConvex` 2

```lean
def IsProperClosedConvex {H : Type*} [NormedAddCommGroup H] [InnerProductSpace ℝ H]
    (f : H → EReal) : Prop :=
  (∀ x : H, f x ≠ ⊥) ∧ (∃ x : H, f x ≠ ⊤) ∧ LowerSemicontinuous f ∧
    Convex ℝ {p : H × ℝ | f p.1 ≤ (p.2 : EReal)}
```

### 168. IsPrimalFeasible（第 1 层）
5 篇，2 个文件，2 种写法 | 领域 semidefinite-programming 第 5 | 领域：semidefinite-programming、duality、linear-programming
采用：`VBSDP.Duality.IsPrimalFeasible`，在 `Definitions.Def_VBSDP_Duality_IsPrimalFeasible`
其他副本的名字：`IsPrimalFeasible` 2
建立在：`Aff`

```lean
def IsPrimalFeasible {m n : ℕ} (F₀ : Matrix (Fin n) (Fin n) ℝ)
    (F : Fin m → Matrix (Fin n) (Fin n) ℝ) (x : Fin m → ℝ) : Prop :=
  (lmi F₀ F x).PosSemidef
```

### 169. avg（第 0 层）
4 篇，2 个文件，1 种写法 | 全局榜 第 130 | 领域：distributionally-robust-optimization、convergence、concentration
采用：`VarianceRegularization.Expansion.empMean`，在 `Definitions.Def_VarianceRegularization_Expansion_empMean`
其他副本的名字：`avg` 1、`empMean` 1

```lean
noncomputable def empMean {n : ℕ} (z : Fin n → ℝ) : ℝ :=
  (n : ℝ)⁻¹ * ∑ i, z i
```

### 170. PolytopeFace（第 0 层）
3 篇，3 个文件，1 种写法 | 全局榜 第 131 | 领域：无
采用：`Grunbaum2003.PolytopeFace`，在 `Definitions.Def_Grunbaum2003_PolytopeFace`
其他副本的名字：`PolytopeFace` 3

```lean
abbrev PolytopeFace {d : ℕ} (P : Set (Fin d → ℝ)) :=
  {F : Set (Fin d → ℝ) // IsExposed ℝ P F}
```

### 171. other（第 0 层）
11 篇，11 个文件，2 种写法 | 全局榜 第 132 | 领域：subgame-perfect-equilibrium、supply-chain、equilibrium
采用：`AlgMechDesign.Randomized.other`，在 `Definitions.Def_AlgMechDesign_Randomized_BiasedMinWork`
其他副本的名字：`other` 7、`rival` 3、`otherCoin` 1

```lean
def other (i : Fin 2) : Fin 2 := 1 - i
```

### 172. IsProperConvexLSC（第 1 层）
8 篇，3 个文件，2 种写法 | 全局榜 第 133 | 领域：convex-analysis、convex-optimization、convergence
采用：`MoreauProx.Characterization.GammaZero`，在 `Definitions.Def_MoreauProx_Characterization_GammaZero`
其他副本的名字：`IsProperConvexLSC` 1、`IsGammaZero` 1、`GammaZero` 1
建立在：`EConvex`

```lean
def GammaZero {H : Type*} [NormedAddCommGroup H] [InnerProductSpace ℝ H]
    (f : H → EReal) : Prop :=
  (∀ x, f x ≠ ⊥) ∧ (∃ x, f x ≠ ⊤) ∧ EConvex f ∧ LowerSemicontinuous f
```

### 173. Core（第 0 层）
7 篇，1 个文件，1 种写法 | 全局榜 第 135 | 领域：cooperative-games、comparative-statics、fixed-point
采用：`Supermodularity.Cooperative.Core`，在 `Definitions.Def_Supermodularity_Cooperative_Core`

```lean
def Core {n : ℕ} (U : Finset (Fin n)) (f : Finset (Fin n) → ℝ) : Set (Fin n → ℝ) :=
  {y : Fin n → ℝ | (∑ i ∈ U, y i) = f U ∧ ∀ S ⊆ U, f S ≤ ∑ i ∈ S, y i}
```

### 174. Path（第 0 层）
3 篇，5 个文件，3 种写法 | 全局榜 第 137 | 领域：mean-field-games、large-deviations、stochastic-control
采用：`MFGLimit.Conc.Path`，在 `Definitions.Def_MFGLimit_Conc_Model`
其他副本的名字：`Path` 2、`Cpath` 2、`CPath` 1

```lean
abbrev Path (k : ℕ) (T : NNReal) := C(Set.Icc (0 : NNReal) T, E k)
```

### 175. clarkeJac（第 1 层）
3 篇，2 个文件，1 种写法 | 全局榜 第 139 | 领域：nonsmooth-analysis
采用：`NonsmoothNewton.Shared.clarkeJac`，在 `Definitions.Def_NonsmoothNewton_Shared_clarkeJac`
其他副本的名字：`clarkeJac` 2
建立在：`bJac`

```lean
def clarkeJac {E G : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]
    [NormedAddCommGroup G] [NormedSpace ℝ G] (F : E → G) (x : E) : Set (E →L[ℝ] G) :=
  convexHull ℝ (bJac F x)
```

### 176. unitVec（第 0 层）
9 篇，10 个文件，2 种写法 | 全局榜 第 140 | 领域：probability、information-design、convex-hull
采用：`EffResSparsify.ResistanceSketch.WGraph.chi`，在 `Definitions.Def_EffResSparsify_ResistanceSketch_Graph`
其他副本的名字：`e` 4、`unitVec` 3、`vertex` 1、`chi` 1、`unitAlloc` 1

```lean
def chi (u : V) : V → ℝ := Pi.single u 1
```

### 177. supNorm（第 0 层）
15 篇，19 个文件，3 种写法 | 全局榜 第 141 | 领域：linear-programming、dynamic-programming、multinomial-logit
采用：`RobustDP.Discounted.supNorm`，在 `Definitions.Def_RobustDP_Discounted_Bellman`
其他副本的名字：`supNorm` 8、`normInf` 6、`lInf` 2、`linfNorm` 1、`maxNorm` 1

```lean
noncomputable def supNorm (V : S → ℝ) : ℝ :=
  ⨆ s, |V s|
```

### 178. distributionFunction（第 0 层）
10 篇，14 个文件，2 种写法 | 全局榜 第 142 | 领域：supply-chain、queueing、variational-inequality
采用：`QueueingFundamentals.GG1.cdfOf`，在 `Definitions.Def_QueueingFundamentals_GG1_Lindley`
其他副本的名字：`cdfOf` 5、`distributionFunction` 5、`claimCDF` 1、`cdf` 1、`G` 1

```lean
noncomputable def cdfOf (ν : Measure ℝ) (t : ℝ) : ℝ :=
  ν.real (Set.Iic t)
```

### 179. erlang（第 0 层）
4 篇，1 个文件，1 种写法 | 全局榜 第 144 | 领域：probability、queueing、operations-research
采用：`KellyStochasticNetworks.erlang`，在 `Definitions.Def_KellyStochasticNetworks_Erlang`

```lean
noncomputable def erlang (ν : ℝ) (C : ℕ) : ℝ :=
  (ν ^ C / (Nat.factorial C : ℝ)) /
    ∑ j ∈ Finset.range (C + 1), ν ^ j / (Nat.factorial j : ℝ)
```

### 180. smoothing（第 0 层）
4 篇，1 个文件，1 种写法 | 全局榜 第 145 | 领域：gaussian、stochastic-approximation、nonconvex-optimization
采用：`RandomGradFree.Shared.smoothing`，在 `Definitions.Def_RandomGradFree_Shared_smoothing`

```lean
noncomputable def smoothing {E : Type*} [NormedAddCommGroup E] [InnerProductSpace ℝ E]
    [FiniteDimensional ℝ E] [MeasurableSpace E] [BorelSpace E] (f : E → ℝ) (μ : ℝ) (x : E) : ℝ :=
  ∫ u, f (x + μ • u) ∂(stdGaussian E)
```

### 181. val（第 0 层）
3 篇，4 个文件，1 种写法 | 全局榜 第 148 | 领域：fair-division、mechanism-design
采用：`StrategicAlloc.RRFair.val`，在 `Definitions.Def_StrategicAlloc_RRFair_Setting`
其他副本的名字：`val` 2、`setUtility` 1、`bval` 1

```lean
def val (v : Fin n → Fin m → ℝ) (i : Fin n) (S : Finset (Fin m)) : ℝ := ∑ g ∈ S, v i g
```

### 182. Lfun（第 0 层）
3 篇，3 个文件，1 种写法 | 全局榜 第 149 | 领域：convex-analysis、optimal-stopping、operations-research
采用：`ExplodingOffer.Mrl.Lfun`，在 `Definitions.Def_ExplodingOffer_Mrl_Model`
其他副本的名字：`Lfun` 1、`excessMean` 1、`callPrice` 1

```lean
noncomputable def Lfun (μ : Measure ℝ) (v : ℝ) : ℝ := ∫ x, max (x - v) 0 ∂μ
```

### 183. nuclearNorm（第 0 层）
6 篇，4 个文件，2 种写法 | 全局榜 第 150 | 领域：convex-optimization、fixed-point、concentration
采用：`CaiCandesShen.Convergence.nuclearNorm`，在 `Definitions.Def_CaiCandesShen_Convergence_Basic`
其他副本的名字：`nuclearNorm` 4

```lean
noncomputable def nuclearNorm {n₁ n₂ : ℕ} (X : Mat n₁ n₂) : ℝ :=
  (Matrix.toEuclideanLin X).singularValues.sum (fun _ s => s)
```

### 184. kappa（第 0 层）
15 篇，16 个文件，5 种写法 | 全局榜 第 151 | 领域：strong-convexity、convergence-rate、concentration
采用：`SolarNonOwn.BizChoice.eta2`，在 `Definitions.Def_SolarNonOwn_BizChoice_ClosedForms`
其他副本的名字：`kappa` 5、`kappa0` 2、`depositRate` 1、`xi` 1、`rv` 1

```lean
def eta2 (l p : ℝ) : ℝ := l / p
```

### 185. normalCone（第 0 层）
11 篇，6 个文件，5 种写法 | 全局榜 第 152 | 领域：stochastic-programming、convex-analysis、nonsmooth-analysis
采用：`FirstOrderOpt.ConvexTheory.normalCone`，在 `Definitions.Def_FirstOrderOpt_ConvexTheory_normalCone`
其他副本的名字：`normalCone` 6

```lean
def normalCone {n : ℕ} (X : Set (EuclideanSpace ℝ (Fin n))) (x : EuclideanSpace ℝ (Fin n)) :
    Set (EuclideanSpace ℝ (Fin n)) :=
  {w | ∀ y ∈ X, ⟪w, y - x⟫ ≤ 0}
```

### 186. Standing_5395（第 0 层）
4 篇，4 个文件，4 种写法 | 全局榜 第 154 | 领域：comparative-statics、threshold、optimization
采用：`DigitalPrivacy.Strategy.Standing`，在 `Definitions.Def_DigitalPrivacy_Strategy_Setting`
其他副本的名字：`Standing` 4

```lean
def Standing (β ρ ψ P : ℝ) : Prop :=
  Basic β ρ ψ P ∧ 0 < ρ ∧ 0 < P
```

### 187. Cfg（第 0 层）
15 篇，1 个文件，1 种写法 | 领域 scheduling 第 5 | 领域：scheduling、reduction、assortment-optimization
采用：`CookPvsNP.Cfg`，在 `Definitions.Def_CookPvsNP_defs`

```lean
structure Cfg (Γ Q : Type) where
  state : Q
  left : List (Option Γ)
  head : Option Γ
  right : List (Option Γ)
```

### 188. SupportedOn（第 0 层）
3 篇，3 个文件，1 种写法 | 全局榜 第 156 | 领域：linear-programming、probability
采用：`DiscreteConvex.NetworkFlowsC.SupportedOnR`，在 `Definitions.Def_DiscreteConvex_NetworkFlowsC_SupportedOnR`
其他副本的名字：`SupportedOn` 1、`SupportedOnR` 1、`HasSupport` 1

```lean
def SupportedOnR (S : Finset V) (x : V → ℝ) : Prop := ∀ v, v ∉ S → x v = 0
```

### 189. IsAdditive（第 0 层）
4 篇，1 个文件，1 种写法 | 领域 fair-division 第 2 | 领域：fair-division、mechanism-design
采用：`LittleCharity.MMS.IsAdditive`，在 `Definitions.Def_LittleCharity_MMS_Setting`

```lean
def IsAdditive {n m : ℕ} (v : Fin n → Finset (Fin m) → ℝ) : Prop :=
  (∀ i S, v i S = ∑ g ∈ S, v i {g}) ∧ ∀ i S, 0 ≤ v i S
```

### 190. L_fe55（第 1 层）
18 篇，1 个文件，1 种写法 | 领域 fixed-point 第 2 | 领域：fixed-point、variational-inequality、probability
采用：`OAI.PettyProjection.Scalar.L`，在 `Definitions.Def_OAIQWPP000`
建立在：`beta`

```lean
def L (n : ℕ) (z : ℝ) : ℝ :=
  coefficient n *
    ((((n : ℝ) - 1) * beta n ^ 2 * z * I n z - 2 * n * G n z ^ 2) /
        (weight n * (2 * n + 8)) + D n z ^ 2 / (1 - weight n))
```

### 191. IsPlanar（第 0 层）
5 篇，3 个文件，3 种写法 | 全局榜 第 157 | 领域：graph-theory、spectral-graph-theory
采用：`RobertsonSeymour1986.GM5.IsPlanar`，在 `Definitions.Def_RobertsonSeymour1986_GM5_IsPlanar`
其他副本的名字：`IsPlanar` 3

```lean
def IsPlanar {V : Type} (G : SimpleGraph V) : Prop :=
  Nonempty (PlaneDrawing G)
```

### 192. relEntropy（第 0 层）
10 篇，12 个文件，2 种写法 | 全局榜 第 159 | 领域：robust-optimization、dynamic-programming、regret
采用：`OAI.MaxCutGames.Foundations.Information.relativeEntropy`，在 `Definitions.Def_OAIQ087A004`
其他副本的名字：`relEntropy` 3、`kl` 2、`klObj` 1、`RelativeEntropy` 1、`relEnt` 1

```lean
noncomputable def relativeEntropy (p q : α → ℝ) : ℝ :=
  ∑ a, p a * Real.log (p a / q a)
```

### 193. DiamLE（第 1 层）
5 篇，1 个文件，1 种写法 | 全局榜 第 160 | 领域：polyhedra
采用：`Hirsch.DiamLE`，在 `Definitions.Def_Hirsch_model`
建立在：`Adj`

```lean
def DiamLE {E : Type*} [AddCommGroup E] [Module ℝ E] (P : Set E) (B : ℕ) : Prop :=
  ∀ u ∈ Set.extremePoints ℝ P, ∀ v ∈ Set.extremePoints ℝ P,
    ∃ w : ℕ → E, w 0 = u ∧ w B = v ∧
      ∀ i < B, w i = w (i + 1) ∨ Adj P (w i) (w (i + 1))
```

### 194. numHalfEdges（第 0 层）
9 篇，11 个文件，1 种写法 | 全局榜 第 161 | 领域：scheduling、robust-optimization、fluid-limit
采用：`JacksonJobshop.Equilibrium.S`，在 `Definitions.Def_JacksonJobshop_Equilibrium_System`
其他副本的名字：`numHalfEdges` 1、`S` 1、`totalPop` 1、`effArms` 1、`ksum` 1

```lean
def S (k : Fin N → ℕ) : ℕ := ∑ n, k n
```

### 195. generalizedGradient（第 1 层）
4 篇，1 个文件，1 种写法 | 全局榜 第 162 | 领域：nonsmooth-analysis、stochastic-programming
采用：`ClarkeGradients.Shared.generalizedGradient`，在 `Definitions.Def_ClarkeGradients_Shared_generalizedGradient`
建立在：`gradientLimits`

```lean
def generalizedGradient {n : ℕ} (f : EuclideanSpace ℝ (Fin n) → ℝ)
    (x : EuclideanSpace ℝ (Fin n)) : Set (EuclideanSpace ℝ (Fin n)) :=
  convexHull ℝ (gradientLimits f x)
```

### 196. Aff（第 0 层）
5 篇，3 个文件，1 种写法 | 全局榜 第 164 | 领域：semidefinite-programming、duality、linear-programming
采用：`VBSDP.Duality.lmi`，在 `Definitions.Def_VBSDP_Duality_lmi`
其他副本的名字：`Aff` 1、`kronAγ` 1、`lmi` 1

```lean
def lmi {m n : ℕ} (F₀ : Matrix (Fin n) (Fin n) ℝ) (F : Fin m → Matrix (Fin n) (Fin n) ℝ)
    (x : Fin m → ℝ) : Matrix (Fin n) (Fin n) ℝ :=
  F₀ + ∑ i, x i • F i
```

### 197. LinearConstraint（第 0 层）
9 篇，1 个文件，1 种写法 | 全局榜 第 165 | 领域：linear-programming、polyhedra、robust-optimization
采用：`LinearOptimization.LinearConstraint`，在 `Definitions.Def_ActiveConstraints`

```lean
structure LinearConstraint (n : ℕ) : Type where
  a : Fin n → ℝ
  b : ℝ
  rel : ConstraintRel
```

### 198. entropy（第 0 层）
3 篇，3 个文件，2 种写法 | 全局榜 第 166 | 领域：reinforcement-learning、strong-convexity
采用：`StructEstMDP.FiniteTime.entropy`，在 `Definitions.Def_StructEstMDP_FiniteTime_Setting`
其他副本的名字：`entropy` 3

```lean
noncomputable def entropy {A : Type*} [Fintype A] (q : A → ℝ) : ℝ :=
  ∑ a, Real.negMulLog (q a)
```

### 199. legendre（第 0 层）
9 篇，5 个文件，3 种写法 | 全局榜 第 168 | 领域：large-deviations、distributionally-robust-optimization、risk-measures
采用：`BellWilliams2001.ThresholdPolicy.legendre`，在 `Definitions.Def_BellWilliams2001_ThresholdPolicy_LargeDeviation`
其他副本的名字：`conj` 3、`legendre` 2

```lean
noncomputable def legendre (Λ : ℝ → EReal) (x : ℝ) : EReal :=
  ⨆ l : ℝ, ((l * x : ℝ) : EReal) - Λ l
```

### 200. Model（第 0 层）
3 篇，2 个文件，1 种写法 | 全局榜 第 169 | 领域：markov-decision-process、dynamic-programming、stochastic-approximation
采用：`BlackwellDiscreteDP.NearOne.Model`，在 `Definitions.Def_BlackwellDiscreteDP_NearOne_Model`
其他副本的名字：`Model` 1、`FiniteMDP` 1

```lean
structure Model (St Act : Type*) [Fintype St] where
  
  i : St → Act → ℝ
  
  q : St → Act → St → ℝ
  q_nonneg : ∀ s a s', 0 ≤ q s a s'
  q_sum_one : ∀ s a, ∑ s', q s a s' = 1
```

### 201. Hist（第 0 层）
4 篇，6 个文件，2 种写法 | 全局榜 第 170 | 领域：dynamic-programming、robust-optimization
采用：`DiscountedDP.Stationary.Hist`，在 `Definitions.Def_DiscountedDP_Stationary_Model`
其他副本的名字：`Hist` 3、`History` 3

```lean
def Hist (S A : Type*) (n : ℕ) := (Fin n → S × A) × S
```

### 202. newsvendorCost（第 0 层）
3 篇，6 个文件，1 种写法 | 全局榜 第 171 | 领域：inventory、operations-research、supply-chain
采用：`LeviSampling.BaseStock.nvCost`，在 `Definitions.Def_LeviSampling_BaseStock_Model`
其他副本的名字：`newsvendorCost` 4、`nvCost` 1、`nvCostOf` 1

```lean
noncomputable def nvCost (μ : Measure ℝ) (h b y : ℝ) : ℝ :=
  ∫ d, (h * max (y - d) 0 + b * max (d - y) 0) ∂μ
```

### 203. worth（第 2 层）
3 篇，2 个文件，1 种写法 | 全局榜 第 173 | 领域：matching、equilibrium、dynamic-pricing
采用：`AssignmentGame.CoreCorners.worth`，在 `Definitions.Def_AssignmentGame_CoreCorners_Game`
其他副本的名字：`worth` 2
建立在：`matchings`

```lean
noncomputable def worth (a : M → N → ℝ) (A : Finset M) (B : Finset N) : ℝ :=
  (matchings A B).sup' ⟨∅, empty_mem_matchings A B⟩ (fun P => ∑ p ∈ P, a p.1 p.2)
```

### 204. Param（第 0 层）
3 篇，4 个文件，1 种写法 | 全局榜 第 174 | 领域：无
采用：`YuanDGD.Linear.Stack`，在 `Definitions.Def_YuanDGD_Linear_Setting`
其他副本的名字：`Param` 1、`Tuple` 1、`State` 1、`Stack` 1

```lean
abbrev Stack (n p : ℕ) := PiLp 2 (fun _ : Fin n => E p)
```

### 205. SimpleIntegrand（第 0 层）
21 篇，1 个文件，1 种写法 | 领域 stochastic-control 第 3 | 领域：stochastic-control、mean-field-games、value-function
采用：`Peng1990.SMP.SimpleIntegrand`，在 `Definitions.Def_Peng1990_SMP_Stochastic`

```lean
structure SimpleIntegrand (𝓕 : Filtration NNReal mΩ) (P : Measure Ω) (T : NNReal) where
  r : ℕ
  t : Fin (r + 1) → NNReal
  mono : Monotone t
  start : t 0 = 0
  finish : t (Fin.last r) = T
  ξ : Fin r → Ω → ℝ
  meas : ∀ i, StronglyMeasurable[𝓕 (t i.castSucc)] (ξ i)
  sq : ∀ i, ∫⁻ ω, ‖ξ i ω‖ₑ ^ 2 ∂P < ⊤
```

### 206. Observation（第 0 层）
11 篇，17 个文件，15 种写法 | 全局榜 第 175 | 领域：lyapunov-function、inventory、dynamic-programming
采用：`FZEchelon.Discounted.Model.State`，在 `Definitions.Def_FZEchelon_Discounted_Model`
其他副本的名字：`State` 15、`Z` 1、`Observation` 1

```lean
abbrev State := (Fin M.L → ℝ) × ℝ × ℝ
```

### 207. zbar（第 0 层）
4 篇，4 个文件，2 种写法 | 全局榜 第 176 | 领域：comparative-statics、optimization、fair-division
采用：`FairRandomObject.Bads.mean`，在 `Definitions.Def_FairRandomObject_Bads_Setting`
其他副本的名字：`mean` 2、`zbar` 1、`avg` 1

```lean
noncomputable def mean {n : ℕ} (x : Fin n → ℝ) : ℝ := (∑ i, x i) / n
```

### 208. IsAtomless（第 0 层）
7 篇，6 个文件，3 种写法 | 全局榜 第 177 | 领域：risk-measures、duality、convex-optimization
采用：`TailRiskSharing.VaRConv.IsAtomless`，在 `Definitions.Def_TailRiskSharing_VaRConv_Setting`
其他副本的名字：`IsAtomless` 4、`Atomless` 2

```lean
def IsAtomless (P : Measure Ω) : Prop :=
  ∀ s : Set Ω, MeasurableSet s → 0 < P s → ∃ t ⊆ s, MeasurableSet t ∧ 0 < P t ∧ P t < P s
```

### 209. IsSubgradient（第 0 层）
6 篇，1 个文件，1 种写法 | 全局榜 第 178 | 领域：convex-optimization、primal-dual
采用：`InertialFB.IFB.IsSubgradient`，在 `Definitions.Def_InertialFB_IFB_ConvexAnalysis`

```lean
def IsSubgradient (Φ : H → EReal) (u g : H) : Prop :=
  Φ u ≠ ⊤ ∧ ∀ v : H, Φ u + ((inner ℝ g (v - u) : ℝ) : EReal) ≤ Φ v
```

### 210. PrimalFeasible（第 0 层）
11 篇，17 个文件，10 种写法 | 全局榜 第 180 | 领域：linear-programming、lower-bound、optimal-policy
采用：`YeIPA.Asymptotic.PrimalFeasible`，在 `Definitions.Def_YeIPA_Asymptotic_LP`
其他副本的名字：`PrimalFeasible` 9、`Feasible` 2、`IsFeasible` 2、`IsPrimalFeasible` 2、`IsFeasible11` 1

```lean
def PrimalFeasible (A : Matrix (Fin m) (Fin n) ℝ) (b : Fin m → ℝ) (x : Fin n → ℝ) : Prop :=
  A *ᵥ x = b ∧ ∀ j, 0 ≤ x j
```

### 211. levelSet（第 0 层）
3 篇，4 个文件，1 种写法 | 全局榜 第 181 | 领域：convergence
采用：`NonmonotoneLS.Global.levelSet`，在 `Definitions.Def_NonmonotoneLS_Global_Regions`
其他副本的名字：`levelSet` 4

```lean
def levelSet (f : EuclideanSpace ℝ (Fin n) → ℝ) (x₀ : EuclideanSpace ℝ (Fin n)) :
    Set (EuclideanSpace ℝ (Fin n)) :=
  {y | f y ≤ f x₀}
```

### 212. MarkovBanditPolicy（第 1 层）
3 篇，1 个文件，1 种写法 | 领域 bandits 第 2 | 领域：bandits、gittins-index、optimal-stopping
采用：`BanditAlgorithm.MarkovBanditPolicy`，在 `Definitions.Def_GittinsIndex`
建立在：`MarkovBanditHistory`

```lean
structure MarkovBanditPolicy (k : ℕ) (S : Type*) [MeasurableSpace S] where
  
  select : (n : ℕ) → Kernel (MarkovBanditHistory k S n) (Fin k)
  
  markov : ∀ n, IsMarkovKernel (select n)
```

### 213. supDist（第 0 层）
7 篇，1 个文件，1 种写法 | 领域 heavy-traffic 第 3 | 领域：queueing、heavy-traffic、stochastic-control
采用：`BellWilliams2001.ThresholdPolicy.supDist`，在 `Definitions.Def_BellWilliams2001_ThresholdPolicy_Paths`

```lean
noncomputable def supDist {m : ℕ} (f g : ℝ → Fin m → ℝ) (t : ℝ) : ENNReal :=
  ⨆ (s : ℝ) (_ : s ∈ Set.Icc 0 t), ENNReal.ofReal (∑ i, |f s i - g s i|)
```

### 214. KLIneq（第 2 层）
5 篇，1 个文件，1 种写法 | 领域 nonconvex-optimization 第 5 | 领域：nonconvex-optimization
采用：`NonconvexSplitting.ADMMKL.KLIneq`，在 `Definitions.Def_NonconvexSplitting_ADMMKL_KLProperty`
建立在：`LimitingSubdiff`

```lean
def KLIneq {X : Type*} [NormedAddCommGroup X] [InnerProductSpace ℝ X]
    (f : X → EReal) (xhat : X) (η : ℝ) (V : Set X) (φ : ℝ → ℝ) : Prop :=
  ∀ x ∈ V, f xhat < f x → f x < f xhat + (η : EReal) →
    ∀ v ∈ LimitingSubdiff f x, 1 ≤ deriv φ (f x - f xhat).toReal * ‖v‖
```

### 215. stateProb（第 2 层）
3 篇，2 个文件，1 种写法 | 领域 reinforcement-learning 第 8 | 领域：reinforcement-learning、dynamic-programming
采用：`StructEstMDP.FiniteTime.stateDist`，在 `Definitions.Def_StructEstMDP_FiniteTime_Setting`
其他副本的名字：`stateProb` 1、`stateDist` 1
建立在：`OccupationDist`

```lean
noncomputable def stateDist {S A : Type*} [Fintype S] [DecidableEq S] [Fintype A]
    (P : S → A → S → ℝ) (ρ : S → ℝ) (π : S → A → ℝ) (t : ℕ) (s : S) : ℝ :=
  ∑ s₀, ρ s₀ * OccupationDist π P s₀ t s
```

### 216. bern（第 0 层）
14 篇，16 个文件，1 种写法 | 全局榜 第 183 | 领域：bandits、regret、lower-bound
采用：`OfflineStochMatch.Attenuation.bern`，在 `Definitions.Def_OfflineStochMatch_Attenuation_Setting`
其他副本的名字：`bern` 5、`prior` 3、`binaryCoinMass` 1、`bitW` 1、`bernProb` 1

```lean
def bern (q : ℝ) (b : Bool) : ℝ := if b then q else 1 - q
```

### 217. IsProx（第 0 层）
6 篇，1 个文件，1 种写法 | 全局榜 第 184 | 领域：convex-optimization、convergence-rate、primal-dual
采用：`ThreeOpSplitting.ConvexRates.IsProx`，在 `Definitions.Def_ThreeOpSplitting_ConvexRates_Problem`

```lean
def IsProx {H : Type*} [NormedAddCommGroup H] [InnerProductSpace ℝ H]
    (γ : ℝ) (f : H → EReal) (P : H → H) : Prop :=
  ∀ x y : H, f (P x) + ((‖P x - x‖ ^ 2 / (2 * γ) : ℝ) : EReal) ≤
    f y + ((‖y - x‖ ^ 2 / (2 * γ) : ℝ) : EReal)
```

### 218. purePayoff（第 2 层）
3 篇，1 个文件，1 种写法 | 全局榜 第 185 | 领域：game-theory、nash-equilibrium、fixed-point
采用：`DGPNash.NashMap.purePayoff`，在 `Definitions.Def_DGPNash_NashMap_nashMap`
建立在：`expectedPayoff`

```lean
def purePayoff {ι : Type*} [Fintype ι] [DecidableEq ι]
    {S : ι → Type*} [∀ i, Fintype (S i)] [∀ i, DecidableEq (S i)]
    (u : ι → (∀ i, S i) → ℝ) (x : ∀ i, S i → ℝ) (p : ι) (j : S p) : ℝ :=
  AGT.expectedPayoff u (Function.update x p (fun k => if k = j then 1 else 0)) p
```

### 219. empRisk（第 0 层）
3 篇，4 个文件，1 种写法 | 全局榜 第 186 | 领域：learning-theory、stability
采用：`UnderstandingML.empRisk`，在 `Definitions.Def_UnderstandingML_Framework`
其他副本的名字：`empRisk` 4

```lean
noncomputable def empRisk (loss : Hyp → Z → ℝ) {m : ℕ} (S : Fin m → Z) (h : Hyp) : ℝ :=
  (∑ i, loss h (S i)) / m
```

### 220. genDirDeriv（第 0 层）
3 篇，1 个文件，1 种写法 | 全局榜 第 188 | 领域：nonsmooth-analysis、stochastic-programming
采用：`ClarkeGradients.Shared.genDirDeriv`，在 `Definitions.Def_ClarkeGradients_Shared_genDirDeriv`

```lean
noncomputable def genDirDeriv {n : ℕ} (f : EuclideanSpace ℝ (Fin n) → ℝ)
    (x v : EuclideanSpace ℝ (Fin n)) : ℝ :=
  limsup (fun p : EuclideanSpace ℝ (Fin n) × ℝ => (f (x + p.1 + p.2 • v) - f (x + p.1)) / p.2)
    (𝓝 (0 : EuclideanSpace ℝ (Fin n)) ×ˢ 𝓝[>] (0 : ℝ))
```

### 221. kStar（第 0 层）
3 篇，3 个文件，3 种写法 | 全局榜 第 189 | 领域：concentration、distributionally-robust-optimization
采用：`DistFreePricing.Maximin.kStar`，在 `Definitions.Def_DistFreePricing_Maximin_Setting`
其他副本的名字：`kStar` 2、`kstar` 1

```lean
noncomputable def kStar (t : ℝ) : ℝ :=
  (Real.sqrt (t ^ 2 + 1) + t) ^ ((1 : ℝ) / 3) - (Real.sqrt (t ^ 2 + 1) - t) ^ ((1 : ℝ) / 3)
```

### 222. total（第 0 层）
6 篇，6 个文件，1 种写法 | 全局榜 第 190 | 领域：nash-equilibrium、multinomial-logit、revenue-management
采用：`TradingPostNSW.Leontief.bidPrice`，在 `Definitions.Def_TradingPostNSW_Leontief_Setting`
其他副本的名字：`total` 1、`qSum` 1、`qTotRegion` 1、`S` 1、`colSum` 1

```lean
def bidPrice (b : Fin n → Fin m → ℝ) (j : Fin m) : ℝ := ∑ i, b i j
```

### 223. tvDist（第 0 层）
11 篇，11 个文件，4 种写法 | 领域 markov-chain 第 7 | 领域：markov-chain、concentration、reinforcement-learning
采用：`FoundationsRL.GeneralDM.totalVariationDiscrete`，在 `Definitions.Def_FoundationsRL_GeneralDM_Divergences`
其他副本的名字：`tvDist` 6、`totalVariation` 2、`tv` 1、`totalVariationDiscrete` 1、`dTV` 1

```lean
noncomputable def totalVariationDiscrete {Y : Type*} [Fintype Y] (P Q : Y → ℝ) : ℝ :=
  (1 / 2) * ∑ y, |P y - Q y|
```

### 224. ambiguitySet（第 1 层）
5 篇，2 个文件，2 种写法 | 领域 wasserstein 第 5 | 领域：wasserstein、distributionally-robust-optimization、operations-research
采用：`WassersteinDRO.Duality.ambiguitySet`，在 `Definitions.Def_WassersteinDRO_Duality_ambiguitySet`
其他副本的名字：`ambiguitySet` 2
建立在：`wassersteinDistance`

```lean
def ambiguitySet {E : Type*} [MeasurableSpace E] [NormedAddCommGroup E]
    (ε p : ℝ) (Ξ : Set E) (PN : Measure E) : Set (Measure E) :=
  {Q | Q Set.univ = 1 ∧ Q Ξᶜ = 0 ∧ wassersteinDistance p Q PN ≤ ENNReal.ofReal ε}
```

### 225. CharVec（第 0 层）
16 篇，20 个文件，2 种写法 | 全局榜 第 192 | 领域：queueing、game-theory、cooperative-games
采用：`JSQHalfinWhitt.Tightness.indicatorState`，在 `Definitions.Def_JSQHalfinWhitt_Tightness_Stationary`
其他副本的名字：`CharVec` 9、`pureLottery` 2、`chi` 2、`pointMass` 2、`pureMixed` 1

```lean
noncomputable def indicatorState {S : Type*} (q' : S) : S → ℝ :=
  fun r => if r = q' then 1 else 0
```

### 226. brownianFiltration（第 1 层）
14 篇，1 个文件，1 种写法 | 全局榜 第 194 | 领域：stochastic-control、value-function、optimal-stopping
采用：`Peng1990.SMP.brownianFiltration`，在 `Definitions.Def_Peng1990_SMP_Stochastic`
建立在：`IsStdBrownian`

```lean
noncomputable def brownianFiltration {d : ℕ} {P : Measure Ω} {B : NNReal → Ω → Fin d → ℝ}
    (hB : IsStdBrownian P B) : Filtration NNReal mΩ :=
  Filtration.natural B (fun t => (hB.meas t).stronglyMeasurable)
```

### 227. gradientLimits（第 0 层）
4 篇，1 个文件，1 种写法 | 全局榜 第 195 | 领域：nonsmooth-analysis、stochastic-programming
采用：`ClarkeGradients.Shared.gradientLimits`，在 `Definitions.Def_ClarkeGradients_Shared_generalizedGradient`

```lean
def gradientLimits {n : ℕ} (f : EuclideanSpace ℝ (Fin n) → ℝ)
    (x : EuclideanSpace ℝ (Fin n)) : Set (EuclideanSpace ℝ (Fin n)) :=
  {ζ | ∃ h : ℕ → EuclideanSpace ℝ (Fin n), Tendsto h atTop (𝓝 0) ∧
    (∀ i, DifferentiableAt ℝ f (x + h i)) ∧
    Tendsto (fun i => gradient f (x + h i)) atTop (𝓝 ζ)}
```

### 228. limitMatrix（第 1 层）
5 篇，1 个文件，1 种写法 | 领域 markov-decision-process 第 5 | 领域：markov-decision-process、dynamic-programming、linear-programming
采用：`BlackwellDiscreteDP.NearOne.limitMatrix`，在 `Definitions.Def_BlackwellDiscreteDP_NearOne_LimitMatrix`
建立在：`cesaroMean`

```lean
noncomputable def limitMatrix (P : Matrix n n ℝ) : Matrix n n ℝ :=
  limUnder atTop (cesaroMean P)
```

### 229. IsResolvent（第 0 层）
8 篇，2 个文件，1 种写法 | 全局榜 第 196 | 领域：primal-dual、convex-optimization
采用：`ThreeOpSplitting.Convergence.IsResolvent`，在 `Definitions.Def_ThreeOpSplitting_Convergence_MonotoneOperators`
其他副本的名字：`IsResolvent` 2

```lean
def IsResolvent {H : Type*} [NormedAddCommGroup H] [InnerProductSpace ℝ H]
    (γ : ℝ) (A : H → Set H) (J : H → H) : Prop :=
  ∀ x : H, γ⁻¹ • (x - J x) ∈ A (J x)
```

### 230. binomPMF（第 0 层）
6 篇，6 个文件，1 种写法 | 全局榜 第 197 | 领域：operations-research、revenue-management、bandits
采用：`AgrawalGoyalTS.TwoArmed.binomPMF`，在 `Definitions.Def_AgrawalGoyalTS_TwoArmed_BetaBinomial`
其他副本的名字：`binomPMF` 2、`binomialProbabilityMass` 1、`binPmf` 1、`binomWeight` 1、`binomPmf` 1

```lean
noncomputable def binomPMF (n : ℕ) (p : ℝ) (k : ℕ) : ℝ :=
  (n.choose k : ℝ) * p ^ k * (1 - p) ^ (n - k)
```

### 231. theta（第 0 层）
4 篇，2 个文件，1 种写法 | 全局榜 第 198 | 领域：convex-optimization、convergence-rate
采用：`NesterovFB.Rates.theta`，在 `Definitions.Def_NesterovFB_Rates_Algorithm`
其他副本的名字：`theta` 2

```lean
noncomputable def theta {H : Type*} (Ψ : H → EReal) (Φ : H → ℝ) (x : H) : EReal :=
  Ψ x + (Φ x : EReal)
```

### 232. potential1（第 2 层）
3 篇，2 个文件，2 种写法 | 领域 online-algorithms 第 3 | 领域：online-algorithms、primal-dual、potential-function
采用：`OnlinePrimalDual.OnlineSetCover.potential`，在 `Definitions.Def_OnlinePrimalDual_OnlineSetCover_potential`
其他副本的名字：`potential1` 1、`potential` 1
建立在：`coveredBy`、`SetCoverInstance`

```lean
noncomputable def potential {E T : Type*} [Fintype E] [Fintype T] [DecidableEq T]
    (inst : SetCoverInstance E T) (w : T → ℝ) (C : Finset T) (α : ℝ) : ℝ :=
  let n : ℝ := (Fintype.card E : ℝ)
  (∑ e ∈ Finset.univ.filter (fun e => ¬ coveredBy inst C e), n ^ (2 * elementWeight inst w e)) +
    n * Real.exp ((1 / (2 * α)) *
      ∑ t : T, (inst.c t * (if t ∈ C then (1 : ℝ) else 0) - 3 * w t * inst.c t * Real.log n))
```

### 233. BertsekasKConvex（第 0 层）
3 篇，1 个文件，1 种写法 | 全局榜 第 199 | 领域：inventory、dynamic-programming、pricing
采用：`BertsekasKConvex`，在 `Definitions.Def_BertsekasKConvex`

```lean
def BertsekasKConvex (K : ℝ) (g : ℝ → ℝ) : Prop :=
  ∀ z b y : ℝ, 0 ≤ z → 0 < b →
    g y + (z / b) * (g y - g (y - b)) ≤ K + g (z + y)
```

### 234. load（第 0 层）
5 篇，11 个文件，3 种写法 | 全局榜 第 201 | 领域：scheduling、linear-programming、mechanism-design
采用：`NSWApxHard.Reduction.utility`，在 `Definitions.Def_NSWApxHard_Reduction_Welfare`
其他副本的名字：`load` 10、`utility` 1

```lean
def utility (u : A → B → ℝ) (x : B → A) (a : A) : ℝ :=
  ∑ i ∈ univ.filter (fun i => x i = a), u a i
```

### 235. IsDensity（第 0 层）
5 篇，4 个文件，4 种写法 | 全局榜 第 202 | 领域：convex-analysis
采用：`CrowdContest.Pooling.IsDensity`，在 `Definitions.Def_CrowdContest_Pooling_Density`
其他副本的名字：`IsDensity` 4

```lean
def IsDensity (φ : ℝ → ℝ) : Prop :=
  Measurable φ ∧ (∀ x, 0 ≤ φ x) ∧ ∫ x, φ x = 1
```

### 236. expSales（第 0 层）
8 篇，2 个文件，1 种写法 | 领域 newsvendor 第 4 | 领域：newsvendor、supply-chain、comparative-statics
采用：`SupplyChainTheory.expSales`，在 `Definitions.Def_SupplyChainTheory_contracts`
其他副本的名字：`expSales` 2

```lean
noncomputable def expSales (D : Measure ℝ) (Q : ℝ) : ℝ := ∫ d, min Q d ∂D
```

### 237. InducedSetOrder（第 0 层）
5 篇，1 个文件，1 种写法 | 全局榜 第 203 | 领域：comparative-statics、fixed-point
采用：`Supermodularity.Lattices.InducedSetOrder`，在 `Definitions.Def_Supermodularity_Lattices_InducedSetOrder`

```lean
def InducedSetOrder {X : Type*} [Lattice X] (A B : Set X) : Prop :=
  ∀ ⦃a : X⦄, a ∈ A → ∀ ⦃b : X⦄, b ∈ B → a ⊓ b ∈ A ∧ a ⊔ b ∈ B
```

### 238. multiplicity（第 0 层）
5 篇，4 个文件，1 种写法 | 全局榜 第 204 | 领域：nash-equilibrium、price-of-anarchy、game-theory
采用：`CongestionPoA.AsymSum.load`，在 `Definitions.Def_CongestionPoA_AsymSum_Model`
其他副本的名字：`load` 3、`multiplicity` 1

```lean
def load (A : ι → Finset E) (e : E) : ℕ := (Finset.univ.filter (fun i => e ∈ A i)).card
```

### 239. matchings（第 1 层）
3 篇，2 个文件，1 种写法 | 全局榜 第 205 | 领域：matching、equilibrium、dynamic-pricing
采用：`AssignmentGame.CoreCorners.matchings`，在 `Definitions.Def_AssignmentGame_CoreCorners_Game`
其他副本的名字：`matchings` 2
建立在：`IsMatching`

```lean
noncomputable def matchings (A : Finset M) (B : Finset N) : Finset (Finset (M × N)) :=
  open Classical in (A ×ˢ B).powerset.filter (IsMatching A B)
```

### 240. partialDeriv（第 0 层）
9 篇，10 个文件，3 种写法 | 全局榜 第 206 | 领域：dynamic-programming、strong-convexity、optimal-stopping
采用：`SwitchOptStop.Boundary.pd`，在 `Definitions.Def_SwitchOptStop_Boundary_Value`
其他副本的名字：`partialDeriv` 4、`pd` 2、`partialJ` 1、`dFoot` 1、`grad` 1

```lean
noncomputable def pd (i : Fin 2) (f : Pt → ℝ) (x : Pt) : ℝ :=
  fderiv ℝ f x (Pi.single i 1)
```

### 241. pullCount（第 0 层）
4 篇，2 个文件，2 种写法 | 全局榜 第 207 | 领域：regret、bandits、martingale
采用：`ImprovedLinBandits.UCBDelta.pullCount`，在 `Definitions.Def_ImprovedLinBandits_UCBDelta_armModel`
其他副本的名字：`pullCount` 2

```lean
def pullCount {Ω : Type*} {d : ℕ} (I : ℕ → Ω → Fin d) (i : Fin d) (t : ℕ) (ω : Ω) : ℕ :=
  ((Finset.range t).filter (fun s => I (s + 1) ω = i)).card
```

### 242. pbWeight（第 0 层）
3 篇，2 个文件，1 种写法 | 全局榜 第 208 | 领域：concentration、probability、robust-optimization
采用：`SpectralSparsify.Sampling.outcomeProb`，在 `Definitions.Def_SpectralSparsify_Sampling_BernoulliSubset`
其他副本的名字：`pbWeight` 1、`outcomeProb` 1

```lean
def outcomeProb {α : Type*} [DecidableEq α] (E : Finset α) (p : α → ℝ) (T : Finset α) : ℝ :=
  (∏ e ∈ T, p e) * ∏ e ∈ E \ T, (1 - p e)
```

### 243. lastPair（第 0 层）
6 篇，4 个文件，1 种写法 | 领域 average-cost 第 2 | 领域：average-cost、markov-decision-process、inventory
采用：`FeinbergLiang.ACOE.lastPair`，在 `Definitions.Def_FeinbergLiang_ACOE_MDP`
其他副本的名字：`lastPair` 4

```lean
def lastPair (t : ℕ) (h : Π _ : Finset.Iic t, X × A) : X × A :=
  h ⟨t, Finset.mem_Iic.mpr le_rfl⟩
```

### 244. IsWardropEquilibrium（第 1 层）
4 篇，1 个文件，1 种写法 | 领域 price-of-anarchy 第 8 | 领域：price-of-anarchy、nash-equilibrium、asymptotics
采用：`KellyStochasticNetworks.IsWardropEquilibrium`，在 `Definitions.Def_KellyStochasticNetworks_Wardrop`
建立在：`wardropFeasible`、`bundleUtility`

```lean
def IsWardropEquilibrium {J R Sd : ℕ} (A : Fin J → Fin R → ℝ) (s : Fin R → Fin Sd)
    (D : Fin J → ℝ → ℝ) (f : Fin Sd → ℝ) (x : Fin R → ℝ) : Prop :=
  x ∈ wardropFeasible s f ∧
    ∀ r r' : Fin R, s r' = s r → 0 < x r →
      (∑ j, D j (linkFlow A x j) * A j r) ≤ ∑ j, D j (linkFlow A x j) * A j r'
```

### 245. psdSqrt（第 0 层）
4 篇，3 个文件，1 种写法 | 全局榜 第 209 | 领域：distributionally-robust-optimization、semidefinite-programming、operations-research
采用：`WassersteinDRO.Shrinkage.psdSqrt`，在 `Definitions.Def_WassersteinDRO_Shrinkage_psdSqrt`
其他副本的名字：`psdSqrt` 3

```lean
noncomputable def psdSqrt {n : Type*} [Fintype n] [DecidableEq n] (A : Matrix n n ℝ) :
    Matrix n n ℝ :=
  if h : ∃ B : Matrix n n ℝ, B.PosSemidef ∧ B * B = A then h.choose else 0
```

### 246. grad（第 0 层）
3 篇，3 个文件，1 种写法 | 全局榜 第 210 | 领域：linear-programming
采用：`VanderbeiLP.SelfDual.rho`，在 `Definitions.Def_VanderbeiLP_SelfDual_HomogeneousSelfDual`
其他副本的名字：`grad` 2、`rho` 1

```lean
def rho {n : ℕ} (A : Matrix (Fin n) (Fin n) ℝ) (x z : Fin n → ℝ) : Fin n → ℝ :=
  A *ᵥ x + z
```

### 247. PolyTimeComputable（第 0 层）
15 篇，1 个文件，1 种写法 | 领域 scheduling 第 6 | 领域：scheduling、reduction、assortment-optimization
采用：`CookPvsNP.PolyTimeComputable`，在 `Definitions.Def_CookPvsNP_defs`

```lean
def PolyTimeComputable {Sym₁ Sym₂ : Type} (f : List Sym₁ → List Sym₂) : Prop :=
  ∃ (Γ : Type) (_ : Fintype Γ) (ι₁ : Sym₁ ↪ Γ) (ι₂ : Sym₂ ↪ Γ) (M : TM Γ) (k : ℕ),
    ∀ x : List Sym₁,
      M.HaltsWithin (x.length ^ k + k) (x.map ι₁) ∧
      M.output (M.run (x.length ^ k + k) (M.init (x.map ι₁))) = (f x).map (some ∘ ι₂)
```

### 248. IsSubgradient_e5ee（第 0 层）
4 篇，1 个文件，1 种写法 | 全局榜 第 211 | 领域：convex-analysis、online-learning、semidefinite-programming
采用：`ShorNonsmooth.AlmostDiff.IsSubgradient`，在 `Definitions.Def_ShorNonsmooth_AlmostDiff_IsSubgradient`

```lean
def IsSubgradient {n : ℕ} (f : EuclideanSpace ℝ (Fin n) → ℝ)
    (x₀ g : EuclideanSpace ℝ (Fin n)) : Prop :=
  ∀ x : EuclideanSpace ℝ (Fin n), f x - f x₀ ≥ inner ℝ g (x - x₀)
```

### 249. nnz（第 0 层）
3 篇，4 个文件，1 种写法 | 全局榜 第 212 | 领域：无
采用：`SubsetShrink.DFO.l0`，在 `Definitions.Def_SubsetShrink_DFO_Model`
其他副本的名字：`l0` 3、`nnz` 1

```lean
noncomputable def l0 {p : ℕ} (β : E p) : ℕ :=
  (Finset.univ.filter (fun i => β i ≠ 0)).card
```

### 250. Loss（第 0 层）
3 篇，1 个文件，1 种写法 | 全局榜 第 214 | 领域：learning-theory、newsvendor
采用：`FoundationsML.Stability.Loss`，在 `Definitions.Def_FoundationsML_Stability_Loss`

```lean
noncomputable def Loss {X Y Y' : Type*} (L : Y' → Y → ℝ) (h : X → Y') (z : X × Y) : ℝ :=
  L (h z.1) z.2
```

### 251. phiDiv（第 0 层）
3 篇，1 个文件，1 种写法 | 全局榜 第 215 | 领域：distributionally-robust-optimization、robust-optimization
采用：`PhiDivRobust.Counterpart.phiDiv`，在 `Definitions.Def_PhiDivRobust_Counterpart_phiDiv`

```lean
noncomputable def phiDiv {m : ℕ} (φ : ℝ → EReal) (p q : Fin m → ℝ) : EReal :=
  ∑ i, (q i : EReal) * φ (p i / q i)
```

### 252. phiInvZero（第 0 层）
4 篇，4 个文件，1 种写法 | 全局榜 第 216 | 领域：stochastic-optimization、pricing、comparative-statics
采用：`StartupExit.ExitChoice.h`，在 `Definitions.Def_StartupExit_ExitChoice_OrderStats`
其他副本的名字：`phiInvZero` 1、`pis` 1、`tau2` 1、`h` 1

```lean
noncomputable def h : ℝ := 1 / 2
```

### 253. thetaB（第 0 层）
3 篇，3 个文件，2 种写法 | 全局榜 第 217 | 领域：comparative-statics、monopoly-pricing、threshold
采用：`ArtShortage.CashSubsidy.p1`，在 `Definitions.Def_ArtShortage_CashSubsidy_Model`
其他副本的名字：`thetaB` 1、`p1` 1、`αhat1` 1、`αhat2` 1

```lean
def p1 (q1 : ℝ) : ℝ := 1 - q1
```

### 254. Standing_a946（第 0 层）
3 篇，3 个文件，3 种写法 | 全局榜 第 218 | 领域：pricing、monopoly-pricing、revenue-management
采用：`RegretPricing.Structure.WTP.Standing`，在 `Definitions.Def_RegretPricing_Structure_Model`
其他副本的名字：`Standing` 3

```lean
def WTP.Standing (D : WTP) : Prop :=
  0 ≤ D.a ∧ D.a < D.b ∧ (∀ x, 0 ≤ D.f x) ∧ (∀ x, x ∉ Set.Icc D.a D.b → D.f x = 0) ∧
    Integrable D.f ∧ ∫ x, D.f x = 1 ∧ ContinuousOn D.f (Set.Icc D.a D.b)
```

### 255. Policy_5c95（第 0 层）
10 篇，10 个文件，10 种写法 | 全局榜 第 219 | 领域：concentration、regret、bandits
采用：`MNLBandit.UCB.Policy`，在 `Definitions.Def_MNLBandit_UCB_Setting`
其他副本的名字：`Policy` 10

```lean
abbrev Policy (N : ℕ) := (t : ℕ) → (Fin t → Option (Fin N)) → Finset (Fin N)
```

### 256. markovChainMeasure（第 1 层）
5 篇，1 个文件，1 种写法 | 领域 gittins-index 第 2 | 领域：gittins-index、bandits、optimal-stopping
采用：`BanditAlgorithm.markovChainMeasure`，在 `Definitions.Def_GittinsIndex`
建立在：`markovChainStep`

```lean
noncomputable def markovChainMeasure (P : Kernel S S) [IsMarkovKernel P] (x : S) :
    Measure (ℕ → S) :=
  Kernel.trajMeasure (X := fun _ ↦ S) (Measure.dirac x) (markovChainStep P)
```

### 257. demandPathLaw（第 1 层）
6 篇，1 个文件，1 种写法 | 领域 lost-sales 第 4 | 领域：inventory、lost-sales、approximation
采用：`CappedBaseStock.demandPathLaw`，在 `Definitions.Def_CappedBaseStock_Model`
建立在：`DemandLaw`

```lean
def demandPathLaw (P : DemandLaw) : Measure DemandPath :=
  Measure.infinitePi (fun _ : ℕ => P.law)
```

### 258. eval（第 1 层）
21 篇，1 个文件，1 种写法 | 领域 mean-field-games 第 6 | 领域：stochastic-control、mean-field-games、value-function
采用：`Peng1990.SMP.SimpleIntegrand.eval`，在 `Definitions.Def_Peng1990_SMP_Stochastic`
建立在：`SimpleIntegrand`

```lean
noncomputable def eval (H : SimpleIntegrand 𝓕 P T) (s : NNReal) (ω : Ω) : ℝ :=
  ∑ i : Fin H.r, if H.t i.castSucc < s ∧ s ≤ H.t i.succ then H.ξ i ω else 0
```

### 259. betterThan（第 0 层）
3 篇，3 个文件，1 种写法 | 全局榜 第 220 | 领域：concentration、multinomial-logit、bandits
采用：`RevenueOrdered.UDPmin.thresholdSet`，在 `Definitions.Def_RevenueOrdered_UDPmin_Model`
其他副本的名字：`betterThan` 1、`levelSet` 1、`thresholdSet` 1

```lean
noncomputable def thresholdSet (r : C → ℝ) (t : ℝ) : Finset C :=
  Finset.univ.filter (fun x => t ≤ r x)
```

### 260. stdNormalPDF（第 0 层）
8 篇，11 个文件，3 种写法 | 全局榜 第 221 | 领域：newsvendor、inventory、principal-agent
采用：`OAI.UniformSparsestCut.GaussianCDF.φ`，在 `Definitions.Def_OAIQWUS000`
其他副本的名字：`stdNormalPDF` 3、`phi` 2、`φ` 2、`density` 2、`stdNormalPdf` 1

```lean
def φ (x : ℝ) : ℝ := gaussianPDFReal 0 1 x
```

### 261. UsualOrder（第 0 层）
4 篇，1 个文件，1 种写法 | 全局榜 第 222 | 领域：revenue-management、dynamic-programming、probability
采用：`StochasticOrders.Usual.UsualOrder`，在 `Definitions.Def_StochasticOrders_Usual_UsualOrder`

```lean
def UsualOrder (μ : Measure Ω) (ν : Measure Ω') (X : Ω → ℝ) (Y : Ω' → ℝ) : Prop :=
  ∀ x : ℝ, μ {ω | x < X ω} ≤ ν {ω | x < Y ω}
```

### 262. maxFn（第 0 层）
5 篇，4 个文件，1 种写法 | 全局榜 第 223 | 领域：optimal-stopping、online-algorithms
采用：`BilevelSOC.SecondOrder.maxFn`，在 `Definitions.Def_BilevelSOC_SecondOrder_Model`
其他副本的名字：`maxFn` 2、`maxX` 2

```lean
def maxFn {V ι : Type*} [Fintype ι] [Nonempty ι]
    (θ : ι → V → ℝ) (z : V) : ℝ :=
  Finset.univ.sup' Finset.univ_nonempty (fun i => θ i z)
```

### 263. cardinality（第 0 层）
5 篇，6 个文件，1 种写法 | 全局榜 第 224 | 领域：concentration
采用：`FastBestSubset.CDSS.l0`，在 `Definitions.Def_FastBestSubset_CDSS_Setting`
其他副本的名字：`l0` 5、`cardinality` 1

```lean
noncomputable def l0 (β : Fin p → ℝ) : ℕ :=
  (Finset.univ.filter (fun i => β i ≠ 0)).card
```

### 264. expAtt（第 0 层）
3 篇，4 个文件，1 种写法 | 全局榜 第 225 | 领域：dynamic-pricing、revenue-management、mechanism-design
采用：`OfflineStochMatch.Attenuation.expAtt`，在 `Definitions.Def_OfflineStochMatch_Attenuation_Setting`
其他副本的名字：`expAtt` 2、`bondPrice` 1、`decayRatio` 1

```lean
noncomputable def expAtt (α z : ℝ) : ℝ := Real.exp (-(α * z))
```

### 265. IsPmf（第 0 层）
4 篇，4 个文件，1 种写法 | 全局榜 第 226 | 领域：revenue-management、operations-research、load-balancing
采用：`RevenueManagement.IsPmf`，在 `Definitions.Def_RevenueManagement_singleResource`
其他副本的名字：`IsPmf` 2、`IsDistribution` 1、`InX` 1

```lean
def IsPmf (f : ℕ → ℝ) : Prop := (∀ d, 0 ≤ f d) ∧ HasSum f 1
```

### 266. IsEFX（第 0 层）
3 篇，1 个文件，1 种写法 | 全局榜 第 227 | 领域：fair-division、mechanism-design、potential-function
采用：`LittleCharity.EFX.IsEFX`，在 `Definitions.Def_LittleCharity_EFX_Setting`

```lean
def IsEFX {n m : ℕ} (v : Fin n → Finset (Fin m) → ℝ)
    (X : Fin n → Finset (Fin m)) : Prop :=
  ∀ i j, ∀ g ∈ X j, v i ((X j).erase g) ≤ v i (X i)
```

### 267. singularValues（第 0 层）
3 篇，1 个文件，1 种写法 | 全局榜 第 228 | 领域：probability
采用：`HighDimStat.MatrixRank.singularValues`，在 `Definitions.Def_HighDimStat_MatrixRank_Core`

```lean
noncomputable def singularValues {d1 d2 : ℕ} (Θ : Matrix (Fin d1) (Fin d2) ℝ) : Fin d2 → ℝ :=
  fun j => Real.sqrt ((Matrix.posSemidef_conjTranspose_mul_self Θ).1.eigenvalues₀
    ((finCongr (Fintype.card_fin d2)).symm j))
```

### 268. Policy_6f9c（第 0 层）
6 篇，6 个文件，6 种写法 | 全局榜 第 229 | 领域：dynamic-programming、linear-programming、concentration
采用：`TailOptCaching.ETLRU.Policy`，在 `Definitions.Def_TailOptCaching_ETLRU_Model`
其他副本的名字：`Policy` 6

```lean
abbrev Policy := ℕ → State → ℕ → ℕ → ℕ → (ℕ → ℕ)
```

### 269. IsMatching（第 0 层）
3 篇，2 个文件，1 种写法 | 全局榜 第 230 | 领域：matching、equilibrium、dynamic-pricing
采用：`AssignmentGame.CoreCorners.IsMatching`，在 `Definitions.Def_AssignmentGame_CoreCorners_Game`
其他副本的名字：`IsMatching` 2

```lean
def IsMatching (A : Finset M) (B : Finset N) (P : Finset (M × N)) : Prop :=
  P ⊆ A ×ˢ B ∧ (∀ p ∈ P, ∀ q ∈ P, p.1 = q.1 → p = q) ∧ (∀ p ∈ P, ∀ q ∈ P, p.2 = q.2 → p = q)
```

### 270. countingProcess（第 1 层）
5 篇，2 个文件，1 种写法 | 领域 poisson-process 第 3 | 领域：poisson-process、queueing、threshold-policy
采用：`QueueingFundamentals.Foundations.countingProcess`，在 `Definitions.Def_QueueingFundamentals_Foundations_ArrivalProcess`
其他副本的名字：`countingProcess` 1、`blocks` 1
建立在：`partialSum`

```lean
noncomputable def countingProcess {Ω : Type*} (T : ℕ → Ω → ℝ) (t : ℝ) (ω : Ω) : ℕ :=
  {n : ℕ | 1 ≤ n ∧ arrivalTime T n ω ≤ t}.ncard
```

### 271. betaSum（第 0 层）
3 篇，2 个文件，1 种写法 | 全局榜 第 231 | 领域：robust-optimization、online-learning、regret
采用：`OracleRO.ApproxFPL.prefixSum`，在 `Definitions.Def_OracleRO_ApproxFPL_FPL`
其他副本的名字：`betaSum` 1、`prefixSum` 1

```lean
def prefixSum {n : ℕ} (f : ℕ → Fin n → ℝ) (t : ℕ) : Fin n → ℝ :=
  ∑ τ ∈ Finset.Icc 1 t, f τ
```

### 272. Cadlag（第 0 层）
9 篇，4 个文件，3 种写法 | 全局榜 第 232 | 领域：fluid-limit、heavy-traffic、large-deviations
采用：`KurtzProtter91.Integrals.IsCadlag`，在 `Definitions.Def_KurtzProtter91_Integrals_Skorohod`
其他副本的名字：`IsCadlag` 3、`Cadlag` 1

```lean
def IsCadlag {E : Type*} [TopologicalSpace E] (x : NNReal → E) : Prop :=
  (∀ t : NNReal, ContinuousWithinAt x (Set.Ici t) t) ∧
    ∀ t : NNReal, 0 < t → ∃ a : E, Tendsto x (𝓝[<] t) (𝓝 a)
```

### 273. IsProjection（第 0 层）
3 篇，3 个文件，1 种写法 | 全局榜 第 233 | 领域：asymptotics、wasserstein、distributionally-robust-optimization
采用：`PolicyGradTheory.ProjGA.IsProjOnto`，在 `Definitions.Def_PolicyGradTheory_ProjGA_Projection`
其他副本的名字：`IsProjection` 1、`IsProjOnto` 1、`IsNearestPointProj` 1

```lean
def IsProjOnto {E : Type*} [NormedAddCommGroup E] (C : Set E) (Proj : E → E) : Prop :=
  ∀ z : E, Proj z ∈ C ∧ ∀ y ∈ C, ‖z - Proj z‖ ≤ ‖z - y‖
```

### 274. SuppPos（第 0 层）
5 篇，28 个文件，1 种写法 | 全局榜 第 234 | 领域：convex-optimization、combinatorics
采用：`DiscreteConvex.MConvexFunctions.SuppNeg`，在 `Definitions.Def_DiscreteConvex_MConvexFunctions_SuppNeg`
其他副本的名字：`SuppPos` 14、`SuppNeg` 13、`lowerActive` 1、`upperActive` 1

```lean
def SuppNeg {V : Type*} [Fintype V] [DecidableEq V] (x y : V → ℤ) : Finset V :=
  Finset.univ.filter (fun v => x v < y v)
```

### 275. states（第 0 层）
3 篇，5 个文件，2 种写法 | 全局榜 第 235 | 领域：queueing、pricing
采用：`VehicleSharePricing.MultiNet.allocations`，在 `Definitions.Def_VehicleSharePricing_MultiNet_Model`
其他副本的名字：`states` 2、`allocations` 1、`popStates` 1、`stateSpace` 1

```lean
def allocations (ι : Type*) [Fintype ι] [DecidableEq ι] (K : ℕ) : Finset (ι → ℕ) :=
  (Fintype.piFinset fun _ => Finset.range (K + 1)).filter fun k => ∑ c, k c = K
```

### 276. rDeriv（第 0 层）
3 篇，3 个文件，2 种写法 | 全局榜 第 236 | 领域：gittins-index、dynamic-programming、value-function
采用：`LookbackMOT.HL.rDeriv`，在 `Definitions.Def_LookbackMOT_HL_Setting`
其他副本的名字：`rDeriv` 1、`rd` 1、`rderiv` 1

```lean
noncomputable def rDeriv (lam : ℝ → ℝ) (x : ℝ) : ℝ := derivWithin lam (Set.Ioi x) x
```

### 277. envies（第 0 层）
4 篇，2 个文件，2 种写法 | 领域 fair-division 第 3 | 领域：fair-division、potential-function
采用：`LittleCharity.EFX.Envies`，在 `Definitions.Def_LittleCharity_EFX_Setting`
其他副本的名字：`envies` 1、`Envies` 1

```lean
def Envies {n m : ℕ} (v : Fin n → Finset (Fin m) → ℝ)
    (X : Fin n → Finset (Fin m)) (i j : Fin n) : Prop :=
  v i (X i) < v i (X j)
```

### 278. exponent（第 0 层）
18 篇，1 个文件，1 种写法 | 领域 fixed-point 第 3 | 领域：fixed-point、variational-inequality、probability
采用：`OAI.PettyProjection.Scalar.exponent`，在 `Definitions.Def_OAIQWPP000`

```lean
def exponent (n : ℕ) : ℕ := if n = 4 then 1 else 2
```

### 279. children（第 1 层）
4 篇，2 个文件，1 种写法 | 全局榜 第 239 | 领域：operations-research、stochastic-programming、convex-optimization
采用：`StochasticProg.Multistage.Tree.children`，在 `Definitions.Def_StochasticProg_Multistage_Tree`
其他副本的名字：`children` 2
建立在：`Tree`

```lean
def Tree.children (j : T.Node) : Finset T.Node :=
  Finset.univ.filter (fun k => (T.stage k).val = (T.stage j).val + 1 ∧ T.anc k = j)
```

### 280. GammaZero（第 0 层）
3 篇，2 个文件，1 种写法 | 全局榜 第 240 | 领域：convex-analysis、convergence、variational-inequality
采用：`MoreauProx.Decomposition.GammaZero`，在 `Definitions.Def_MoreauProx_Decomposition_ConvexDuality`
其他副本的名字：`IsProperConvexLSC` 1、`GammaZero` 1

```lean
structure GammaZero (f : H → EReal) : Prop where
  ne_bot : ∀ x, f x ≠ ⊥
  exists_ne_top : ∃ x, f x ≠ ⊤
  convex_epigraph : Convex ℝ {p : H × ℝ | f p.1 ≤ (p.2 : EReal)}
  lowerSemicontinuous : LowerSemicontinuous f
```

### 281. hyperrect（第 0 层）
3 篇，3 个文件，1 种写法 | 全局榜 第 241 | 领域：无
采用：`LewisTorczon.BoundPS.box`，在 `Definitions.Def_LewisTorczon_BoundPS_Box`
其他副本的名字：`hyperrect` 2、`box` 1

```lean
def box {n : ℕ} (lo hi : Fin n → EReal) : Set (EuclideanSpace ℝ (Fin n)) :=
  {x | ∀ j, lo j ≤ ((x j : ℝ) : EReal) ∧ ((x j : ℝ) : EReal) ≤ hi j}
```

### 282. DomZ（第 0 层）
4 篇，18 个文件，1 种写法 | 全局榜 第 242 | 领域：convex-optimization、combinatorics
采用：`DiscreteConvex.MConvexFunctions.DomZ`，在 `Definitions.Def_DiscreteConvex_MConvexFunctions_DomZ`
其他副本的名字：`DomZ` 18

```lean
def DomZ {V : Type*} (f : (V → ℤ) → WithTop ℝ) : Set (V → ℤ) :=
  {x | f x ≠ ⊤}
```

### 283. IsCPlus（第 0 层）
4 篇，1 个文件，1 种写法 | 全局榜 第 243 | 领域：heavy-traffic、lyapunov-function、large-deviations
采用：`Reiman84.QueueLength.IsCPlus`，在 `Definitions.Def_Reiman84_QueueLength_Paths`

```lean
def IsCPlus {K : ℕ} (x : ℝ → Fin K → ℝ) : Prop :=
  ContinuousOn x (Set.Ici 0) ∧ 0 ≤ x 0
```

### 284. sampleLaw（第 0 层）
5 篇，6 个文件，2 种写法 | 全局榜 第 244 | 领域：convex-optimization、stochastic-optimization、regret
采用：`LearnStability.Characterization.sampleLaw`，在 `Definitions.Def_LearnStability_Characterization_Setting`
其他副本的名字：`sampleLaw` 6

```lean
noncomputable def sampleLaw (D : Measure Z) (m : ℕ) : Measure (Fin m → Z) :=
  Measure.pi fun _ : Fin m => D
```

### 285. quantile（第 0 层）
5 篇，5 个文件，3 种写法 | 全局榜 第 246 | 领域：concavity、mechanism-design
采用：`AdInterm.SPE.ginv`，在 `Definitions.Def_AdInterm_SPE_VirtualValue`
其他副本的名字：`quantile` 2、`ginv` 1、`cdfInv` 1、`Ginv` 1

```lean
noncomputable def ginv (Y : ℝ → ℝ) (w : ℝ) : ℝ :=
  sInf {x : ℝ | 0 ≤ x ∧ w ≤ Y x}
```

### 286. IsCirculation（第 1 层）
3 篇，1 个文件，1 种写法 | 全局榜 第 247 | 领域：network-flows
采用：`CycleCanceling.MinMean.IsCirculation`，在 `Definitions.Def_CycleCanceling_MinMean_Network`
建立在：`CircNetwork`

```lean
def IsCirculation (N : CircNetwork V) (f : V → V → ℝ) : Prop :=
  (∀ v w, (v, w) ∈ N.E → f v w ≤ N.u v w) ∧
  (∀ v w, (v, w) ∈ N.E → f v w = -f w v) ∧
  (∀ w, ∑ v ∈ Finset.univ.filter (fun v => (w, v) ∈ N.E), f v w = 0)
```

### 287. iidLaw（第 0 层）
5 篇，4 个文件，2 种写法 | 全局榜 第 248 | 领域：distributionally-robust-optimization、strong-convexity、wasserstein
采用：`UnderstandingML.iidLaw`，在 `Definitions.Def_UnderstandingML_Framework`
其他副本的名字：`iidLaw` 2、`pathLaw` 1、`P_inf` 1

```lean
noncomputable def iidLaw (D : Measure Z) (m : ℕ) : Measure (Fin m → Z) :=
  Measure.pi (fun _ ↦ D)
```

### 288. dualCone（第 0 层）
9 篇，3 个文件，2 种写法 | 全局榜 第 250 | 领域：semidefinite-programming、duality、linear-algebra
采用：`ConvexOptimization.dualCone`，在 `Definitions.Def_dualCone`
其他副本的名字：`dualCone` 3

```lean
def dualCone {n : ℕ} (K : Set (EuclideanSpace ℝ (Fin n))) :
    Set (EuclideanSpace ℝ (Fin n)) :=
  {y | ∀ x ∈ K, 0 ≤ ⟪x, y⟫}
```

### 289. Sample（第 0 层）
3 篇，3 个文件，3 种写法 | 全局榜 第 251 | 领域：inventory、dynamic-programming、distributionally-robust-optimization
采用：`OfflineCensoredPricing.Identifiability.Sample`，在 `Definitions.Def_OfflineCensoredPricing_Identifiability_Model`
其他副本的名字：`Sample` 3

```lean
abbrev Sample (K : ℕ) (Nv : Fin K → ℕ) := (i : Fin K) → Fin (Nv i) → ℝ
```

### 290. IsSteadyState（第 0 层）
4 篇，1 个文件，1 种写法 | 全局榜 第 252 | 领域：queueing、heavy-traffic、poisson-process
采用：`QueueingFundamentals.BirthDeath.IsSteadyState`，在 `Definitions.Def_QueueingFundamentals_BirthDeath_Balance`

```lean
def IsSteadyState (lam mu : ℕ → ℝ) (p : ℕ → ℝ) : Prop :=
  (∀ n : ℕ, 0 ≤ p n) ∧ HasSum p 1 ∧ IsBalanced lam mu p
```

### 291. IsIrreducible（第 0 层）
11 篇，9 个文件，4 种写法 | 领域 markov-chain 第 8 | 领域：markov-chain、markov-decision-process、queueing
采用：`MarkovMixing.Irreducible`，在 `Definitions.Def_mm_basic`
其他副本的名字：`IsIrreducible` 5、`Irreducible` 1、`ClosedConnected` 1、`RatesIrreducible` 1、`IsConnectedGraph` 1

```lean
def Irreducible (P : Matrix V V ℝ) : Prop :=
  ∀ x y : V, ∃ t : ℕ, 0 < (P ^ t) x y
```

### 292. dirDeriv（第 0 层）
3 篇，2 个文件，1 种写法 | 全局榜 第 253 | 领域：nonsmooth-analysis
采用：`NonsmoothNewton.Local.dirDeriv`，在 `Definitions.Def_NonsmoothNewton_Local_dirDeriv`
其他副本的名字：`dirDeriv` 2

```lean
noncomputable def dirDeriv {E G : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]
    [NormedAddCommGroup G] [NormedSpace ℝ G] (F : E → G) (x h : E) : G :=
  limUnder (𝓝[>] (0 : ℝ)) (fun t : ℝ => t⁻¹ • (F (x + t • h) - F x))
```

### 293. grad_c65f（第 0 层）
6 篇，6 个文件，1 种写法 | 全局榜 第 255 | 领域：stochastic-control、queueing、heavy-traffic
采用：`ManyServerQED.Scheduling.grad`，在 `Definitions.Def_ManyServerQED_Scheduling_Diffusion`
其他副本的名字：`grad` 6

```lean
noncomputable def grad {k : ℕ} (f : (Fin k → ℝ) → ℝ) (x : Fin k → ℝ) : Fin k → ℝ :=
  fun i => fderiv ℝ f x (Pi.single i 1)
```

### 294. LogConcaveOn（第 0 层）
8 篇，1 个文件，1 种写法 | 全局榜 第 259 | 领域：stochastic-optimization、stochastic-programming、convex-optimization
采用：`ConvexOptimization.LogConcaveOn`，在 `Definitions.Def_LogConcaveOn`

```lean
def LogConcaveOn {E : Type*} [AddCommMonoid E] [SMul ℝ E]
    (s : Set E) (f : E → ℝ) : Prop :=
  (∀ x ∈ s, 0 ≤ f x) ∧
  ∀ x ∈ s, ∀ y ∈ s, ∀ a b : ℝ, 0 ≤ a → 0 ≤ b → a + b = 1 →
    f x ^ a * f y ^ b ≤ f (a • x + b • y)
```

### 295. ind（第 0 层）
11 篇，14 个文件，1 种写法 | 全局榜 第 260 | 领域：information-design、online-learning、mechanism-design
采用：`UnderstandingML.labelR`，在 `Definitions.Def_UnderstandingML_Online`
其他副本的名字：`ind` 3、`bit` 2、`truth` 2、`yval` 1、`act` 1

```lean
def labelR (y : Bool) : ℝ := if y then 1 else 0
```

### 296. cesaroMean（第 0 层）
5 篇，1 个文件，1 种写法 | 领域 markov-decision-process 第 6 | 领域：markov-decision-process、dynamic-programming、linear-programming
采用：`BlackwellDiscreteDP.NearOne.cesaroMean`，在 `Definitions.Def_BlackwellDiscreteDP_NearOne_LimitMatrix`

```lean
noncomputable def cesaroMean (P : Matrix n n ℝ) (N : ℕ) : Matrix n n ℝ :=
  ((N : ℝ) + 1)⁻¹ • ∑ k ∈ Finset.range (N + 1), P ^ k
```

### 297. erealExpectation（第 0 层）
5 篇，1 个文件，1 种写法 | 全局榜 第 261 | 领域：wasserstein、distributionally-robust-optimization、duality
采用：`WassersteinDRO.Duality.erealExpectation`，在 `Definitions.Def_WassersteinDRO_Duality_erealExpectation`

```lean
noncomputable def erealExpectation {E : Type*} [MeasurableSpace E] (Q : Measure E)
    (f : E → EReal) : EReal :=
  if ∫⁻ x, (f x).toENNReal ∂Q = ⊤ then ⊤
  else ((∫⁻ x, (f x).toENNReal ∂Q : ENNReal) : EReal) -
    ((∫⁻ x, (-(f x)).toENNReal ∂Q : ENNReal) : EReal)
```

### 298. applyA（第 1 层）
5 篇，2 个文件，1 种写法 | 全局榜 第 262 | 领域：fixed-point、convex-optimization、probability
采用：`HighDimStat.MatrixRank.observationOp`，在 `Definitions.Def_HighDimStat_MatrixRank_Core`
其他副本的名字：`applyA` 1、`observationOp` 1
建立在：`frob`

```lean
def observationOp {d1 d2 n : ℕ} (Xs : Fin n → Matrix (Fin d1) (Fin d2) ℝ)
    (Θ : Matrix (Fin d1) (Fin d2) ℝ) : Fin n → ℝ :=
  fun i => traceInner (Xs i) Θ
```

### 299. IsBM（第 0 层）
3 篇，3 个文件，1 种写法 | 全局榜 第 263 | 领域：markov-decision-process、convergence-rate、dynamic-programming
采用：`DiscountedDP.Stationary.IsBM`，在 `Definitions.Def_DiscountedDP_Stationary_Model`
其他副本的名字：`IsBM` 2、`IsBddPayoff` 1

```lean
def IsBM {S : Type*} [MeasurableSpace S] (u : S → ℝ) : Prop :=
  Measurable u ∧ ∃ C : ℝ, ∀ s, |u s| ≤ C
```

### 300. empMean（第 0 层）
3 篇，5 个文件，2 种写法 | 全局榜 第 264 | 领域：learning-theory、concentration
采用：`VarianceRegularization.Localized.empMean`，在 `Definitions.Def_VarianceRegularization_Localized_RobustRisk`
其他副本的名字：`empMean` 5

```lean
noncomputable def empMean {X : Type*} {n : ℕ} (s : Fin n → X) (f : X → ℝ) : ℝ :=
  (1 / (n : ℝ)) * ∑ i, f (s i)
```

## 定理（全部是平台上已证明的现有定理，直接采用）

### T1. AGT.brouwer_fixed_point
18 篇 | 全局榜 第 1

```lean
theorem).  Every continuous self-map of a nonempty compact convex subset of a
finite-dimensional real normed space has a fixed point.

The nonemptiness hypothesis is essential: the empty set is compact and
convex, and the (empty) self-map of it has no fixed point.  Mathlib currently
has no form of this theorem, which is precisely why it is worth having as a
milestone. -/
theorem brouwer_fixed_point {E : Type*} [NormedAddCommGroup E]
    [NormedSpace ℝ E] [FiniteDimensional ℝ E] {K : Set E}
    (hKconv : Convex ℝ K) (hKcpt : IsCompact K) (hKne : K.Nonempty)
    (f : E → E) (hf : ContinuousOn f K) (hfK : Set.MapsTo f K K) :
    ∃ x ∈ K, f x = x := by
  sorry

end AGT
```

### T2. Brouwer.exists_fixedPoint_euclideanSpace
18 篇 | 全局榜 第 2

```lean
theorem Brouwer.exists_fixedPoint_euclideanSpace {d : ℕ} {K : Set (EuclideanSpace ℝ (Fin d))} (hKconv : Convex ℝ K)
    (hKcpt : IsCompact K) (hKne : K.Nonempty)
    (f : EuclideanSpace ℝ (Fin d) → EuclideanSpace ℝ (Fin d)) (hf : ContinuousOn f K)
    (hfK : MapsTo f K K) : ∃ x ∈ K, f x = x
```

### T3. LinearOptimization.farkas_cone_corollary
11 篇 | 全局榜 第 3

```lean
theorem LinearOptimization.farkas_cone_corollary {m n : ℕ} (A : Fin n → (Fin m → ℝ))
    (b : Fin m → ℝ)
    (h : ∀ p : Fin m → ℝ, (∀ i, 0 ≤ p ⬝ᵥ A i) → 0 ≤ p ⬝ᵥ b) :
    ∃ lam : Fin n → ℝ, (∀ i, 0 ≤ lam i) ∧ b = ∑ i, lam i • A i
```

### T4. LinearOptimization.farkas_inequality_form
10 篇 | 全局榜 第 4

```lean
theorem LinearOptimization.farkas_inequality_form {m n : ℕ} (A : Matrix (Fin m) (Fin n) ℝ)
    (b : Fin m → ℝ) (c : Fin n → ℝ) (d : ℝ)
    (hfeas : ∃ x : Fin n → ℝ, A.mulVec x ≤ b) :
    (∀ x : Fin n → ℝ, A.mulVec x ≤ b → c ⬝ᵥ x ≤ d) ↔
      ∃ p : Fin m → ℝ, 0 ≤ p ∧ Aᵀ.mulVec p = c ∧ p ⬝ᵥ b ≤ d
```

### T5. BanditAlgorithm.gittins_index_theorem
3 篇 | 全局榜 第 5

```lean
theorem BanditAlgorithm.gittins_index_theorem {k : ℕ} {S : Type*} [MeasurableSpace S]
    [StandardBorelSpace S] (P : Kernel S S) [IsMarkovKernel P]
    {r : S → ℝ} (hr : Measurable r) {α : ℝ} (hα0 : 0 < α) (hα1 : α < 1)
    (hint : DiscountedRewardIntegrable P r α)
    (πstar : MarkovBanditPolicy k S) (hπ : IsGittinsIndexPolicy P r α πstar)
    (x : Fin k → S) :
    markovBanditDiscountedValue P r α πstar x =
      ⨆ π : MarkovBanditPolicy k S, markovBanditDiscountedValue P r α π x
```

### T6. LinearOptimization.farkas_lemma
13 篇 | 全局榜 第 6

```lean
theorem LinearOptimization.farkas_lemma {m n : ℕ} (A : Matrix (Fin m) (Fin n) ℝ)
    (b : Fin m → ℝ) :
    Xor' (∃ x : Fin n → ℝ, 0 ≤ x ∧ A.mulVec x = b)
      (∃ p : Fin m → ℝ, 0 ≤ Aᵀ.mulVec p ∧ p ⬝ᵥ b < 0)
```

### T7. PricingRM.DetHeuristic.gallego_bound
4 篇 | 全局榜 第 7

```lean
theorem gallego_bound {Ω : Type*} [MeasurableSpace Ω] (P : Measure Ω) [IsProbabilityMeasure P]
    (X : Ω → ℝ) (hX : MemLp X 2 P) (C : ℝ) :
    ∫ ω, max (X ω - C) 0 ∂P ≤
        (Real.sqrt (variance X P + (C - ∫ ω, X ω ∂P) ^ 2) - (C - ∫ ω, X ω ∂P)) / 2 ∧
      (0 < ∫ ω, X ω ∂P → ∫ ω, X ω ∂P ≤ C →
        (∫ ω, max (X ω - C) 0 ∂P) / (∫ ω, X ω ∂P) ≤
            (Real.sqrt (variance X P + (C - ∫ ω, X ω ∂P) ^ 2) - (C - ∫ ω, X ω ∂P)) /
              (2 * ∫ ω, X ω ∂P) ∧
          (Real.sqrt (variance X P + (C - ∫ ω, X ω ∂P) ^ 2) - (C - ∫ ω, X ω ∂P)) /
              (2 * ∫ ω, X ω ∂P) ≤
            (Real.sqrt (variance X P) / ∫ ω, X ω ∂P) / 2) := by sorry

end PricingRM.DetHeuristic
```

### T8. SchalAvg.AvgOpt.lemma_2_3_ii
3 篇 | 全局榜 第 8

```lean
theorem lemma_2_3_ii {X : Type*} [MetricSpace X] [MeasurableSpace X] [BorelSpace X]
    (μ : ProbabilityMeasure X) (μs : ℕ → ProbabilityMeasure X)
    (hμ : Tendsto μs atTop (𝓝 μ))
    (w : ℕ → X → ℝ≥0∞) (hw : ∀ n, Measurable (w n)) :
    ∫⁻ x, liminf (fun p : ℕ × X => w p.1 p.2) (atTop ×ˢ 𝓝 x) ∂(μ : Measure X) ≤
      liminf (fun n => ∫⁻ x, w n x ∂(μs n : Measure X)) atTop := by sorry

end SchalAvg.AvgOpt
```

### T9. ConvexCone.isClosed_finite_cone
11 篇 | 全局榜 第 9

```lean
theorem isClosed_finite_cone {F : Type*} [NormedAddCommGroup F] [NormedSpace ℝ F]
    [FiniteDimensional ℝ F] (u : κ → F) :
    IsClosed {w | ∃ c : κ → ℝ, 0 ≤ c ∧ w = ∑ k, c k • u k} := by sorry

end ConvexCone
```

### T10. GradErrors.Deterministic.descent_inequality
5 篇 | 全局榜 第 10

```lean
theorem descent_inequality {n : ℕ} (f : EuclideanSpace ℝ (Fin n) → ℝ) (hf : ContDiff ℝ 1 f)
    (L : ℝ≥0) (hL : LipschitzWith L (gradient f)) (x z : EuclideanSpace ℝ (Fin n)) :
    f (x + z) ≤ f x + ⟪z, gradient f x⟫_ℝ + (L : ℝ) / 2 * ‖z‖ ^ 2 := by sorry

end GradErrors.Deterministic
```

### T11. LP.strong_duality_matrix
8 篇 | 全局榜 第 11

```lean
theorem strong_duality_matrix {m n : Type*} [Fintype m] [Fintype n]
    (A : Matrix m n ℝ) (b : m → ℝ) (c : n → ℝ)
    (hP : ∃ x, A *ᵥ x ≤ b) (hD : ∃ y, 0 ≤ y ∧ Aᵀ *ᵥ y = c) :
    ∃ x y, A *ᵥ x ≤ b ∧ 0 ≤ y ∧ Aᵀ *ᵥ y = c ∧ c ⬝ᵥ x = b ⬝ᵥ y ∧
      (∀ x', A *ᵥ x' ≤ b → c ⬝ᵥ x' ≤ c ⬝ᵥ x) := by sorry

end LP
```

### T12. BeckTeboulleMD.EMDA.lemma_4_1
3 篇 | 全局榜 第 12

```lean
theorem lemma_4_1 {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]
    (S : Set E) (hS : IsOpen S) (ψ : E → ℝ) (hψ : ContDiffOn ℝ 1 ψ S)
    (a b c : E) (ha : a ∈ S) (hb : b ∈ S) (hc : c ∈ closure S) :
    bregman ψ c a + bregman ψ a b - bregman ψ c b
      = (fderiv ℝ ψ b - fderiv ℝ ψ a) (c - a) := by sorry

end BeckTeboulleMD.EMDA
```

### T13. LP.farkas
11 篇 | 全局榜 第 13

```lean
theorem farkas (a : ι → Module.Dual ℝ E) (b : ι → ℝ) (e : κ → Module.Dual ℝ E) (d : κ → ℝ) :
    (¬ ∃ x : E, (∀ i, a i x ≤ b i) ∧ ∀ j, e j x = d j) ↔
      ∃ (y : ι → ℝ) (z : κ → ℝ), 0 ≤ y ∧
        ∑ i, y i • a i + ∑ j, z j • e j = 0 ∧ y ⬝ᵥ b + z ⬝ᵥ d < 0 := by sorry

end LP
```

### T14. LinearOptimization.farkas_inequality_form_fintype
8 篇 | 全局榜 第 14

```lean
theorem LinearOptimization.farkas_inequality_form_fintype
    {ι : Type*} [Fintype ι] [DecidableEq ι] {n : ℕ}
    (A : Matrix ι (Fin n) ℝ) (b : ι → ℝ) (c : Fin n → ℝ) (d : ℝ)
    (hfeas : ∃ x : Fin n → ℝ, A.mulVec x ≤ b) :
    (∀ x : Fin n → ℝ, A.mulVec x ≤ b → c ⬝ᵥ x ≤ d) ↔
      ∃ p : ι → ℝ, 0 ≤ p ∧ Aᵀ.mulVec p = c ∧ p ⬝ᵥ b ≤ d
```

### T15. CalibratedCE.Forecast.flow_conservation_solvable
3 篇 | 全局榜 第 15

```lean
theorem flow_conservation_solvable (k : ℕ) (hk : 0 < k) (R : Fin k → Fin k → ℝ)
    (hR : ∀ i j, 0 ≤ R i j) :
    ∃ w : Fin k → ℝ, IsDist w ∧ ∀ i, w i * ∑ j, R i j = ∑ j, w j * R j i := by sorry

end CalibratedCE.Forecast
```

### T16. BertsekasDP.discounted_main_theorem
3 篇 | 全局榜 第 16

```lean
theorem discounted_main_theorem {n : ℕ} {C : Type} [Fintype C]
    (M : BertsekasSSPModel n C) (α : ℝ) (hα : 0 < α ∧ α < 1)
    (hp1 : ∀ i, ∀ u ∈ M.U i, ∑ j, M.p i u j = 1) :
    ∃ Jstar : Fin n → ℝ,
      (∀ J₀ : Fin n → ℝ,
        Filter.Tendsto (fun k => (BertsekasDiscountedBellmanOp M α)^[k] J₀)
          Filter.atTop (nhds Jstar)) ∧
      BertsekasDiscountedBellmanOp M α Jstar = Jstar ∧
      (∀ J : Fin n → ℝ, BertsekasDiscountedBellmanOp M α J = J → J = Jstar) ∧
      (∀ π, BertsekasSSPAdmissible M π → ∀ i, ∃ Jπ : ℝ,
        Filter.Tendsto (fun N => BertsekasDiscountedNCost M α π N i)
          Filter.atTop (nhds Jπ) ∧ Jstar i ≤ Jπ) ∧
      (∃ μ : Fin n → C, (∀ i, μ i ∈ M.U i) ∧ ∀ i,
        Filter.Tendsto (fun N => BertsekasDiscountedNCost M α (fun _ => μ) N i)
          Filter.atTop (nhds (Jstar i))) ∧
      (∀ μ : Fin n → C, (∀ i, μ i ∈ M.U i) →
        ∃ Jμ : Fin n → ℝ,
          BertsekasDiscountedPolicyOp M α μ Jμ = Jμ ∧
          (∀ J : Fin n → ℝ,
            BertsekasDiscountedPolicyOp M α μ J = J → J = Jμ) ∧
          (∀ J₀ : Fin n → ℝ,
            Filter.Tendsto (fun k => (BertsekasDiscountedPolicyOp M α μ)^[k] J₀)
              Filter.atTop (nhds Jμ)) ∧
          (Jμ = Jstar ↔
            ∀ i, M.g i (μ i) + α * ∑ j, M.p i (μ i) j * Jstar j =
              BertsekasDiscountedBellmanOp M α Jstar i)) ∧
      (∀ (μ : ℕ → Fin n → C) (J : ℕ → Fin n → ℝ),
        (∀ k i, μ k i ∈ M.U i) →
        (∀ k, BertsekasDiscountedPolicyOp M α (μ k) (J k) = J k) →
        (∀ k i, M.g i (μ (k + 1) i) +
            α * ∑ j, M.p i (μ (k + 1) i) j * J k j =
          BertsekasDiscountedBellmanOp M α (J k) i) →
        (∀ k i, J (k + 1) i ≤ J k i) ∧
          ∃ k, BertsekasDiscountedBellmanOp M α (J k) = J k) := by sorry

end BertsekasDP
```

### T17. ConvexOptimization.s_procedure
4 篇 | 全局榜 第 17

```lean
theorem ConvexOptimization.s_procedure {nn : ℕ}
    (F₁ F₂ : Matrix (Fin nn) (Fin nn) ℝ) (hF₁ : F₁.IsSymm) (hF₂ : F₂.IsSymm)
    (g₁ g₂ : Fin nn → ℝ) (h₁ h₂ : ℝ)
    (xh : Fin nn → ℝ) (hxh : quadForm F₁ g₁ h₁ xh < 0) :
    (∀ x, quadForm F₁ g₁ h₁ x ≤ 0 → quadForm F₂ g₂ h₂ x ≤ 0) ↔
      ∃ lam : ℝ, 0 ≤ lam ∧
        (lam • symQuadBlock F₁ g₁ h₁ - symQuadBlock F₂ g₂ h₂).PosSemidef
```

### T18. DualSSD.Duality.secondPerformance_eq_expectedShortfall
3 篇 | 全局榜 第 18

```lean
theorem secondPerformance_eq_expectedShortfall {Ω : Type*} [MeasurableSpace Ω]
    (P : Measure Ω) [IsProbabilityMeasure P] (X : Ω → ℝ) (hX : Integrable X P) (η : ℝ) :
    Shared.secondPerformance P X η = ∫ ξ in Set.Iic η, (η - ξ) ∂(P.map X) ∧
      Shared.secondPerformance P X η = ∫ ω, max (η - X ω) 0 ∂P := by sorry

end DualSSD.Duality
```

### T19. Supermodularity.Cooperative.convex_game_core_and_shapley
3 篇 | 全局榜 第 19

```lean
theorem convex_game_core_and_shapley {n : ℕ} (f : Finset (Fin n) → ℝ)
    (hf : IsConvexGame f) :
    (∀ σ : Equiv.Perm (Fin n), GreedyPayoff σ f ∈ Core Finset.univ f) ∧
    (Core Finset.univ f).Nonempty ∧
    ShapleyValue f ∈ Core Finset.univ f := by sorry

end Supermodularity.Cooperative
```

### T20. Kakutani1941.FixedPoint.kakutani_fixed_point
4 篇 | 全局榜 第 20

```lean
theorem kakutani_fixed_point {m : ℕ} {S : Set (EuclideanSpace ℝ (Fin m))}
    (hSbounded : Bornology.IsBounded S) (hSclosed : IsClosed S)
    (hSconvex : Convex ℝ S) (hSnonempty : S.Nonempty)
    (Φ : EuclideanSpace ℝ (Fin m) → Set (EuclideanSpace ℝ (Fin m)))
    (hΦ : ∀ x ∈ S, IsClosedConvexSubset S (Φ x))
    (hΦne : ∀ x ∈ S, (Φ x).Nonempty)
    (husc : IsUpperSemicontinuous S Φ) :
    ∃ x₀ ∈ S, x₀ ∈ Φ x₀ := by sorry

end Kakutani1941.FixedPoint
```

### T21. SupplyChainTheory.chain_optimal_fractile
3 篇 | 全局榜 第 21

```lean
theorem chain_optimal_fractile (P : ContractData) (D : MeasureTheory.Measure ℝ) [MeasureTheory.IsProbabilityMeasure D]
    [MeasureTheory.NullSingletonClass D] (hD : MeasureTheory.Integrable (fun x => x) D) :
    (∀ Q, IsMaxOn (chainProfit P D) Set.univ Q ↔ 1 - ProbabilityTheory.cdf D Q = (P.c - P.v) / (P.r - P.v + P.p))
      ∧ ∃ Q0, IsMaxOn (chainProfit P D) Set.univ Q0 := by sorry

end SupplyChainTheory
```

### T22. NesterovFB.Rates.eq9_prox_grad_inequality
3 篇 | 全局榜 第 22

```lean
theorem eq9_prox_grad_inequality {H : Type*} [NormedAddCommGroup H] [InnerProductSpace ℝ H] [CompleteSpace H]
    (Ψ : H → EReal) (Φ : H → ℝ) (L : NNReal) (s : ℝ) (P : H → H)
    (hΨ : ThreeOpSplitting.ConvexRates.IsProperClosedConvex Ψ)
    (hΦc : ConvexOn ℝ Set.univ Φ) (hΦd : ContDiff ℝ 1 Φ)
    (hL : LipschitzWith L (gradient Φ))
    (hs : 0 < s) (hsL' : s * L ≤ 1)
    (hP : ThreeOpSplitting.ConvexRates.IsProx s Ψ P) :
    ∀ x y : H, theta Ψ Φ (y - s • gradMap Φ P s y) ≤ theta Ψ Φ x
      + ((⟪gradMap Φ P s y, y - x⟫_ℝ - s / 2 * ‖gradMap Φ P s y‖ ^ 2 : ℝ) : EReal) := by sorry

end NesterovFB.Rates
```

### T23. Brouwer.exists_fixedPoint_closedBall
18 篇 | 全局榜 第 23

```lean
theorem Brouwer.exists_fixedPoint_closedBall {d : ℕ} (f : EuclideanSpace ℝ (Fin d) → EuclideanSpace ℝ (Fin d))
    (hf : ContinuousOn f (closedBall 0 1)) (hmaps : MapsTo f (closedBall 0 1) (closedBall 0 1)) :
    ∃ x ∈ closedBall (0 : EuclideanSpace ℝ (Fin d)) 1, f x = x
```

### T24. Convex.exists_continuous_retraction
18 篇 | 全局榜 第 24

```lean
theorem Convex.exists_continuous_retraction {F : Type*} [NormedAddCommGroup F] [InnerProductSpace ℝ F]
    {K : Set F} (hne : K.Nonempty) (hc : IsComplete K) (hconv : Convex ℝ K) :
    ∃ p : F → F, Continuous p ∧ (∀ x, p x ∈ K) ∧ (∀ x ∈ K, p x = x)
```

### T25. ProbabilityTheory.nonempty_setOf_le_cdf
4 篇 | 全局榜 第 25

```lean
theorem ProbabilityTheory.nonempty_setOf_le_cdf (P : Measure ℝ) [IsProbabilityMeasure P] {u : ℝ} (hu1 : u < 1) :
    ({x | u ≤ cdf P x} : Set ℝ).Nonempty
```

### T26. Brouwer.exists_fixedPoint_closedBall_contDiff
18 篇 | 全局榜 第 26

```lean
theorem Brouwer.exists_fixedPoint_closedBall_contDiff {d : ℕ} (f : EuclideanSpace ℝ (Fin d) → EuclideanSpace ℝ (Fin d))
    (hf : ContDiff ℝ 1 f) (hmaps : MapsTo f (closedBall 0 1) (closedBall 0 1)) :
    ∃ x ∈ closedBall (0 : EuclideanSpace ℝ (Fin d)) 1, f x = x
```

### T27. AGT.vcg_incentive_compatible
3 篇 | 全局榜 第 27

```lean
theorem vcg_incentive_compatible {A ι : Type*} [Fintype ι] [DecidableEq ι]
    (V : ι → Set (A → ℝ)) (f : (ι → A → ℝ) → A)
    (p : ι → (ι → A → ℝ) → ℝ) (hvcg : IsVCG V f p) :
    MechIncentiveCompatible V f p := by
  sorry

end AGT
```

### T28. LinearOptimization.polyhedron_closed
14 篇 | 全局榜 第 28

```lean
theorem LinearOptimization.polyhedron_closed {m n : ℕ} (A : Matrix (Fin m) (Fin n) ℝ)
    (b : Fin m → ℝ) :
    IsClosed (polyhedron A b)
```

### T29. LinearOptimization.polyhedron_linear_image
14 篇 | 全局榜 第 29

```lean
theorem LinearOptimization.polyhedron_linear_image {m n p : ℕ}
    (A : Matrix (Fin m) (Fin n) ℝ) (b : Fin m → ℝ)
    (M : Matrix (Fin p) (Fin n) ℝ) :
    ∃ (m' : ℕ) (A' : Matrix (Fin m') (Fin p) ℝ) (b' : Fin m' → ℝ),
      M.mulVec '' polyhedron A b = polyhedron A' b'
```

### T30. QueueingFundamentals.Foundations.poisson_count_cdf
3 篇 | 全局榜 第 30

```lean
theorem poisson_count_cdf {Ω : Type*} [MeasurableSpace Ω] (μ : Measure Ω)
    [IsProbabilityMeasure μ] (lam : ℝ) (hlam : 0 < lam) (T : ℕ → Ω → ℝ)
    (hT : IsExpInterarrivals μ lam T) (n : ℕ) (t : ℝ) (ht : 0 ≤ t) :
    (μ {ω | countingProcess T t ω ≤ n}).toReal =
        ∫ x in Set.Ioi t, lam * (lam * x) ^ n / (n.factorial : ℝ) * Real.exp (-(lam * x)) ∧
      (μ {ω | countingProcess T t ω ≤ n}).toReal =
        ∑ i ∈ Finset.range (n + 1), (lam * t) ^ i * Real.exp (-(lam * t)) / (i.factorial : ℝ) ∧
      (μ {ω | countingProcess T t ω = n}).toReal =
        (lam * t) ^ n / (n.factorial : ℝ) * Real.exp (-(lam * t)) := by sorry

end QueueingFundamentals.Foundations
```

### T31. AGT.zero_sum_minimax
3 篇 | 全局榜 第 31

```lean
theorem zero_sum_minimax {m n : ℕ} (A : Matrix (Fin (m + 1)) (Fin (n + 1)) ℝ) :
    ∃ p ∈ stdSimplex ℝ (Fin (m + 1)), ∃ q ∈ stdSimplex ℝ (Fin (n + 1)),
      (∀ p' ∈ stdSimplex ℝ (Fin (m + 1)),
        p' ⬝ᵥ A.mulVec q ≤ p ⬝ᵥ A.mulVec q) ∧
      (∀ q' ∈ stdSimplex ℝ (Fin (n + 1)),
        p ⬝ᵥ A.mulVec q ≤ p ⬝ᵥ A.mulVec q') ∧
      IsMixedNash (zeroSumPayoff A) (matrixGameProfile p q) := by
  sorry

end AGT
```

### T32. CookPvsNP.stack_transfer
8 篇 | 全局榜 第 33

```lean
theorem stack_transfer {K A : Type} [DecidableEq K] (src : K) (targets : K → Bool)
    (s : K → List A) :
    (transferProg src targets).Exec s (transferStore src targets s) (3 * (s src).length + 1) := by sorry
end CookPvsNP
```

### T33. ConvexOptimization.sdp_strong_duality
3 篇 | 全局榜 第 34

```lean
theorem ConvexOptimization.sdp_strong_duality {n nn : ℕ} (c : Fin n → ℝ)
    (F : Fin n → Matrix (Fin nn) (Fin nn) ℝ) (hF : ∀ i, (F i).IsSymm)
    (G : Matrix (Fin nn) (Fin nn) ℝ) (hG : G.IsSymm)
    (xs : Fin n → ℝ) (hxs : (-(G + ∑ i, xs i • F i)).PosDef)
    (hbdd : BddBelow ((fun x : Fin n → ℝ => c ⬝ᵥ x) ''
      {x | (-(G + ∑ i, x i • F i)).PosSemidef})) :
    ∃ Z : Matrix (Fin nn) (Fin nn) ℝ, Z.PosSemidef ∧
      (∀ i, ((F i) * Z).trace + c i = 0) ∧
      (G * Z).trace =
        sInf ((fun x : Fin n → ℝ => c ⬝ᵥ x) ''
          {x | (-(G + ∑ i, x i • F i)).PosSemidef})
```

### T34. VBSDP.Duality.theorem_3_1
3 篇 | 全局榜 第 35

```lean
theorem theorem_3_1 {m n : ℕ} (c : Fin m → ℝ)
    (F₀ : Matrix (Fin n) (Fin n) ℝ) (F : Fin m → Matrix (Fin n) (Fin n) ℝ)
    (hF₀ : F₀.IsHermitian) (hF : ∀ i, (F i).IsHermitian) :
    (((∃ x, (lmi F₀ F x).PosDef) ∨
      (∃ Z : Matrix (Fin n) (Fin n) ℝ, Z.PosDef ∧ ∀ i, (F i * Z).trace = c i)) →
      pStar c F₀ F = dStar c F₀ F) ∧
    (((∃ x, (lmi F₀ F x).PosDef) ∧
      (∃ Z : Matrix (Fin n) (Fin n) ℝ, Z.PosDef ∧ ∀ i, (F i * Z).trace = c i)) →
      (Xopt c F₀ F).Nonempty ∧ (Zopt c F₀ F).Nonempty) := by sorry

end VBSDP.Duality
```

### T35. CookPvsNP.polyTimeComputable_comp
12 篇 | 全局榜 第 36

```lean
theorem polyTimeComputable_comp {Sym₁ Sym₂ Sym₃ : Type}
    (f : List Sym₁ → List Sym₂) (g : List Sym₂ → List Sym₃)
    (hf : PolyTimeComputable f) (hg : PolyTimeComputable g) :
    PolyTimeComputable (g ∘ f) := by
  sorry

end CookPvsNP
```

### T36. EthierKurtz.berry_esseen_bounded_independent
3 篇 | 全局榜 第 37

```lean
theorem berry_esseen_bounded_independent :
    ∀ {Ω : Type} [inst : MeasurableSpace Ω] {P : MeasureTheory.Measure Ω} [MeasureTheory.IsProbabilityMeasure P]
      {ι : Type} [inst_2 : Fintype ι] [DecidableEq ι] (ξ : ι → Ω → ℝ),
      ProbabilityTheory.iIndepFun ξ P →
        (∀ (i : ι), Measurable (ξ i)) →
          ∀ {δ : ℝ},
            (0 : ℝ) < δ →
              (∀ (i : ι) (ω : Ω), |ξ i ω| ≤ δ) →
                (∀ (i : ι), ∫ (ω : Ω), ξ i ω ∂P = (0 : ℝ)) →
                  ∑ i : ι, ∫ (ω : Ω), ξ i ω ^ (2 : ℕ) ∂P = (1 : ℝ) →
                    δ ≤ (1 : ℝ) →
                      ∀ (z : ℝ),
                        |ENNReal.toReal (P {ω : Ω | ∑ i : ι, ξ i ω < z}) -
                              (ProbabilityTheory.cdf (ProbabilityTheory.gaussianReal (0 : ℝ) (1 : NNReal))) z| ≤
                          (7 : ℝ) * δ := by sorry

end EthierKurtz
```

### T37. ConvexOptimization.conic_slater_strong_duality
3 篇 | 全局榜 第 39

```lean
theorem ConvexOptimization.conic_slater_strong_duality {n d p : ℕ}
    (f₀ : EuclideanSpace ℝ (Fin n) → ℝ) (hf₀ : ConvexOn ℝ Set.univ f₀)
    (K : Set (EuclideanSpace ℝ (Fin d))) (hKconv : Convex ℝ K)
    (hKclosed : IsClosed K) (hKcone : ∀ t : ℝ, 0 < t → ∀ y ∈ K, t • y ∈ K)
    (f : EuclideanSpace ℝ (Fin n) → EuclideanSpace ℝ (Fin d))
    (hf : ∀ x y : EuclideanSpace ℝ (Fin n), ∀ θ : ℝ, 0 ≤ θ → θ ≤ 1 →
      θ • f x + (1 - θ) • f y - f (θ • x + (1 - θ) • y) ∈ K)
    (a : Fin p → EuclideanSpace ℝ (Fin n)) (ha : LinearIndependent ℝ a)
    (b : Fin p → ℝ)
    (xs : EuclideanSpace ℝ (Fin n)) (hxs_slater : -f xs ∈ interior K)
    (hxs_eq : ∀ j, ⟪a j, xs⟫ = b j)
    (hbdd : BddBelow (f₀ '' {x | -f x ∈ K ∧ ∀ j, ⟪a j, x⟫ = b j})) :
    ∃ (z : EuclideanSpace ℝ (Fin d)) (nu : Fin p → ℝ), z ∈ dualCone K ∧
      (⨅ x : EuclideanSpace ℝ (Fin n),
        ((f₀ x + ⟪z, f x⟫ + ∑ j, nu j * (⟪a j, x⟫ - b j) : ℝ) : EReal)) =
      ((sInf (f₀ '' {x | -f x ∈ K ∧ ∀ j, ⟪a j, x⟫ = b j}) : ℝ) : EReal)
```

### T38. SennottDP.AvgFinite.prop_6_2_3_blackwell_optimal
3 篇 | 全局榜 第 40

```lean
theorem prop_6_2_3_blackwell_optimal {S : Type*} {Act : Type*} [Fintype S] (M : MDC S Act) :
    ∃ α₀ ∈ Set.Ioo (0 : ℝ) 1, ∃ f : StationaryPolicy M,
      (∀ α ∈ Set.Ioo α₀ 1, IsDiscountOptimal f.toPolicy α) ∧
      IsAverageOptimal f.toPolicy ∧
      ∀ i : S,
        Tendsto (fun α : ℝ => ENNReal.ofReal (1 - α) * discValue M α i) (𝓝[<] 1)
            (𝓝 (avgValue M i)) ∧
        Tendsto (fun n : ℕ => horizonCost f.toPolicy n i / (n : ℝ≥0∞)) atTop
            (𝓝 (avgValue M i)) := by sorry

end SennottDP.AvgFinite
```

### T39. ConvexOptAlg.SmoothGD.lemma_3_4
3 篇 | 全局榜 第 41

```lean
theorem lemma_3_4 {n : ℕ} (f : EuclideanSpace ℝ (Fin n) → ℝ)
    (g : EuclideanSpace ℝ (Fin n) → EuclideanSpace ℝ (Fin n)) (β : ℝ)
    (hf : IsBetaSmooth f g β) (x y : EuclideanSpace ℝ (Fin n)) :
    |f x - f y - ⟪g y, x - y⟫_ℝ| ≤ β / 2 * ‖x - y‖ ^ 2 := by sorry

end ConvexOptAlg.SmoothGD
```

### T40. BanditAlgorithm.gittins_index_policy_dominates
3 篇 | 全局榜 第 42

```lean
theorem BanditAlgorithm.gittins_index_policy_dominates
    {k : ℕ} {S : Type*} [MeasurableSpace S]
    [StandardBorelSpace S] (P : Kernel S S) [IsMarkovKernel P]
    {r : S → ℝ} (hr : Measurable r) {α : ℝ} (hα0 : 0 < α) (hα1 : α < 1)
    (hint : DiscountedRewardIntegrable P r α)
    (πstar : MarkovBanditPolicy k S) (hπ : IsGittinsIndexPolicy P r α πstar)
    (x : Fin k → S) :
    ∀ π : MarkovBanditPolicy k S,
      markovBanditDiscountedValue P r α π x ≤
        markovBanditDiscountedValue P r α πstar x
```

### T41. CookPvsNP.stack_program_polytime
10 篇 | 全局榜 第 43

```lean
theorem stack_program_polytime {K A : Type} [Fintype K] [Fintype A] [DecidableEq K] [DecidableEq A]
    (p : StackProg K A) (ki ko : K) (f : List A → List A) (k : ℕ)
    (h : ∀ w : List A, ∃ s n, n ≤ w.length ^ k + k ∧
      p.Exec (fun j => if j = ki then w else []) s n ∧ s ko = f w) :
    PolyTimeComputable f := by sorry
end CookPvsNP
```

### T42. CookPvsNP.mem_P_of_polyReducible
6 篇 | 全局榜 第 44

```lean
theorem mem_P_of_polyReducible {Sym₁ Sym₂ : Type} [Fintype Sym₁] [Fintype Sym₂]
    (L₁ : Lang Sym₁) (L₂ : Lang Sym₂) (h : PolyReducible L₁ L₂) (h₂ : L₂ ∈ P Sym₂) :
    L₁ ∈ P Sym₁ := by sorry

end CookPvsNP
```

### T43. CookPvsNP.stack_basic_macros
8 篇 | 全局榜 第 45

```lean
theorem stack_basic_macros {K A : Type} [DecidableEq K] (k : K) (s : K → List A) :
    (∀ a : A, (pushProg k a).Exec s (Function.update s k (a :: s k)) 1) ∧
    (popProg k).Exec s (Function.update s k (s k).tail) 1 ∧
    (clearProg k).Exec s (Function.update s k []) (3 * (s k).length + 1) := by sorry
end CookPvsNP
```

### T44. CookPvsNP.stack_copy
8 篇 | 全局榜 第 46

```lean
theorem stack_copy {K A : Type} [DecidableEq K] (src dst scratch : K)
    (hsd : src ≠ dst) (hst : src ≠ scratch) (hdt : dst ≠ scratch)
    (s : K → List A) (he : s scratch = []) :
    (copyProg src dst scratch).Exec s
      (Function.update s dst (s src ++ s dst)) (6 * (s src).length + 3) := by sorry
end CookPvsNP
```

### T45. ExpConeIPM.Corrector.homogeneity_identities
3 篇 | 全局榜 第 48

```lean
theorem homogeneity_identities {N : ℕ} (K : Set (EuclideanSpace ℝ (Fin N)))
    (F : EuclideanSpace ℝ (Fin N) → ℝ) (ϑ : ℝ)
    (hK : SelfScaledIPM.ShortStep.IsProperCone K)
    (hF : SelfScaledIPM.ShortStep.IsLogHomBarrier K F ϑ)
    (x : EuclideanSpace ℝ (Fin N)) (hx : x ∈ interior K) (τ : ℝ) (hτ : 0 < τ) :
    gradient F (τ • x) = (1 / τ) • gradient F x ∧
      SelfScaledIPM.ShortStep.hess F (τ • x) = (1 / τ ^ 2) • SelfScaledIPM.ShortStep.hess F x ∧
      SelfScaledIPM.ShortStep.hess F x x = -gradient F x ∧
      fderiv ℝ (SelfScaledIPM.ShortStep.hess F) x x = (-2 : ℝ) • SelfScaledIPM.ShortStep.hess F x ∧
      ⟪gradient F x, x⟫_ℝ = -ϑ := by sorry

end ExpConeIPM.Corrector
```

### T46. ProbabilityTheory.bddBelow_setOf_le_cdf
3 篇 | 全局榜 第 50

```lean
theorem ProbabilityTheory.bddBelow_setOf_le_cdf (P : Measure ℝ) [IsProbabilityMeasure P] {u : ℝ} (hu0 : 0 < u) :
    BddBelow {x | u ≤ cdf P x}
```

### T47. Gradient.hasDerivAt_line
8 篇 | 全局榜 第 51

```lean
theorem Gradient.hasDerivAt_line {E : Type*} [NormedAddCommGroup E] [InnerProductSpace ℝ E]
    [CompleteSpace E] {F : E → ℝ} {G : E → E} (hF : ∀ x, HasGradientAt F (G x) x)
    (x w : E) (t : ℝ) :
    HasDerivAt (fun s : ℝ => F (x + s • w)) ⟪G (x + t • w), w⟫ t
```

### T48. ProcessingNetworks.LyapunovCriteria.max_derivative_at_active_index
3 篇 | 全局榜 第 52

```lean
theorem max_derivative_at_active_index
    {d : ℕ} (f : Fin d → ℝ → ℝ) (t : ℝ) (ht : 0 < t) (i : Fin d)
    (hi : f i t = ⨆ j, f j t)
    (hfi : DifferentiableAt ℝ (f i) t) (hmax : DifferentiableAt ℝ (fun s => ⨆ j, f j s) t) :
    deriv (fun s => ⨆ j, f j s) t = deriv (f i) t := by sorry

end ProcessingNetworks.LyapunovCriteria
```

### T49. Gradient.convex_first_order
7 篇 | 全局榜 第 53

```lean
theorem Gradient.convex_first_order {E : Type*} [NormedAddCommGroup E] [InnerProductSpace ℝ E]
    [CompleteSpace E] {F : E → ℝ} {G : E → E} (hF : ∀ x, HasGradientAt F (G x) x)
    (hc : ConvexOn ℝ Set.univ F) (x y : E) : F x + ⟪G x, y - x⟫ ≤ F y
```

### T50. ConvexOptimization.single_constraint_quadratic_strong_duality
4 篇 | 全局榜 第 54

```lean
theorem ConvexOptimization.single_constraint_quadratic_strong_duality {nn : ℕ}
    (A₀ A₁ : Matrix (Fin nn) (Fin nn) ℝ) (hA₀ : A₀.IsSymm) (hA₁ : A₁.IsSymm)
    (b₀ b₁ : Fin nn → ℝ) (c₀ c₁ : ℝ)
    (xh : Fin nn → ℝ) (hxh : quadForm A₁ b₁ c₁ xh < 0) (γ : ℝ) :
    (∀ x, quadForm A₁ b₁ c₁ x ≤ 0 → γ ≤ quadForm A₀ b₀ c₀ x) ↔
      ∃ lam : ℝ, 0 ≤ lam ∧
        (symQuadBlock A₀ b₀ (c₀ - γ) + lam • symQuadBlock A₁ b₁ c₁).PosSemidef
```

### T51. Lagrange.exists_multiplier
4 篇 | 全局榜 第 55

```lean
theorem exists_multiplier {X F : Type*}
    [AddCommGroup F] [Module ℝ F] [TopologicalSpace F] [IsTopologicalAddGroup F]
    [ContinuousSMul ℝ F] [T2Space F] [FiniteDimensional ℝ F]
    (S : Set X) (f : X → ℝ) (G : X → F) (K : PointedCone ℝ F)
    -- Fan convexlike: mixtures stay in `S`, improve `f`, and stay at least as feasible
    (hcvx : ∀ x₁ ∈ S, ∀ x₂ ∈ S, ∀ t : ℝ, 0 ≤ t → t ≤ 1 → ∃ x ∈ S,
        G x - (t • G x₁ + (1 - t) • G x₂) ∈ K ∧ t * f x₁ + (1 - t) * f x₂ ≤ f x)
    -- generalized Slater: perturbation domain contains a neighbourhood of 0
    -- (this covers equalities, K = ⊥, via "moment vector in the interior")
    (hslater : (0 : F) ∈ interior {u | ∃ x ∈ S, G x - u ∈ K})
    (p : ℝ) (hp : ∀ x ∈ S, G x ∈ K → f x ≤ p) :
    ∃ y : Module.Dual ℝ F, (∀ k ∈ K, 0 ≤ y k) ∧ ∀ x ∈ S, f x + y (G x) ≤ p := by sorry

end Lagrange
```

### T52. SteinitzExchange.Extension.exc_iff_argmax_isIntegralBaseSet
3 篇 | 全局榜 第 57

```lean
theorem exc_iff_argmax_isIntegralBaseSet {V : Type*} [Fintype V] [DecidableEq V] [Nonempty V]
    (B : Finset (V → ℤ)) (hB : IsIntegralBaseSet B) (ω : (V → ℤ) → ℝ) :
    SatisfiesEXC B ω ↔ ∀ p : V → ℝ, IsIntegralBaseSet (argmaxB B (perturb ω p)) := by sorry

end SteinitzExchange.Extension
```

### T53. RadGauss.RiskBound.mcdiarmid_inequality
3 篇 | 全局榜 第 58

```lean
theorem mcdiarmid_inequality {A : Type*} [MeasurableSpace A] (n : ℕ)
    (μ : Fin n → Measure A) [∀ i, IsProbabilityMeasure (μ i)]
    (f : (Fin n → A) → ℝ) (hf : Measurable f) (c : Fin n → ℝ)
    (hc : ∀ (i : Fin n) (x : Fin n → A) (a : A), |f x - f (Function.update x i a)| ≤ c i)
    (t : ℝ) (ht : 0 < t) :
    Measure.pi μ {x | t ≤ f x - ∫ y, f y ∂(Measure.pi μ)} ≤
      ENNReal.ofReal (Real.exp (-2 * t ^ 2 / ∑ i, c i ^ 2)) := by sorry

end RadGauss.RiskBound
```

### T54. SteinitzExchange.Duality.baseSet_iff_submodular_system
3 篇 | 全局榜 第 59

```lean
theorem baseSet_iff_submodular_system {V : Type*} [Fintype V] [DecidableEq V] [Nonempty V]
    (B : Finset (V → ℤ)) (hne : B.Nonempty) :
    (IsIntegralBaseSet B ↔
      ∃ f : Finset V → ℤ, IsSubmodular f ∧ f ∅ = 0 ∧
        ∀ x : V → ℤ, x ∈ B ↔
          (∀ X : Finset V, sumOn x X ≤ f X) ∧ sumOn x Finset.univ = f Finset.univ) ∧
    (IsIntegralBaseSet B ↔
      ∃ g : Finset V → ℤ, IsSupermodular g ∧ g ∅ = 0 ∧
        ∀ x : V → ℤ, x ∈ B ↔
          (∀ X : Finset V, g X ≤ sumOn x X) ∧ sumOn x Finset.univ = g Finset.univ) ∧
    (∀ f : Finset V → ℤ, IsSubmodular f → f ∅ = 0 →
      (∀ x : V → ℤ, x ∈ B ↔
          (∀ X : Finset V, sumOn x X ≤ f X) ∧ sumOn x Finset.univ = f Finset.univ) →
      ∀ X : Finset V, f X = B.sup' hne (fun x => sumOn x X)) ∧
    (∀ g : Finset V → ℤ, IsSupermodular g → g ∅ = 0 →
      (∀ x : V → ℤ, x ∈ B ↔
          (∀ X : Finset V, g X ≤ sumOn x X) ∧ sumOn x Finset.univ = g Finset.univ) →
      ∀ X : Finset V, g X = B.inf' hne (fun x => sumOn x X)) := by sorry

end SteinitzExchange.Duality
```

### T55. Brouwer.exists_contDiff_approx
18 篇 | 全局榜 第 60

```lean
theorem Brouwer.exists_contDiff_approx {d : ℕ}
    (f : EuclideanSpace ℝ (Fin d) → EuclideanSpace ℝ (Fin d))
    (hf : ContinuousOn f (closedBall 0 1)) (δ : ℝ) (hδ : 0 < δ) :
    ∃ G : EuclideanSpace ℝ (Fin d) → EuclideanSpace ℝ (Fin d), ContDiff ℝ 1 G ∧
      ∀ x ∈ closedBall (0 : EuclideanSpace ℝ (Fin d)) 1, ‖G x - f x‖ < δ
```

### T56. SennottDP.Tauberian.abelian_inequalities
3 篇 | 全局榜 第 63

```lean
theorem abelian_inequalities (u : ℕ → ℝ≥0∞) (hu0 : u 0 ≠ ⊤) :
    liminf (cesaroMean u) atTop ≤ liminf (abelMean u) (𝓝[<] (1 : ℝ≥0)) ∧
      liminf (abelMean u) (𝓝[<] (1 : ℝ≥0)) ≤ limsup (abelMean u) (𝓝[<] (1 : ℝ≥0)) ∧
      limsup (abelMean u) (𝓝[<] (1 : ℝ≥0)) ≤ limsup (cesaroMean u) atTop := by sorry

end SennottDP.Tauberian
```

### T57. Brouwer.no_retraction_closedBall_sphere
18 篇 | 全局榜 第 64

```lean
theorem Brouwer.no_retraction_closedBall_sphere {d : ℕ} (hd : 0 < d)
    (r : EuclideanSpace ℝ (Fin d) → EuclideanSpace ℝ (Fin d))
    (U : Set (EuclideanSpace ℝ (Fin d))) (hU : IsOpen U) (hBU : closedBall 0 1 ⊆ U)
    (hr : ContDiffOn ℝ 1 r U)
    (hmaps : MapsTo r (closedBall 0 1) (sphere 0 1))
    (hid : ∀ x ∈ sphere (0 : EuclideanSpace ℝ (Fin d)) 1, r x = x) : False
```

### T58. Brouwer.norm_add_smul_sq
18 篇 | 全局榜 第 65

```lean
theorem Brouwer.norm_add_smul_sq {d : ℕ} (x v : EuclideanSpace ℝ (Fin d)) (lam : ℝ) :
    ‖x + lam • v‖ ^ 2 = ‖x‖ ^ 2 + 2 * lam * inner ℝ x v + lam ^ 2 * ‖v‖ ^ 2
```

### T59. FullFormalization.convexOn_le_gradient
7 篇 | 全局榜 第 67

```lean
theorem FullFormalization.convexOn_le_gradient {f : E → ℝ} (hconv : ConvexOn ℝ Set.univ f)
    (hd : Differentiable ℝ f) (x y : E) :
    f x + ⟪∇ f x, y - x⟫ ≤ f y
```

### T60. SteinitzExchange.Extension.exc_add_linear
3 篇 | 全局榜 第 68

```lean
theorem exc_add_linear {V : Type*} [Fintype V] [DecidableEq V] [Nonempty V]
    (B : Finset (V → ℤ)) (hB : IsIntegralBaseSet B) (ω : (V → ℤ) → ℝ)
    (hω : SatisfiesEXC B ω) (p : V → ℝ) :
    SatisfiesEXC B (perturb ω p) := by sorry

end SteinitzExchange.Extension
```

### T61. MatousekLP.Duality.farkas_geometric
7 篇 | 全局榜 第 69

```lean
theorem farkas_geometric {m n : ℕ} (a : Fin n → EuclideanSpace ℝ (Fin m))
    (b : EuclideanSpace ℝ (Fin m)) :
    Xor (b ∈ coneGen a)
      (∃ y : EuclideanSpace ℝ (Fin m), (∀ i, 0 ≤ inner ℝ y (a i)) ∧ inner ℝ y b < 0) := by sorry

end MatousekLP.Duality
```

### T62. ConvexOptimization.prekopa_leindler
4 篇 | 全局榜 第 71

```lean
theorem ConvexOptimization.prekopa_leindler {n : ℕ} (l : ℝ) (hl0 : 0 < l) (hl1 : l < 1)
    (f g h : EuclideanSpace ℝ (Fin n) → ℝ≥0∞)
    (hf : Measurable f) (hg : Measurable g) (hh : Measurable h)
    (hple : ∀ x y : EuclideanSpace ℝ (Fin n),
      f x ^ (1 - l) * g y ^ l ≤ h ((1 - l) • x + l • y)) :
    (∫⁻ x, f x) ^ (1 - l) * (∫⁻ x, g x) ^ l ≤ ∫⁻ x, h x
```

### T63. SteinitzExchange.Extension.argmax_isIntegralBaseSet
3 篇 | 全局榜 第 72

```lean
theorem argmax_isIntegralBaseSet {V : Type*} [Fintype V] [DecidableEq V] [Nonempty V]
    (B : Finset (V → ℤ)) (hB : IsIntegralBaseSet B) (ω : (V → ℤ) → ℝ)
    (hω : SatisfiesEXC B ω) :
    IsIntegralBaseSet (argmaxB B ω) := by sorry

end SteinitzExchange.Extension
```

### T64. SteinitzExchange.Extension.exc_iff_exc_loc
3 篇 | 全局榜 第 73

```lean
theorem exc_iff_exc_loc {V : Type*} [Fintype V] [DecidableEq V] [Nonempty V]
    (B : Finset (V → ℤ)) (hB : IsIntegralBaseSet B) (ω : (V → ℤ) → ℝ) :
    SatisfiesEXC B ω ↔ SatisfiesEXCLoc B ω := by sorry

end SteinitzExchange.Extension
```

### T65. MatousekLP.ZeroSum.minimax_theorem
3 篇 | 全局榜 第 74

```lean
theorem minimax_theorem {m n : ℕ} (hm : 1 ≤ m) (hn : 1 ≤ n)
    (M : Matrix (Fin m) (Fin n) ℝ) :
    (∃ xt : Fin m → ℝ, IsWorstCaseOptimalAlice M xt) ∧
    (∃ yt : Fin n → ℝ, IsWorstCaseOptimalBob M yt) ∧
    (∀ (xt : Fin m → ℝ) (yt : Fin n → ℝ), IsWorstCaseOptimalAlice M xt →
      IsWorstCaseOptimalBob M yt → IsMixedNash M xt yt) ∧
    ∃ v : ℝ, ∀ (xt : Fin m → ℝ) (yt : Fin n → ℝ), IsWorstCaseOptimalAlice M xt →
      IsWorstCaseOptimalBob M yt →
        beta M xt = v ∧ payoff M xt yt = v ∧ alpha M yt = v := by sorry

end MatousekLP.ZeroSum
```

### T66. Gradient.descent_lemma
7 篇 | 全局榜 第 75

```lean
theorem Gradient.descent_lemma {E : Type*} [NormedAddCommGroup E] [InnerProductSpace ℝ E]
    [CompleteSpace E] {F : E → ℝ} {G : E → E} {L : ℝ} (hF : ∀ x, HasGradientAt F (G x) x)
    (hG : ∀ x y, ‖G x - G y‖ ≤ L * ‖x - y‖) (x y : E) :
    F y ≤ F x + ⟪G x, y - x⟫ + L / 2 * ‖y - x‖ ^ 2
```

### T67. EReal.coe_finset_sum
3 篇 | 全局榜 第 77

```lean
theorem EReal.coe_finset_sum {ι : Type*} (s : Finset ι) (f : ι → ℝ) :
    ((∑ i ∈ s, f i : ℝ) : EReal) = ∑ i ∈ s, (f i : EReal)
```

### T68. KellyStochasticNetworks.wardrop_equilibrium_exists
3 篇 | 全局榜 第 79

```lean
theorem wardrop_equilibrium_exists {J R Sd : ℕ} (A : Fin J → Fin R → ℝ) (s : Fin R → Fin Sd)
    (D : Fin J → ℝ → ℝ) (f : Fin Sd → ℝ)
    (hA : ∀ j r, A j r = 0 ∨ A j r = 1)
    (hD : ∀ j, Continuous (D j)) (hmono : ∀ j, Monotone (D j))
    (hf : ∀ σ, 0 ≤ f σ) (hserved : ∀ σ, ∃ r, s r = σ) :
    ∃ x : Fin R → ℝ, IsWardropEquilibrium A s D f x := by sorry

end KellyStochasticNetworks
```

### T69. ContinuousLinearMap.det_one_add_pos
18 篇 | 领域 fixed-point 第 13

```lean
theorem ContinuousLinearMap.det_one_add_pos {d : ℕ}
    (T : EuclideanSpace ℝ (Fin d) →L[ℝ] EuclideanSpace ℝ (Fin d)) (hT : ‖T‖ < 1) :
    0 < (1 + T).det
```

### T70. ConvexOptimization.prekopa_marginal_log_concave
3 篇 | 全局榜 第 80

```lean
theorem ConvexOptimization.prekopa_marginal_log_concave {n m : ℕ}
    (f : EuclideanSpace ℝ (Fin n) × EuclideanSpace ℝ (Fin m) → ℝ)
    (hf_meas : Measurable f)
    (hf_lc : LogConcaveOn Set.univ f)
    (hf_int : ∀ x : EuclideanSpace ℝ (Fin n),
      Integrable (fun y : EuclideanSpace ℝ (Fin m) => f (x, y))) :
    LogConcaveOn Set.univ
      (fun x : EuclideanSpace ℝ (Fin n) =>
        ∫ y : EuclideanSpace ℝ (Fin m), f (x, y))
```

### T71. Hoeffding.card_filter_sign_sum_le
3 篇 | 全局榜 第 81

```lean
theorem Hoeffding.card_filter_sign_sum_le {l : ℕ} (hl : 1 ≤ l) (c : Fin l → ℝ) (hc : ∀ i, |c i| ≤ 1) {t : ℝ}
    (ht : 0 ≤ t) :
    ((Finset.univ.filter fun s : Fin l → Bool =>
        t ≤ ∑ i, (if s i then (1 : ℝ) else -1) * c i).card : ℝ)
      ≤ (2 : ℝ) ^ l * Real.exp (-(t ^ 2 / (2 * l)))
```

### T72. Measurable.fin_append
3 篇 | 全局榜 第 82

```lean
theorem Measurable.fin_append {X : Type*} [MeasurableSpace X] (l : ℕ) :
    Measurable (fun p : (Fin l → X) × (Fin l → X) => (Fin.append p.1 p.2 : Fin (l + l) → X))
```

### T73. HasSum.fin_prod
3 篇 | 全局榜 第 87

```lean
theorem HasSum.fin_prod (R : ℕ) : ∀ (f : Fin R → ℕ → ℝ) (a : Fin R → ℝ),
    (∀ i n, 0 ≤ f i n) → (∀ i, HasSum (f i) (a i)) →
    HasSum (fun n : Fin R → ℕ => ∏ i, f i (n i)) (∏ i, a i)
```

### T74. BanditAlgorithm.summable_discounted_markovBanditRoundReward
3 篇 | 全局榜 第 89

```lean
theorem BanditAlgorithm.summable_discounted_markovBanditRoundReward
    {k : ℕ} {S : Type*} [MeasurableSpace S]
    (P : Kernel S S) [IsMarkovKernel P]
    {r : S → ℝ} (hr : Measurable r)
    {α : ℝ} (hα0 : 0 < α) (hα1 : α < 1)
    (hint : DiscountedRewardIntegrable P r α)
    (π : MarkovBanditPolicy k S) (x : Fin k → S) :
    Summable (fun n ↦ α ^ n * markovBanditRoundReward P r π x n)
```

### T75. BanditAlgorithm.tendsto_gittins_terminal_retirement_potential_zero
3 篇 | 全局榜 第 90

```lean
theorem BanditAlgorithm.tendsto_gittins_terminal_retirement_potential_zero
    {k : ℕ} {S : Type*} [MeasurableSpace S]
    [StandardBorelSpace S]
    (P : Kernel S S) [IsMarkovKernel P]
    {r : S → ℝ} (hr : Measurable r)
    {α : ℝ} (hα0 : 0 < α) (hα1 : α < 1)
    (hint : DiscountedRewardIntegrable P r α)
    (π : MarkovBanditPolicy k S) (x : Fin k → S) :
    Filter.Tendsto (fun N ↦ α ^ N *
      markovBanditExpectedRetirementPotential P r α π x N)
      Filter.atTop (nhds 0)
```

### T76. SteinitzExchange.Duality.frank_separation_integer
3 篇 | 全局榜 第 93

```lean
theorem frank_separation_integer {V : Type*} [Fintype V] [DecidableEq V] [Nonempty V]
    (f g : Finset V → ℝ) (hf : IsSubmodular f) (hg : IsSupermodular g)
    (hf0 : f ∅ = 0) (hg0 : g ∅ = 0) (hgf : ∀ X : Finset V, g X ≤ f X)
    (hfi : ∀ X : Finset V, ∃ k : ℤ, f X = k) (hgi : ∀ X : Finset V, ∃ k : ℤ, g X = k) :
    ∃ xs : V → ℤ, ∀ X : Finset V,
      g X ≤ ((sumOn xs X : ℤ) : ℝ) ∧ ((sumOn xs X : ℤ) : ℝ) ≤ f X := by sorry

end SteinitzExchange.Duality
```

### T77. matrix_trace_duality_inequality
3 篇 | 全局榜 第 102

```lean
theorem matrix_trace_duality_inequality {n₁ n₂ : ℕ} (A B : Matrix (Fin n₁) (Fin n₂) ℝ) : matrixInner A B ≤ spectralNorm A * nuclearNorm B
```

### T78. BanditAlgorithm.gittins_stopping_ratio_le_index
3 篇 | 全局榜 第 104

```lean
theorem BanditAlgorithm.gittins_stopping_ratio_le_index
    {S : Type*} [MeasurableSpace S] (P : Kernel S S) [IsMarkovKernel P]
    {r : S → ℝ} (hr : Measurable r) {α : ℝ}
    (hα0 : 0 < α) (hα1 : α < 1)
    (hint : DiscountedRewardIntegrable P r α) (x : S)
    (τ : (ℕ → S) → ℕ∞) (hτ : IsTrajStoppingTime τ)
    (hτ1 : ∀ ω, 1 ≤ τ ω) :
    (∫ ω, discountedStoppedSum α r τ ω ∂markovChainMeasure P x) /
        (∫ ω, discountedStoppedSum α (fun _ ↦ 1) τ ω
          ∂markovChainMeasure P x) ≤
      gittinsIndex P r α x
```

### T79. BanditAlgorithm.gittins_finite_prevailing_charge_accounting
3 篇 | 全局榜 第 105

```lean
theorem BanditAlgorithm.gittins_finite_prevailing_charge_accounting
    {k : ℕ} {S : Type*} [MeasurableSpace S]
    [StandardBorelSpace S]
    (P : Kernel S S) [IsMarkovKernel P]
    {r : S → ℝ} (hr : Measurable r)
    {α : ℝ} (hα0 : 0 < α) (hα1 : α < 1)
    (hint : DiscountedRewardIntegrable P r α)
    (π πstar : MarkovBanditPolicy k S)
    (hπstar : IsGittinsIndexPolicy P r α πstar)
    (x : Fin k → S) (N : ℕ) :
    (∑ n ∈ Finset.range N,
        α ^ n * markovBanditRoundReward P r π x n) ≤
        markovBanditFinitePrevailingChargeValue P r α π x N ∧
      markovBanditFinitePrevailingChargeValue P r α πstar x N =
        (∑ n ∈ Finset.range N,
          α ^ n * markovBanditRoundReward P r πstar x n) +
        α ^ N * markovBanditExpectedRetirementPotential
          P r α πstar x N
```

### T80. OAI.PettyProjection.FixedPoint.no_C1_retraction_closedBall
18 篇 | 全局榜 第 112

```lean
theorem no_C1_retraction_closedBall {E : Type uE} [NormedAddCommGroup E] [InnerProductSpace ℝ E]
    [FiniteDimensional ℝ E] {r : E → E} {r' : E → E →L[ℝ] E}
    (hd : ∀ x ∈ closedBall (0:E) 1, HasFDerivWithinAt r (r' x) (closedBall (0:E) 1) x)
    (hc : ContinuousOn r' (closedBall (0:E) 1))
    (hnorm : ∀ x ∈ closedBall (0:E) 1, ‖r x‖ = 1)
    (hb : ∀ x : E, ‖x‖ = 1 → r x = x) : False := by
  sorry

end PettyProjection.FixedPoint
end

end OAI
end
```

