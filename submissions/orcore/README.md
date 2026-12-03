# ORCore: 100 reusable definitions and theorems

A first version of **OR Core**: the 100 definitions and theorems of the OR
Formalization Drive that are most worth building on. 56 are items the snapshot
already has and several works already share; 44 are new, written for concepts
that many works need and each work defines for itself.
[`orcore.json`](orcore.json) is the same list in machine-readable form.

## Method

"Important" is measured from the theorems people care about: the goal and the
milestone theorems of every mission (`seeds.json`, `milestones.json`).

1. **Demand of a file.** For every definition file and theorem of `0df444a`,
   count the works that have a goal or milestone theorem whose import cone
   contains it (1,981 works). A personalised PageRank from the same seeds
   (restart mass split evenly over works, walk along imports) gives a similar
   head of the ranking and is not used further.
2. **Items the snapshot already shares.** 8,999 of the 11,265 definition files
   are used by one work only. The list takes the definition files used by at
   least 8 works, without the files that are machinery of one result or a
   second version of a concept already taken (they are named in the Notes),
   plus three files that are the most reused definition of a large concept
   family (newsvendor, metric projection, total variation). Theorems are
   taken the same way: used by at least 7 works, without auxiliary lemmas.
3. **Concepts that are needed but not shared.** A file's demand misses
   duplicated concepts, because the demand is split over the copies. So the
   declarations (`def`, `structure`, `class`, `abbrev`, `inductive`) of all
   definition files in the cones were grouped into concept families by their
   names, with the tags of `tags.json` as a cross-check of the topic, and each
   family was scored by the number of works that use some member. A family
   with many works and no member used by more than a few is a concept
   everybody needs and nobody shares.
4. **One Core definition per family.** For each such family the most reused
   members were read, and a Core definition was written in the form most of
   them use (`Fin n → ℝ` and `Matrix` for finite data, weight functions for
   finite distributions, `Measure` for general ones, `EReal` for optimal
   values). Where the snapshot already has a shared definition of a
   neighbouring concept, the Core definition is built on it (`ORCore.LP` on
   `LinearOptimization.stdPolyhedron`, `ORCore.Game` on `AGT`,
   `ORCore.Newsvendor` on `InventoryControl.newsboyLoss`). A thin wrapper over
   Mathlib is added only where works keep redefining the notion (norms, the
   standard normal law); nothing is added for the simplex, extreme points,
   martingales, stopping times or strong convexity.
5. **Theorems.** A theorem can only be reused by a work that uses the same
   definitions, so a theorem is in the list only when it is stated on Mathlib
   or on definitions of the list. The 13 new theorems are of two kinds: basic
   facts about a new definition (weak duality, monotone Bellman operator,
   saddle point implies optimal), and bridges that identify a new definition
   with the shared one of the snapshot.

Steps 1 to 3 are scripts over `index-*.jsonl`, `graph-*.jsonl` and the Lean
files; step 4 and 5 were done by an agent, with every file compiled.

## What was added

- Definition files: 31, all `Def_ORCore_*`.
- Theorems: 13, all with a proof.
- New proofs of theorems of the snapshot: none.

## The list

"Works" is the number of works whose goal or milestone theorems depend on the
item today. For a new definition the column gives its concept family instead:
works that use some definition of the family / definition files in the family
/ works on the most reused of those files.


### Linear programming and polyhedra

| # | Kind | Item | Works | What it is |
|---:|---|---|---:|---|
| 1 | def | [`Polyhedron`](https://prove2.me/theorems/d3bc1c62-c930-489a-ac94-8c60c04604ce) | 26 | `polyhedron`, `stdPolyhedron`, `IsBoundedSet`, `lpValue`, `IsLpOptimal` |
| 2 | def | [`FourierMotzkinStep`](https://prove2.me/theorems/195393a6-58a0-420a-9ad6-91d2a5ff806b) | 14 | `fourierMotzkinBound`, `fourierMotzkinEliminate` |
| 3 | def | [`ActiveConstraints`](https://prove2.me/theorems/9ef550b0-f90f-491c-b194-5a68b41b2e6a) | 10 | `ConstraintRel`, `LinearConstraint`, `IsSatisfiedAt`, `IsActiveAt`, `constraintSet`, `generalFormSystem` |
| 4 | def | [`BasicSolution`](https://prove2.me/theorems/22c5b6ed-9a54-4cc4-b38b-d0eb1df480e6) | 8 | `IsBasicSolution`, `IsBasicFeasibleSolution`, `IsDegenerateBasicSolution`, `IsStdBasis`, `basisMatrix`, `IsStdDegenerateBasicSolution` |
| 5 | thm | [`LinearOptimization.fourier_motzkin_projection`](https://prove2.me/theorems/6b5826b9-0201-4cbe-aa9b-d4334975d880) | 14 | Fourier–Motzkin elimination computes the projection |
| 6 | thm | [`LinearOptimization.polyhedron_closed`](https://prove2.me/theorems/00c98cf7-7b73-44ef-9acd-b43230ea4032) | 14 | Closedness of polyhedra |
| 7 | thm | [`LinearOptimization.polyhedron_linear_image`](https://prove2.me/theorems/39d445f1-e8f7-4cfd-af28-af7d117e1a7f) | 14 | Linear images of polyhedra are polyhedra |
| 8 | thm | [`LinearOptimization.polyhedron_projection`](https://prove2.me/theorems/5f00401c-20fe-404a-b0f3-718e95e40d10) | 14 | Projections of polyhedra are polyhedra |
| 9 | thm | [`LinearOptimization.farkas_lemma`](https://prove2.me/theorems/3f00768b-7c17-4b07-a2ff-4aba77328692) | 13 | Farkas' lemma |
| 10 | thm | [`LinearOptimization.separating_hyperplane_polyhedron`](https://prove2.me/theorems/0fb3b53a-786e-4c09-bd35-aed99bf2561a) | 13 | Separating hyperplane theorem |
| 11 | thm | [`ConvexCone.isClosed_finite_cone`](https://prove2.me/theorems/b738afe4-1d99-4b97-b969-3bdd17841a81) | 11 | A finitely generated convex cone is closed |
| 12 | thm | [`LinearOptimization.farkas_cone_corollary`](https://prove2.me/theorems/a03c5421-dd3c-40f7-8dd6-38fd6fa91ecf) | 11 | Farkas' lemma, cone form: membership in the cone generated by $A_1,\dots,A_n$ |
| 13 | thm | [`LinearOptimization.farkas_inequality_form`](https://prove2.me/theorems/454fbf1b-e557-4b11-bb8b-e0924f449ff1) | 10 | Farkas' lemma in inequality form |
| 14 | thm | [`LP.farkas`](https://prove2.me/theorems/f0194b4a-c98b-4ce7-8a3c-5cc5ca8e78fc) | 11 | Farkas' lemma for a mixed system of inequalities and equations |
| 15 | thm | [`LP.strong_duality_matrix`](https://prove2.me/theorems/8a2f2535-07e2-450e-9f00-99374b0548e2) | 8 | Linear programming strong duality, with attainment on both sides |
| 16 | def, new | `ORCore_LP_StandardForm` | 162 / 192 / 26 | Standard-form linear program and its dual: `PrimalFeasible`, `DualFeasible`, `IsPrimalOptimal`, `IsDualOptimal` |
| 17 | def, new | `ORCore_TwoStage` | 24 / 34 / 3 | Recourse function of a two-stage stochastic linear program: `recourse`, `expRecourse`, `objective` |
| 18 | thm, new | `ORCore.LP.weak_duality` | 0 | Weak duality for standard-form linear programs |
| 19 | thm, new | `ORCore.LP.isLpOptimal_iff_isMinimizerOn` | 0 | Bridge: LP optimality is minimization of the linear cost |

### Games and mechanisms

| # | Kind | Item | Works | What it is |
|---:|---|---|---:|---|
| 20 | def | [`agt_games`](https://prove2.me/theorems/9d1501fb-ff45-4636-ae15-4fb55a6d50b1) | 24 | `IsLottery`, `IsMixedProfile`, `profileProb`, `expectedPayoff`, `IsDominantSolution`, `IsPureNash` |
| 21 | def | [`Supermodularity_Cooperative_ShapleyValue`](https://prove2.me/theorems/b8edee48-a8f4-4fe5-8d9f-6e9980a0528f) | 9 | `ShapleyValue` |
| 22 | def, new | `ORCore_BestResponse` | 32 / 52 / 4 | Best response in a finite strategic-form game: `IsBestResponse` |
| 23 | def, new | `ORCore_Welfare` | 47 / 59 / 6 | Social welfare and price of anarchy bound: `welfare`, `IsWelfareOptimal`, `PoABound` |
| 24 | thm, new | `ORCore.Game.isPureNash_iff_isBestResponse` | 0 | Bridge: a pure Nash equilibrium is a profile of mutual best responses |

### Probability and stochastic analysis

| # | Kind | Item | Works | What it is |
|---:|---|---|---:|---|
| 25 | def | [`EthierKurtz_IsStandardBrownian`](https://prove2.me/theorems/a36910ec-fa61-41eb-9372-3f1c14f64ed9) | 24 | `IsStandardBrownian` |
| 26 | def | [`EthierKurtz_HasBrownianItoIntegral`](https://prove2.me/theorems/98a18f5a-cd5a-46a2-9afe-d7611d81623d) | 30 | `HasBrownianItoIntegral` |
| 27 | def | [`EthierKurtz_itoStepSum`](https://prove2.me/theorems/9c3db194-2bed-44d0-8134-751fdb144b29) | 33 | `itoStepSum` |
| 28 | def | [`EthierKurtz_itoStepValue`](https://prove2.me/theorems/1f753f26-3eb3-4c24-8be8-5d6762b3be19) | 33 | `itoStepValue` |
| 29 | def | [`EthierKurtz_SDEState`](https://prove2.me/theorems/94f89378-9bfb-4153-956d-d2e81d044420) | 25 | `SDEState` |
| 30 | def | [`WassersteinDRO_Duality_wassersteinDistance`](https://prove2.me/theorems/230c1449-51f2-4622-83e8-2427508cbdbb) | 15 | `wassersteinDistance` |
| 31 | def | [`RWPI_SqrtLasso_transportCost`](https://prove2.me/theorems/75a7b3ce-9809-4242-9a9b-5630a38ce98c) | 13 | `transportCost` |
| 32 | def | [`WassersteinDRO_Duality_empiricalDistribution`](https://prove2.me/theorems/2dcf09fe-45a2-4709-9223-8cc071b9d6d5) | 8 | `empiricalDistribution` |
| 33 | def | [`TotalVariationDist`](https://prove2.me/theorems/c78cc7fb-5605-4d72-b13d-f1f13221dbe6) | 7 | `tvDist` |
| 34 | def, new | `ORCore_StdNormal` | 84 / 144 / 7 | Standard normal density and distribution function: `stdNormalPdf`, `stdNormalCdf` |
| 35 | def, new | `ORCore_Quantile` | 117 / 137 / 4 | Survival function and quantile of a real distribution: `survival`, `quantile` |
| 36 | def, new | `ORCore_Empirical` | 40 / 27 / 11 | Empirical mean of a finite sample: `empMean` |
| 37 | def, new | `ORCore_Entropy` | 56 / 44 / 4 | Shannon entropy and Kullback-Leibler divergence on a finite set: `entropy`, `klDivFin` |
| 38 | def, new | `ORCore_Posterior` | 41 / 59 / 2 | Bayes posterior on a finite parameter set: `marginalLik`, `posterior` |
| 39 | def, new | `ORCore_Hazard` | 25 / 23 / 7 | Hazard rate, IFR and IGFR distributions: `hazardRate`, `IsIFR`, `IsIGFR` |

### Markov chains, MDPs and learning

| # | Kind | Item | Works | What it is |
|---:|---|---|---:|---|
| 40 | def | [`FoundationsML_ReinforcementLearning_IsTransitionKernel`](https://prove2.me/theorems/33dee61c-a01a-4761-9eb9-c00334b91285) | 16 | `IsTransitionKernel` |
| 41 | def | [`FoundationsML_ReinforcementLearning_InducedTransition`](https://prove2.me/theorems/81153875-49b9-4410-9449-cabd0fc3e6ac) | 13 | `InducedTransition` |
| 42 | def | [`UnderstandingML_Framework`](https://prove2.me/theorems/0fccafb3-79e4-4d73-909b-aa590a7d7e42) | 13 | `risk`, `empRisk`, `iidLaw`, `IsERM`, `Learner`, `IsERMLearner` |
| 43 | def | [`FoundationsML_ReinforcementLearning_InducedReward`](https://prove2.me/theorems/4e9b7c9c-9792-46ba-9ab6-0d4c154bf5f6) | 12 | `InducedReward` |
| 44 | def | [`StochasticBandit`](https://prove2.me/theorems/0ee47234-3591-409f-a9bc-10967234be29) | 12 | `StochasticBandit`, `banditArmMean`, `banditOptimalMean`, `banditGap`, `IsSubgaussianBandit` |
| 45 | def | [`FoundationsML_ReinforcementLearning_IsPolicy`](https://prove2.me/theorems/174640f1-9609-4286-8628-c2c3ef1976d2) | 11 | `IsPolicy` |
| 46 | def | [`BanditPolicy`](https://prove2.me/theorems/cf0b6cda-7014-4926-858f-21803d1c81e3) | 11 | `BanditHistory`, `BanditPolicy`, `banditRewardKernel`, `banditStepKernel`, `banditMeasure`, `armPullCount` |
| 47 | def | [`FoundationsML_ReinforcementLearning_OccupationDist`](https://prove2.me/theorems/879d4b3c-0871-46fb-b423-1ef94f8bb17e) | 10 | `OccupationDist` |
| 48 | def | [`FoundationsML_ReinforcementLearning_PolicyValue`](https://prove2.me/theorems/defc5da6-b20f-4fcd-ab62-991439b8a3ff) | 10 | `PolicyValue` |
| 49 | def | [`UnderstandingML_VC`](https://prove2.me/theorems/4c511509-7812-4936-9ad4-859a63d90d2a) | 9 | `restriction`, `Shatters`, `vcDim`, `growth`, `PointwiseSeparable`, `threshold` |
| 50 | def | [`mm_basic`](https://prove2.me/theorems/a86179f7-aaf8-409e-9a10-5a58702e8908) | 8 | `IsStochastic`, `IsDist`, `IsStationary`, `Irreducible`, `returnSet`, `period` |
| 51 | def | [`GittinsIndex`](https://prove2.me/theorems/a0b22bb0-7ffc-4338-84ae-860bfd3dbced) | 8 | `markovChainStep`, `markovChainMeasure`, `trajectoryFiltration`, `IsTrajStoppingTime`, `discountedStoppedSum`, `DiscountedRewardIntegrable` |
| 52 | def, new | `ORCore_MDP_Bellman` | 110 / 123 / 4 | Bellman operators of a finite discounted Markov decision process: `qValue`, `bellmanPolicy`, `bellmanOpt`, `IsOptimalValue`, `IsGreedy` |
| 53 | def, new | `ORCore_Regret` | 79 / 135 / 5 | External regret and pseudo-regret: `externalRegret`, `pseudoRegret` |
| 54 | def, new | `ORCore_Drift` | 82 / 130 / 5 | One-step drift of a function along a finite Markov chain: `drift`, `IsLyapunov` |
| 55 | def, new | `ORCore_Generator` | 53 / 38 / 18 | Generator matrix of a finite continuous-time Markov chain: `IsGenerator`, `IsStationaryGen` |
| 56 | def, new | `ORCore_CostCriteria` | 42 / 45 / 8 | Discounted and long-run average cost of a cost sequence: `discountedCost`, `avgCost` |
| 57 | def, new | `ORCore_HittingTime` | 30 / 25 / 4 | Hitting time of a set along a path: `hitTime` |
| 58 | thm, new | `ORCore.MDP.bellmanOpt_mono` | 0 | The Bellman optimality operator is monotone |
| 59 | thm, new | `ORCore.Markov.isStationary_of_detailedBalance` | 0 | Detailed balance implies stationarity |

### Convex analysis and optimization

| # | Kind | Item | Works | What it is |
|---:|---|---|---:|---|
| 60 | def | [`NonconvexSplitting_Shared_LimitingSubdiff`](https://prove2.me/theorems/0998ec63-dbcc-43e0-a08c-0d79f6a777d5) | 16 | `IsRegularSubgrad`, `LimitingSubdiff` |
| 61 | def | [`InertialFB_IFB_ConvexAnalysis`](https://prove2.me/theorems/a084b362-39a2-4a82-b1de-a555ebb96b6a) | 8 | `IsProperFn`, `IsConvexFn`, `IsSubgradient`, `WeakTendsto`, `WeakSeqContinuous` |
| 62 | def | [`MoreauProx_Characterization_GammaZero`](https://prove2.me/theorems/96c21383-8dc6-483d-84de-70fd298d6fcf) | 8 | `EConvex`, `GammaZero`, `conj`, `subgrad` |
| 63 | def | [`ThreeOpSplitting_Convergence_MonotoneOperators`](https://prove2.me/theorems/2b9a6b29-6c16-45b7-8af8-74e4ea0e865f) | 8 | `IsMonotoneOp`, `IsMaximalMonotone`, `dom`, `zer`, `opSum`, `IsCocoercive` |
| 64 | def | [`ThreeOpSplitting_ConvexRates_Problem`](https://prove2.me/theorems/e90f0eef-016c-411e-861a-96f47bf7d79d) | 8 | `IsProperClosedConvex`, `IsProx`, `IsSmoothConvex`, `objective` |
| 65 | def | [`LogConcaveOn`](https://prove2.me/theorems/5618ba2d-1599-4a52-88e6-65a06037d285) | 8 | `LogConcaveOn` |
| 66 | def | [`RandomGradFree_Nonsmooth_IsMetricProjection`](https://prove2.me/theorems/76ba5b2c-2d63-48c7-96ac-f8476e31f156) | 7 | `IsMetricProjection` |
| 67 | thm | [`Brouwer.exists_fixedPoint_euclideanSpace`](https://prove2.me/theorems/3fb494b3-fefa-4ede-bbea-3162ecbd612a) | 18 | Brouwer’s fixed point theorem for a compact convex set in Euclidean space |
| 68 | thm | [`Brouwer.exists_fixedPoint_closedBall`](https://prove2.me/theorems/5d973198-d73e-48ac-92ea-5eda5497dc41) | 18 | Brouwer’s fixed point theorem for the closed unit ball |
| 69 | thm | [`Brouwer.no_retraction_closedBall_sphere`](https://prove2.me/theorems/25abe5d2-8437-4826-a8e8-d123f0fb033b) | 18 | No smooth retraction of the closed ball onto its boundary sphere |
| 70 | thm | [`Convex.exists_continuous_retraction`](https://prove2.me/theorems/0e3cdc0c-0c3e-457c-b487-7a9f62fe336c) | 18 | A nonempty complete convex set is a continuous retract of the space |
| 71 | thm | [`Gradient.descent_lemma`](https://prove2.me/theorems/959ec98c-6149-47f3-b842-be8cf2a44b71) | 7 | The descent lemma for an `L`-Lipschitz gradient |
| 72 | thm | [`Gradient.convex_first_order`](https://prove2.me/theorems/3d549277-310a-42e8-91ab-90b39e28021f) | 7 | First-order characterization of a convex differentiable function |
| 73 | def, new | `ORCore_Minimizer` | 253 / 310 / 18 | Minimizer, maximizer and optimal value of a function over a set: `IsMinimizerOn`, `IsMaximizerOn`, `minValue`, `maxValue` |
| 74 | def, new | `ORCore_Norms` | 156 / 164 / 8 | The l1, l2 and sup norms of a finite real vector and the Frobenius norm of a matrix: `l1Norm`, `l2Norm`, `supNorm`, `frobNorm` |
| 75 | def, new | `ORCore_Lagrangian` | 45 / 61 / 2 | Lagrangian, saddle points and KKT points of an inequality-constrained program: `feasibleSet`, `lagrangian`, `IsSaddlePoint`, `IsKKTPoint` |
| 76 | def, new | `ORCore_SupportFunction` | 33 / 15 / 18 | Support function of a set: `supportFn` |
| 77 | def, new | `ORCore_Bregman` | 18 / 25 / 4 | Bregman divergence: `bregman` |
| 78 | def, new | `ORCore_Smooth` | 30 / 37 / 8 | L-smooth functions: `IsLSmooth` |
| 79 | def, new | `ORCore_GradientDescent` | 36 / 35 / 5 | Gradient descent and projected gradient descent iterates: `gdIterates`, `projGdIterates` |
| 80 | thm, new | `ORCore.NLP.isMinimizerOn_of_isSaddlePoint` | 0 | A saddle point of the Lagrangian is a constrained minimizer |

### Combinatorial optimization and complexity

| # | Kind | Item | Works | What it is |
|---:|---|---|---:|---|
| 81 | def | [`CookPvsNP_defs`](https://prove2.me/theorems/7c6b3da6-5145-4b2d-9550-f07c61d2c766) | 15 | `Lang`, `Move`, `TM`, `Cfg`, `IsHalting`, `step` |
| 82 | def | [`NonmonotoneSubmod_Shared_Submodular`](https://prove2.me/theorems/4a2ce664-df57-4fb0-b790-6149e0f66993) | 14 | `Submodular` |
| 83 | def | [`Supermodularity_Monotonicity_SupermodularOn`](https://prove2.me/theorems/c18de795-dbd1-4c1d-a8c3-841f0b199d2b) | 11 | `SupermodularOn` |
| 84 | def, new | `ORCore_FlowNetwork` | 73 / 106 / 3 | Flows and cuts in a capacitated network: `IsFlow`, `flowValue`, `IsMaxFlow`, `IsCut`, `cutCapacity` |
| 85 | def, new | `ORCore_Makespan` | 48 / 64 / 4 | Machine loads and makespan of an assignment of jobs to parallel machines: `machineLoad`, `makespan` |
| 86 | def, new | `ORCore_WalkCost` | 45 / 72 / 4 | Cost of a walk and shortest walks in a weighted digraph: `walkCost`, `IsWalkFromTo`, `IsShortestWalk` |
| 87 | def, new | `ORCore_PerformanceRatio` | 46 / 64 / 3 | Approximation ratio and competitive ratio: `IsApproxMin`, `IsApproxMax`, `IsCompetitive` |
| 88 | thm, new | `ORCore.Sched.sum_le_card_mul_makespan` | 0 | Total work is at most the number of machines times the makespan |

### Inventory, queueing and revenue management

| # | Kind | Item | Works | What it is |
|---:|---|---|---:|---|
| 89 | def | [`ChoiceCDLP_MNL_mnlObjective`](https://prove2.me/theorems/87caf2bb-5737-4a10-8b27-fe8fba1bec55) | 9 | `mnlObjective` |
| 90 | def | [`InventoryControl_newsboy`](https://prove2.me/theorems/1c16aba1-53a0-4b6e-81c8-a657057c0864) | 7 | `newsboyLoss`, `newsboyDemand`, `newsboyCost`, `newsboyCDF`, `normalLoss` |
| 91 | def, new | `ORCore_Queue` | 54 / 77 / 5 | Lindley recursion and birth-death rates of a single queue: `lindley`, `birthDeathRates`, `IsBirthDeathBalanced`, `mm1Stationary` |
| 92 | def, new | `ORCore_Newsvendor` | 22 / 21 / 7 | Expected newsvendor cost and critical fractile for a general demand distribution: `expCost`, `criticalFractile`, `quantity` |
| 93 | def, new | `ORCore_Inventory` | 39 / 63 / 6 | Single-item inventory dynamics, base-stock orders and holding-backorder cost: `nextBackorder`, `nextLostSales`, `baseStockOrder`, `holdingBackorderCost` |
| 94 | def, new | `ORCore_MNL` | 29 / 39 / 9 | Multinomial logit choice probabilities and assortment revenue: `choiceProb`, `noPurchaseProb`, `revenue` |
| 95 | thm, new | `ORCore.MNL.sum_choiceProb_add_noPurchaseProb` | 0 | MNL choice probabilities and the no-purchase probability sum to one |
| 96 | thm, new | `ORCore.MNL.revenue_eq_mnlObjective` | 0 | Bridge: MNL assortment revenue is the Liu-van Ryzin MNL objective |
| 97 | thm, new | `ORCore.Newsvendor.convexOn_newsboyLoss` | 0 | The newsvendor cost is convex in the order quantity |
| 98 | thm, new | `ORCore.Newsvendor.newsboyCost_eq_expCost` | 0 | Bridge: the normal-demand newsboy cost is the general expected newsvendor cost |
| 99 | thm, new | `ORCore.Inventory.add_baseStockOrder` | 0 | A base-stock order raises the inventory level to the base-stock level |
| 100 | thm, new | `ORCore.Queue.lindley_nonneg` | 0 | Waiting times given by Lindley's recursion are nonnegative |

## Deprecations

None.

## Verification

Lean 4.33.1 with Mathlib `0df444a360ea`. All 31 definition files, all 13
statement files and all 13 proof files compile; the proof files contain no
`sorry` and add no axioms. The 56 existing items are unchanged files of the
snapshot.

## Result

    env 0df444a: 54,944 original nodes; submission adds 44 nodes (31 definition files, 13 theorems, 0 of them without a proof), 0 new proofs of original theorems, 22 edges {'new->orig': 10, 'new->new': 12}
      deprecates 0 nodes (0 definition files, 0 theorems; 0 name a replacement); net definition files +31
                                       base  submission
      pair connectivity               6.87%       6.87%   gain +0 pt, S_pair 0
      S_reuse                        39.99%      39.99%   4,246 missions in 1,998 works, cone from goal + milestones
      direct reuse                    2.38%       2.38%
      mission pair connectivity       6.51%       6.51%
      counted nodes                  54,944      54,944   original nodes that are not deprecated
      components                      3,103       3,103   delta_conn 0, S_conn 0
      isolated nodes                    815         815

The scores do not move, and they should not: this submission is the list
itself. No work imports the new items yet.

## Notes

- The new definitions are candidates until works build on them. The next step
  is, per concept family, a bridge from each local definition to the Core one
  and a new proof of one goal or milestone theorem on the Core definition;
  that is what raises `S_reuse`.
- The snapshot has several versions of some shared items. Farkas' lemma is
  proved in at least six forms; the list keeps four and leaves out
  `LinearOptimization.farkas_inequality_form_fintype` and
  `MatousekLP.Duality.farkas_geometric`. Brouwer's theorem is stated as
  `AGT.brouwer_fixed_point` and in the `Brouwer` series; the list keeps the
  second. Brownian motion and the Ito integral exist in an `EthierKurtz`
  version (24 to 33 works) and a `Peng1990` version (22 works); the list
  keeps the first.
- Definition files used by at least 8 works that were left out: `Peng1990_SMP_Stochastic` (22), `PettyProjectionVolume` (18), `OAIQWPP000` (18), `CarbonDoubleCount_Planner_PureGame` (14), `CookPvsNP_comp_machine` (12), `CookPvsNP_CompSecondFrame` (12), `CookPvsNP_CompFrames` (12), `CookPvsNP_CompConversion` (12), `CookPvsNP_CompCleanup` (12), `ProjSchedTW_Complexity_Encoding` (10), `Hirsch_model` (10), `CookPvsNP_StackRepresentation` (10), `CookPvsNP_StackProgram` (10), `CookPvsNP_StackModel` (10), `CookPvsNP_StackMacros` (10), `CookPvsNP_StackCompiler` (10), `EthierKurtz_completedBrownianPast` (9), `DupacovaWets_Consistency_expect` (9), `BellWilliams2001_ThresholdPolicy_Paths` (9), `ReflectedBSDE_Existence_Setting` (8), `ModelRiskOT_Duality_extIntegral` (8), `MatousekLP_Duality_Cones` (8), `CookPvsNP_StackRepeat` (8), `CookPvsNP_StackCompare` (8).
- The concept families of step 3 come from declaration names, so they are a
  proxy: a family can mix two meanings of one word (`IsOptimal`, `drift`) and
  miss copies under unusual names.
