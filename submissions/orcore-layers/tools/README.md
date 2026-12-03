# Tools

The scripts that produced this submission, as they were run. They are working
scripts, not a library. `S` is a scratch directory, `P` a lake project that
requires Mathlib at `0df444a` and has the libraries `Definitions`, `Theorems`
and `Solutions` (the definition files of `envs/0df444a` are linked into
`P/Definitions`). Run from the repository root.

| Step | Command | Output |
|---|---|---|
| Demand of every node | `python3 tools/rank.py S/rank.pkl` | `S/rank.pkl` |
| Declarations | `python3 tools/shape.py S` | `S/layer/raw.pkl` |
| Shapes | `python3 tools/norm.py S` | `S/layer/norm.pkl` |
| Groups and layers | `python3 tools/clus.py S` | `S/layer/clus.pkl` |
| Selection (threshold 8) | `python3 tools/select.py S 8` | `S/layer/cand8.pkl` |
| Rungs | `python3 tools/rungs.py S` | printed |
| Core texts and bridge statements | `python3 tools/build.py S 8 S/layer/run` | `plan.pkl` |
| Prune instance binders | `python3 tools/minimize.py S/layer/run P`, then `build.py` again | `S/layer/prune.pkl` |
| Batch files for Lean | `python3 tools/emit.py S/layer/run P`, then `lake build` the targets | `P/Bridges/*.lean` |
| Check the bridges | `tools/check.sh S/layer/run P`, then `python3 tools/verdict.py S/layer/run` | `verdict.pkl` |
| Write the submission | `python3 tools/assemble.py S/layer/run submissions/orcore-layers P` | this directory |

`curate.json` holds the names chosen by hand and the dropped shapes, keyed by
shape hash. `hand.py` holds the hand-written definitions and lemmas.
`build.py`, `clus.py` and the others expect `curate.json` and `hand.py` next to
the other files in `S/layer`.
