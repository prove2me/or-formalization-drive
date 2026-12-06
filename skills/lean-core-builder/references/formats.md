# Intermediate files

Everything is a Python pickle under the scratch directory `S`, except `config.json` and
`review.json`. A module is written `Definitions.Def_X` or `Theorems.Thm_X`. A declaration key is
the pair `(module, name)` where `name` is the name as written after `def`. A shape or concept id
is a 10-character hex string.

To replace a step, produce the file it writes with the fields below.

## Written by `ingest.py`

`S/config.json`

| Field | Meaning |
|---|---|
| `root` | folder that holds `Definitions/` and `Theorems/` |
| `env`, `mathlib_rev`, `toolchain` | the environment (the last two only if the dump has a `MANIFEST.json`) |
| `tags` | path of the tags file or `null`. The file is `{"tags": {key: [tag, ...]}}` or the inner map alone. A key is an item id or a module. |
| `skip_tag_prefix` | tag prefixes to ignore (administrative tags) |

`S/rank.pkl`

| Field | Meaning |
|---|---|
| `out[module]` | `dict(id, name, kind, status)`. `kind` is `definition` or `theorem`. `status` is `Proved` for a proved theorem. |
| `ch[module]` | list of the modules it imports (library modules only) |
| `work_seeds[work]` | list of seed theorem modules |
| `users[module]` | set of works with a seed whose import cone contains the module |

The dump layout `ingest.py` reads: `index-*.jsonl` has one row per item with `id`, `module`,
`theorem_name`, `status`. `graph-*.jsonl` has rows `{"parent": name, "child": name}` meaning parent
imports child. `seeds.json` has `missions: [{id, name, goal, work?}]`. Missions whose names differ
only by a trailing part number are one work. `milestones.json` has
`missions: {mission id: [{theorem: item id}]}`. `works.json`, the neutral form, is
`{work: [item id or module, ...]}`.

## Written by the pipeline (all under `S/layer/`)

`raw.pkl` (`shape.py`): `decls[key]` with `mod`, `name`, `full` (name with namespaces), `kind`
(`def`, `abbrev`, `structure`, `class`), `raw` (source text), `rawsig` (its own binders),
`rawvarg` (binders of the enclosing `variable`s), `opens`, `groups`, `ret`, `body` (tokens).

`dwork.pkl` (`ref.py`): `dw[key]` set of works that use the declaration, `pr[key]` its PageRank,
`tpr[theorem module]` PageRank of a theorem file.

`norm.pkl` (`norm.py`): `out[key]` with `h` (shape id), `s` (the shape as text:
`binders ⊢ result body`, names `x1, x2, ...`, types `T1, ...`, a reference to another shape as
`§<id>`), `names` (source name to canonical name), `isprop`, `n` (size in tokens), `layer`
(`finite`, `countable`, `measure`, `none`: the kind of carrier the text mentions).

`clus.pkl` (`clus.py`): one entry per shape: `ks` (declaration keys), `files`, `works`
(file-level, do not use for ranking), `s`, `n`, `refs` (shape ids it refers to), `names`
(Counter), `kind`, `isprop`, `trivial`, `level`.

`concepts.pkl` (`concept.py`): `concepts[hub]` with `shapes` (member shape ids, most used
first), `ks`, `files`, `works` (declaration-level), `hubworks`, `pr`, `level`, `kind`, `isprop`,
`names` (Counter), `topics` (Counter: topic to number of its works that use the concept).
`of[shape]` gives the hub. `topics[tag]` is the number of works. `topic_works[tag]` is the set.

`sel.pkl` (`select.py`): `picked` (list of concept hubs in pick order), `route[hub]` (the
lists that reached it, as `(list name, position)`), `thm` (picked theorem modules), `thm_route`.

`review.json` (written by the reviewer, read by `build.py`): `{hub: {"verdict": "keep" | "drop",
"name": optional}}`. Absent file: everything is kept.

`run/plan.pkl` (`build.py`): `plan[hub]` with `full` and `mod` (the adopted declaration and its
file), `rep` (its key), `name`, `level`, `kind`, `text`, `refs` (picked concepts it is built on),
`files`, `works`, `shapes`, `names`, and `bridges`: a list of `dict(key, full, mod, binders, stmt,
opens, isprop, proof, alts, same)` for the other copies. `same` is true for an exact copy.

`run/idx.pkl`, `run/targets.txt`, `P/Bridges/B<n>.lean` (`emit.py`). `run/out/B<n>.log` and
`.rc` (`check.sh`).

`run/verdict.pkl` (`verdict.py`): `ok[(hub, i)]` is the index of the tactic that proved bridge
`i` (0 is `rfl`), `bad[(hub, i)]` the first error, `ver[hub]` what the concept is once only the
accepted copies count: `ks`, `files`, `works`, `shapes`, `alts`.

## How the winning tactic is read

Each alternative of a bridge proof except the first ends with `trace "TAG_<hub>_<i>_p<j>"`.
`verdict.py` reads the tag that appears on a line of its own in the log. The linter repeats every
tag inside its warnings, so matching the tag anywhere in the log reports the last tactic for all.
