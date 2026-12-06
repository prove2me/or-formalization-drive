# Worked example: Markov chains

Numbers from the 55,000-item snapshot (27 works tagged `markov-chain`). Use it as a picture of
what reuse achieves, where it stops, and what a hand-written family has to add.

## What the pipeline did

Four concepts of the topic were picked. Three were adopted from one file, a finite-chain vocabulary
after Levin, Peres and Wilmer (`IsStochastic`, `IsDist`, `IsStationary`, `Irreducible`, `period`,
`Aperiodic`, `DetailedBalance`, `timeReversal`, ...). `period` and `Aperiodic` are used by 1 to 3
works and would not have been picked alone. They came in with the file. That is the benefit of
reusing whole files.

Lean on the 36 bridges:

| Concept | Copies | Bridged | Works covered |
|---|---:|---:|---:|
| Stochastic matrix | 9 | 9 | 14 of 14 |
| Stationary distribution | 15 | 11 | 21 of 23 |
| Detailed balance | 4 | 4 | 6 of 6 |
| Irreducible | 8 | 1 | 6 of 11 |

Of the 25 bridges that hold, 15 are exact copies (`Iff.rfl`), 7 fall to unfold and `tauto`, 3 to
`simp_all`. An example of the second kind: `∀ j, ∑ i, π i * P i j = π j` against
`Matrix.vecMul π P = π`.

## Where it stopped

- **Irreducible, 7 of 8 failed.** The adopted copy says `∀ x y, ∃ t, 0 < (P ^ t) x y`. Five
  copies say `∀ x y, ReflTransGen (fun a b => 0 < P a b) x y`. They agree for matrices with
  nonnegative entries. That is a lemma to write by hand, with the hypothesis. One more copy asks
  for `1 ≤ t`, which is a different notion (it excludes the trivial return at time 0).
- **Stationary, 3 failures are countable-state versions** written with `HasSum` or `tsum`. They
  are not the finite definition. Ten more files define stationarity for kernels and measures and
  were never in the candidate because their argument types differ.
- **One failure is a correct refusal**: an `IsStationary` that only asks `πP = π`.
- **Fifteen of the 27 works use none of the picked concepts.** They live in the countable or the
  general-state-space setting.
- **Upper layers were not picked**: recurrence, hitting times, mixing time are each used by at
  most 3 or 4 works in this snapshot.
- **Two copies inside the Core**: the stochastic matrix was adopted from another file while the
  vocabulary file has its own `IsStochastic`. Their bridge holds.

## What a hand-written family adds

The vocabulary file is already good. Retyping its definitions is worth nothing. What is missing:

| Level | Content | To do |
|---|---|---|
| 0 | distribution, stochastic matrix | one copy each, taken from Mathlib where it exists |
| 1 | stationary distribution, irreducible, period, detailed balance | restate over level 0 |
| 2 | aperiodic, ergodic, recurrent, hitting time, distance to stationarity | complete |
| 3 | mixing time | write |
| lemmas | the two forms of irreducibility, the finite notions as special cases of the countable and the kernel ones | write and prove: this is where the missing works get connected |

Success is measured in connected copies and works: 25 of 36 copies and the 12 works that use a
picked concept today, against the same counts after the family and its lemmas are in.
