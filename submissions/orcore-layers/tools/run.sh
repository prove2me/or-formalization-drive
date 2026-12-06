#!/bin/bash
# The Core pipeline, end to end. Run from the repository root.
#   tools/run.sh draft  <S> <P> <definitions to pick> <theorems to pick>
#   ... the reviewer reads <S>/layer/run/review/*.md and writes <S>/layer/run/review.txt ...
#   tools/run.sh final  <S> <P> <submission dir>
# S: scratch directory.  P: lake project with Mathlib at the env's revision and the libraries
# Definitions, Theorems, Solutions (the env's definition files linked into P/Definitions).
set -e
T=$(dirname $0); STAGE=$1; S=$2; P=$3
export PATH=$HOME/.elan/bin:$PATH
lean_round () {   # compile the drafts and try every bridge
  python3 $T/emit.py $S/layer/run $P
  (cd $P && lake build $(cat $S/layer/run/targets.txt) > $S/layer/run/lake.log 2>&1 || true)
  $T/check.sh $S/layer/run $P
  python3 $T/verdict.py $S/layer/run
}
if [ "$STAGE" = draft ]; then
  mkdir -p $S/layer
  python3 $T/rank.py $S/rank.pkl          # import graph, goal/milestone seeds, file-level PageRank
  python3 $T/shape.py $S                  # every declaration of every definition file
  python3 $T/ref.py $S                    # demand and PageRank per declaration
  python3 $T/norm.py $S                   # shape of every declaration
  python3 $T/clus.py $S                   # exact copies, layers
  python3 $T/concept.py $S                # concept candidates, topics from tags
  python3 $T/select.py $S $4 $5           # picks: global list and one list per topic
  rm -f $S/layer/review.json $S/layer/prune.pkl
  python3 $T/build.py $S $S/layer/run     # adopt, or write a Core definition and its bridges
  lean_round
  python3 $T/review.py sheet $S $S/layer/run
  echo "now review: $S/layer/run/review/*.md -> $S/layer/run/review.txt"
elif [ "$STAGE" = final ]; then
  python3 $T/review.py read $S $S/layer/run                   # stops while a candidate has no verdict
  python3 $T/build.py $S $S/layer/run                         # without the dropped ones, with the reviewer's names
  python3 $T/emit.py $S/layer/run $P
  (cd $P && lake build $(cat $S/layer/run/targets.txt) > $S/layer/run/lake.log 2>&1 || true)
  python3 $T/minimize.py $S/layer/run $P                      # instance binders Lean does not need
  python3 $T/build.py $S $S/layer/run
  lean_round
  python3 $T/assemble.py $S/layer/run $4 $P
fi
