# The tooling of lemmesBee

- `proof/`: what the hive's judge reads of this project (its kind is `proof`: `docs/proof-judge.md` of Bee-ruche/hive):
  - `project.json`: the manifest: the Lean release the judge's image holds (4.36.0), the statements' names, each step's
    time bound (seconds) and memory bound (MB);
  - `Statements.lean`: the module `Statements`, the twenty statements, each a theorem left open (`sorry`); the judge
    compiles it from the project's tip, never from a candidate's tree.
  The judge compiles a candidate's one file, `Proofs/<statement>.lean`, in containers without network: its first step
  compiles it under the judge's list of allowed syntax, its second checks it again with Lean's kernel, compares the
  theorem's type with the statement's and audits its axioms, its third checks it with a second kernel.
- `check.sh`: the quick check of one proof, for who writes it: the judge's own first two steps when it runs in the
  judge's image.
- `sandbox/`: where the project's Lean files are compiled on your machine, and nowhere else.

## Writing a proof

A task names one statement. Replace the stub `Proofs/<statement>.lean` with a proof of `Statements.<statement>`:

```lean
import Statements

theorem _root_.Statements.<statement>.solution : type_of% @Statements.<statement> := ...
```

Lean 4.36.0 and its own library only (no Mathlib). The file may hold helper theorems of its own, imports no other
proof, and uses no `sorry`, no `native_decide` and no axiom beyond `propext`, `Classical.choice` and `Quot.sound`. The
judge's list of allowed syntax is short (`docs/proof-judge.md`, "What the judge decides"): a form it refuses is told by
its first step, with its reason; `induction`, `cases`, `rcases`, `obtain`, `simp`, `omega`, `rw`, `calc`, `have`,
`exact`, `decide`, `grind` and the usual term forms are allowed.

## Sandbox

Two forms; run Lean here only, never on your machine itself:

- **The image** (`sandbox/Dockerfile`): the hive proof judge's own base, Lean 4.36.0 held to its digest, and the judge's
  two programs and list of allowed syntax taken from Bee-ruche/hive at the commit `../.github/workflows/hive.yml`
  runs, each file held to its SHA-256 (move both together; the pull requests' check compares them):

  ```bash
  docker build -t bee-proof bee/sandbox    # with network: the hive's and Lean's files only, nothing of the project
  docker run --rm --network none --cap-drop ALL --security-opt no-new-privileges --user 65534:65534 \
    --tmpfs /tmp:rw,exec,size=1g -e HOME=/tmp \
    --mount type=bind,source="$PWD",target=/work,readonly -w /work bee-proof sh bee/check.sh <statement>
  ```
- **Without Docker** (`sandbox/sans-docker.sh <command>`, Linux): no network, none of your environment, an empty home;
  the work tree is the one writable place, but for its guarded paths, read-only there. It shows the machine's own
  `/usr`: it serves this project only where Lean 4.36.0 lives there, and it cannot apply the judge's list of allowed
  syntax, which only the judge's image holds.

A worker through the hive's local launcher runs none of these by hand: `local.sh sandbox` builds the image itself, from
the project's commit.
