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
| 5 Draft | `build.py` | Every pick is adopted: the Core points to one existing definition and its file is reused whole as a Core item; nothing is rewritten. When the concept has copies in several files, the copy adopted is a general one whose file holds the most picked concepts and the most shared material; every other copy gets a bridge `copy ↔ adopted`. |
| 6 Lean | `emit.py`, `check.sh`, `verdict.py` | Lean tries each bridge with a short list of tactics (`rfl`, unfold and `tauto`, `simp`). A copy belongs to the concept only if its bridge holds. |
| 7 Review | `review.py` | One entry per candidate: numbers, text, what Lean accepted, the variants it refused. The reviewer writes one line per candidate (`keep`, `drop`, `rename:`); `review.py read` fails while one is missing. |
| 8 Output | `assemble.py` | The submission: `layers.json` with the adopted definitions and theorems, and the bridges with the tactic that worked. |

Why adopt and not copy the definition into a Core namespace: of the 1,507
pairs (file of the adopted copy, file of another copy) only 32 define a same
full name, so the two files can almost always be imported together, and the
Core then adds no definition of its own.

State on the OR snapshot: stages 1 to 5 have been run with the scripts as they
are here (300 definition picks that land in 231 definition files, 209 picks with copies elsewhere and 1,518
bridges to try; 80 theorem picks; listing in `../draft.md`). Stage 6 has been
run on four Markov chain concepts only (stochastic matrix, stationary
distribution, irreducible, detailed balance: 25 of 36 bridges hold); stages 7
and 8 are written and not yet run in this form, so the files of this submission are
still those of the earlier version (exact copies only, 85 definitions written
under `ORCore`, commit `b57be5925`); `hand.py` and `curate.json` belong to
that version.
