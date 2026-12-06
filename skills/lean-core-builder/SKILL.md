---
name: lean-core-builder
description: Build a "Core" out of a large Lean 4 library written by many independent projects (a Prove2Me / Formalpedia dump or anything shaped like one). Finds the definitions that many projects rewrote under different names and in different words, ranks them by how many works need them, picks the 500 to 1000 definition files and theorems most worth reusing, lets Lean decide which copies are really the same definition, and tells you where a hand-written layered family is worth the effort. Use this whenever the task is to deduplicate, rank, select or consolidate definitions or theorems across a Lean library, to find "the most reusable definition", to build a core / common / shared layer from many projects, or to measure which definitions matter using mission goals, milestones, tags or PageRank, even if the word "Core" is never used.
---

# Building a Core from a many-author Lean library

## The problem

On a platform where every project formalizes its own paper or book, each project writes its own
copy of the basic vocabulary: a stochastic matrix, a stationary distribution, a Nash equilibrium.
A theorem proved over one copy cannot be used by a project that wrote another copy. The Core is a
small set of definitions and theorems that later work can build on instead of writing copy N+1.

Target: 500 to 1000 Core items for a library of about one million items. The library covers all
of mathematics and its applications, so nothing here may assume a domain.

## What a Core item is

**A Core item is an existing definition file, reused whole.** The owner of this project decided
this after trying the alternatives, so do not reopen it without a reason:

- Copying a picked definition into a new `Core` namespace creates one more copy and forces a
  rewrite of everything it refers to.
- Taking one declaration out of a file breaks the references to its neighbours.
- A file that already compiles is reused as is. It is fine that a file holds many definitions and
  that some of them are only of interest to its own project.

So the pipeline never writes a definition. It *adopts* one existing copy per concept, takes that
copy's file into the Core, and proves `copy ↔ adopted` (or `=`) for the other copies. The one
exception is the hand-written families of the last section.

## What is in this skill and what is not

`scripts/` holds the part that is slow to get right: parsing declarations, the shape that
recognises a copy under renaming, demand and PageRank per declaration, concept candidates, the
choice of the adopted copy, and the generation and checking of bridge statements. It was run end to
end on a 55,000-item snapshot (11,265 definition files, 43,679 theorems, 1,981 works).

Left to you, because it depends on your data and on what the output has to look like: adapting
`ingest.py` to your dump, the Lean project, the review sheets, and the final output format. Write
those as you need them. `references/formats.md` gives the contract of every intermediate file so
that you can replace any step.

## Inputs

1. **The library**: definition files and theorem files with their import graph. One Mathlib
   revision at a time, since files of two revisions cannot be imported together.
2. **Seeds**: for every work (a paper or a book, possibly split into several missions) its goal
   theorem and milestone theorems. These are the theorems people care about. Everything else is
   measured from them. Without seeds nothing can be ranked. If a part of the library has none,
   build them yourself (one work per paper, its top-level theorems as seeds) before going on.
3. **Tags** per item (optional but valuable): free labels such as `markov-chain`. They give topics.

`ingest.py` reads the Prove2Me dump layout (`MANIFEST.json`, `envs/<env>/index-*.jsonl`,
`graph-*.jsonl`, `Definitions/`, `Theorems/`, plus `seeds.json`, `milestones.json`, `tags.json`).
For another layout, rewrite `ingest.py`. Only its two outputs matter (`rank.pkl`, `config.json`).

## The pipeline

`S` is a scratch directory. Run from anywhere.

| Step | Command | What it does |
|---|---|---|
| 1 | `ingest.py S --lib <dump> [--env e] [--seeds f] [--milestones f] [--works f] [--tags f]` | Import graph, seeds per work, which works reach which file. |
| 2 | `shape.py S` | Every declaration of every definition file: binders, body, enclosing `variable`s and `open`s. |
| 3 | `ref.py S` | Demand and PageRank **per declaration**. |
| 4 | `norm.py S` then `clus.py S` | The shape of every declaration. Same shape, same definition. Levels. |
| 5 | `concept.py S [min works per topic]` | Concept candidates: shapes that may be one definition written differently. Topics from tags. |
| 6 | `select.py S <definitions> <theorems>` | The picks. |
| 7 | `build.py S S/layer/run` | For each pick the adopted copy, and one bridge per other copy. |
| 8 | `emit.py S/layer/run P`, compile, `check.sh S/layer/run P`, `verdict.py S/layer/run` | Lean tries every bridge. |

Steps 1 to 7 are text processing: about 70 seconds on the snapshot above, and linear in the size
of the library. Only step 8 needs Lean, and only for the files of the picked concepts.

Why each step is the way it is:

**Demand per declaration, not per file (step 3).** Counting "works that import the file" credits
every declaration of a file with every user of the file. On the snapshot this inflated the numbers
so much that 34 of the first 85 Core items turned out to be used by fewer than 8 works when
counted properly. `ref.py` refines the graph: a theorem points to the declarations whose names its
text writes, a declaration points to the declarations it writes. `works(d)` is the set of works
with a seed that reaches `d`. PageRank is personalised: every work has the same restart mass, so a
work with 200 milestones counts as much as a work with 5.

**Shape (step 4).** The text of a definition with local names renamed in order of use, type
variables abstracted, local synonyms unfolded and each reference replaced by the shape of its
target. Two files that define the same thing word for word under different names get the same
shape. The level of a shape is 0 if it refers to Mathlib only, else 1 + the highest level it
refers to.

**Concept candidates (step 5).** Exact copies are not enough. They are common for one-line
definitions and rare above: on the snapshot the stationary distribution of a Markov chain had 46
different shapes in 51 files, and a Core built from exact copies only was 78 items at level 0,
6 at level 1 and 1 at level 2. So shapes with the same argument types and the same name stem
(`IsStationary`, `isStationaryDist'` both give `stationary`) are merged into one candidate. This
is a proposal only. It is wrong in both directions (see the review section), and Lean decides.

**Picks (step 6).** A global list (candidates by PageRank, 40% of the picks) and one list per topic
(candidates by number of works of that topic, 60%, shared between topics by the square root of
their size) take turns. The topic lists exist because PageRank alone fills the Core with the
vocabulary of the largest field. A definition needs 3 works. A theorem must be proved and lie in
the cones of 3 works. No project supplies more than 8% of the picks.

**Adopted copy (step 7).** Among the copies of a concept, prefer a general one (stated over a
type, not over `Fin n`) whose file holds many picked concepts and little project-specific
material: score = picked concepts in the file × share of its declarations used by 3 works.
Scoring by the count alone picks grab-bag files (one had 557 declarations).

**Bridges (step 8).** For every other copy, `build.py` writes `copy args ↔ adopted args'`, pairing
the arguments by type, with a proof that tries `Iff.rfl`, then unfold and `tauto`, then `simp_all`,
then `simp`. A copy belongs to the concept only if its bridge compiles. The demand of a concept
that you report is the demand of the adopted copy plus the copies Lean accepted, not that of the
candidate.

### Running step 8

You need a lake project `P` on the toolchain and Mathlib revision of the environment
(`config.json` has both), with a `lean_lib` named `Definitions` whose folder is the library's
`Definitions` folder (a symlink works). `emit.py` writes `P/Bridges/B<n>.lean`, one file per copy
file, and `targets.txt`, the definition modules to compile first:

```bash
python3 scripts/emit.py S/layer/run P
```

```bash
(cd P && xargs -n 400 lake build < S/layer/run/targets.txt)
```

```bash
JOBS=8 scripts/check.sh S/layer/run P
```

```bash
python3 scripts/verdict.py S/layer/run
```

A definition file of the library that does not compile makes its bridges fail. That is the right
outcome: a file that does not compile cannot be a Core item. Each bridge file pays one Mathlib
import, so budget for it: on the snapshot 300 picks gave 1,518 bridges.

## Tuning on a new library

Look at the output of each step before trusting the next one.

- After step 3: how many declarations are used by 3, 8, 20 works? On the snapshot only 659 of
  90,650 declarations reached 3 works. If your count is far lower in proportion, the seeds are thin.
- After step 5: the number of topics. The default threshold is 0.4% of the works (at least 8),
  which gave 105 topics for 1,981 works. Aim for one hundred to a few hundred topics.
- After step 6: `lists used` and `global picks`. If almost every pick comes from the global list,
  tags are missing or the topic thresholds are too high.
- After step 7: number of files against number of picks, and the level counts.

## Review every item yourself

Nothing enters the Core unread. The statistics are a filter, not a judgement. For every picked
concept read the adopted text, the names it goes under, and the copies Lean refused, then keep,
drop or rename it. Record the verdicts in `S/layer/review.json`
(`{"<concept id>": {"verdict": "keep" | "drop", "name": "<optional new name>", "note": "<why>"}}`)
and run steps 7 and 8 again: `build.py` leaves out the dropped ones.

What turned up on the snapshot, as a guide to what to look for:

- **Merged by name only.** Twelve unrelated bundles of assumptions all called `Standing`.
  Small helpers called `mass`, `SumOver`, `xSum` with nothing in common.
- **Project parameters.** Picks named `c`, `p`, `alpha`, `beta`, `Theta`, `sigma`: widely
  imported, meaningless outside their project.
- **Name and body disagree.** `frobNorm` whose body is the sum of squares, a `eucNorm` candidate
  that had collected `l1` norms.
- **Already in Mathlib.** `stdSimplex`, row-stochastic matrices. Point to Mathlib instead.
- **Same name, weaker statement.** One `IsStationary` asked for `πP = π` only and not for `π`
  being a distribution. Lean refuses the bridge. Do not force it.
- **Two copies of one concept inside the Core.** File A is adopted for concept X while file B,
  in the Core for another concept, has its own X. Whole-file reuse makes this unavoidable.
  Make sure the bridge between the two holds and record it.

For the theorems: read the statement, check that it is a result and not a project-internal lemma,
and look for the same statement proved in another file under another name. The pipeline does not
detect duplicate theorems.

## Where to write definitions yourself: layered families

Reuse covers the simple definitions. It fails in three places, and in those a hand-written family
is worth the work:

1. **Layers.** Each adopted file refers to its own lower definitions, not to the Core's. Only
   definitions you write can make level 2 refer to the Core's level 1.
2. **Equivalences that need a real proof.** "Irreducible" is written as "some power of `P` is
   positive at `(x, y)`" in some files and as "`y` is reachable from `x` along positive entries"
   in others. They agree for nonnegative matrices and no tactic portfolio will find that.
3. **Different objects for one idea.** Finite, countable and general-state-space versions of the
   same notion. A general definition with the others as special cases joins them.

How to choose the topics: many works, many shapes per concept, concepts above level 0. On the
snapshot that pointed at Markov chains, Bellman equations (92 shapes in 96 files) and Nash
equilibrium (62 shapes in 62 files). Expect 5 to 10 such topics per field and 10 to 20 definitions
each. Everything else stays reused files.

How to write one:

- Start from the adopted file if it is already a good vocabulary, and from Mathlib wherever
  Mathlib has the notion. Do not retype what exists.
- Write the levels explicitly and make every definition refer to the level below.
- A new definition with no bridge is copy N+1 and reaches nobody. For every definition you write,
  prove the bridge to each existing copy, by hand where the portfolio failed. Measure the family by
  the works whose copies are bridged to it, before and after.
- Compile everything you write. An error in a Core definition is inherited by every user.

`references/markov-chain.md` is a worked example with the measured numbers.

## Known limits

- The declaration parser is regex based. It handles `def`, `abbrev`, `structure`, `class`,
  `variable`, `namespace`, `open`. Mutual blocks, macros and notation are skipped.
- Name stems are an English-identifier heuristic. Concepts whose copies share neither shape nor
  name are not found. The topic reports you write for the hand-written families are the place to
  catch them.
- Levels come from textual references between picked concepts.
- Only theorems shared by 3 works are candidates, and duplicate theorem statements are not merged.
- Tested on one snapshot of 55,000 items. At a million items expect steps 1 to 7 to take tens of
  minutes and `raw.pkl` to take several GB of memory. Nothing was run at that size.
