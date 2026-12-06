# Tools

The Core pipeline. Input: a library (definition and theorem files with their
import graph), the goal and milestone theorems of every mission, the tags of
every item. Output: a list of Core definitions and theorems, each one read by
the reviewer before it enters.

`S` is a scratch directory, `P` a lake project that requires Mathlib at the
env's revision and has the libraries `Definitions`, `Theorems` and `Solutions`
(the env's definition files are linked into `P/Definitions`). Run from the
repository root: `tools/run.sh draft S P 300 80`, review, `tools/run.sh final S P <dir>`.

| Stage | Script | What it does |
|---|---|---|
| 1 Rank | `rank.py`, `ref.py` | Seeds are the goal and milestone theorems of each work. `ref.py` refines the import graph to declarations (a theorem points to the definitions its statement writes) and gives every declaration its works and its PageRank; every work has the same restart mass. |
| 2 Copies | `shape.py`, `norm.py`, `clus.py` | Shape of a definition: its text with names renamed in order of use, type variables abstracted, local synonyms unfolded, references replaced by the shape of their target. Same shape, same definition, whatever it is called. Layer: 0 on Mathlib alone, else 1 + the highest layer it refers to. |
| 3 Concepts | `concept.py` | Shapes with the same argument types and the same name stem become one candidate; the hub is the member with the most works. Topics: tags carried by 8 or more works. |
| 4 Picks | `select.py` | A global list (by PageRank, 40% of the picks) and one list per topic (by works of the topic, 60%) take turns. Definitions need 3 works; theorems must be proved and lie in the cones of 3 works. No project supplies more than 8%. |
| 5 Draft | `build.py` | Adopted: the candidate lives in one file, the Core points to it. Lifted: it has copies in several files, the best copy (most general, weakest classes) is put under `ORCore` unchanged, with one bridge `local ↔ Core` per copy. |
| 6 Lean | `emit.py`, `check.sh`, `verdict.py`, `minimize.py` | Lean compiles the drafts and tries each bridge with a short list of tactics (`rfl`, unfold and `tauto`, `simp`). A copy belongs to the concept only if its bridge holds. Unneeded instance binders are removed. |
| 7 Review | `review.py` | One entry per candidate: numbers, text, what Lean accepted, the variants it refused. The reviewer writes one line per candidate (`keep`, `drop`, `rename:`); `review.py read` fails while one is missing. |
| 8 Output | `assemble.py`, `hand.py` | The submission: Core definitions, bridges with the tactic that worked, `layers.json` with adopted definitions and theorems, hand-written lemmas. |

State on the OR snapshot: stages 1 to 5 have been run with the scripts as they
are here (300 definition picks: 91 adopted, 209 lifted with 1,717 bridges to
try; 80 theorem picks). Stages 6 to 8 are written and not yet run in this
form, so the files of this submission are still those of the earlier version
(exact copies only, 85 definitions, commit `b57be5925`).
