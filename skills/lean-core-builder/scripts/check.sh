#!/bin/bash
# usage: check.sh <run dir> <lake project>   -> compiles every batch file of bridges, one log per file (JOBS=<n> in parallel, default 4)
export PATH=$HOME/.elan/bin:$PATH
RUN=$(realpath $1); cd $2
export LEAN_PATH=$(lake env printenv LEAN_PATH)
rm -rf $RUN/out; mkdir -p $RUN/out
ls Bridges/*.lean | xargs -P ${JOBS:-4} -I{} sh -c 'timeout 600 lean {} > '$RUN'/out/$(basename {} .lean).log 2>&1; echo $? > '$RUN'/out/$(basename {} .lean).rc'
echo done $(ls $RUN/out/*.rc | wc -l)
