# Kernel verification stages

Run the public scripts from a fresh f34 extraction:

```bash
bash verification/build.sh
bash verification/setup-kernels.sh
bash verification/kernel.sh
```

The kernel script requires the successful build report and checks all 77 project object hashes against it. It does not import proof objects from f33 or from another project. The tool setup fetches only the pinned public checker repositories and records the binaries it built.

Default directories are `f34/.tools` for the checker sources and executables, `f34/.verification/build` for the build report, and `f34/.verification/kernel` for kernel evidence. Set `F34_TOOLS`, `F34_BUILD_OUT` and `F34_OUT` to use other directories. Absolute override paths avoid ambiguity when invoking scripts from different working directories. A complete repeated verification requires a new `F34_OUT`. Existing failed output is retained.

To save the same verification as separate stages, use:

```bash
set -e
for stage in fresh controls export normalize nanoda compare; do
  bash verification/kernel.sh "$stage"
done
```

Each stage writes a completion record only after its checks succeed. `commands.jsonl` records commands, exit codes, stdout/stderr paths and hashes. The output also preserves `inputs.json`, the import inventory, raw and constructor exports, configs, negative controls and comparison reports. These are outputs of the current run; they are not historical acceptance logs.

## Coverage

| Stage | What is checked |
| --- | --- |
| `fresh` | Exact imports all 76 required project modules, including Witness and its certificate/soundness modules. The pinned lean4checker then replays Exact from an empty environment. |
| `controls` | A correct small theorem succeeds. A damaged proof body and an unpermitted axiom fail. Correct theorems with a changed definition or changed type pass the kernel and fail the statement comparison. The string controls exercise explicit constructors, the known raw-literal incompatibility, ASCII, Unicode, the empty string and a one-character mutation. |
| `export` | All 12 public result roots are exported from Exact. The separate fixed reference is compiled without proof objects in its search path. Axioms and special primitives are exported from bare Init. All four raw hashes and their meaning/order comparison are checked; the raw full nanoda rejection is retained. |
| `normalize` | Every string literal is expressed by the Lean 4.19 constructors. The independent all-body comparison checks every pair of original and normalized streams. Both full streams contain 8019 declaration groups; 39 literals become constructor terms. |
| `nanoda` | The single normalized full input is checked by the pinned Rust kernel. Success requires 8616 declarations with no errors and exactly the three standard axioms printed in the log. |
| `compare` | That same normalized input is compared with all normalized references. The 12 target theorem types, 17 project definitions and 541 declarations from the combined references are checked, together with required proof bodies and the complete dependency order. A separate mutation of the actual upper-bound type must be rejected. |

The standalone reference contains 515 declarations; the count 541 refers to the combined statement, axiom and primitive references. The 2123-module fresh environment is a module count, not a declaration count. lean4checker uses Lean's own implementation and skips unsafe/partial declarations according to that pinned implementation. Nanoda separately checks the exported theorem closure with its own implementation.

## String representation

Lean 4.19 represents a string literal definitionally as `String.mk` applied to a list of Unicode scalar values encoded with `Char.ofNat`. The pinned nanoda literal expansion instead looks for `String.ofList`. The raw export therefore has a known compatibility failure.

`l6_constructor_export.py` expresses each literal using the actual Lean 4.19 constructors. `l6_string_equivalence.py` independently compares all names, universe levels and ordered declarations, including their types, proof/definition bodies, recursor rules and flags, modulo that exact expansion. It uses structural SHA-256 fingerprints and rejects any remaining literal in the normalized input. Both programs are the unchanged accepted f34 versions.

The normalization is for the pinned standard NDJSON 3.1 export without `--export-mdata`. It is not a general converter for arbitrary future Lean versions or export options. The original and normalized full payloads are fixed by their accepted hashes:

| Payload | SHA-256 |
| --- | --- |
| Original | `261c336ced19b73b2cb36d5e0bcd45eaa633dfc05f05abb7a91f0c57bd855ad1` |
| Constructor representation | `a6d094364b17b1163672fa6304aea09c213d8033ade382216c4ceea7c22dc9c0` |

Every nanoda invocation uses one thread, the explicit allowed list `propext`, `Classical.choice`, `Quot.sound`, hard failure for any other axiom, and `unsafe_permit_all_axioms=false`. Small controls may use none of those axioms. The full proof check requires all three standard declarations and no others. A successful comparison also requires actual theorem bodies rather than the isolated reference's axiom placeholders.

## Pinned tools

| Tool | Revision |
| --- | --- |
| Lean | 4.19.0, `6caaee842e9495688c1567e78c0e68dbb96942aa` |
| lean4checker | `e11f65c651edd58d68ba260015d2bfde5102cd7f` |
| lean4export | `bae5a4a9c1cddec1fd97a82907cb5be9da884b2d` |
| nanoda | `0da9f98feadd3a0a2ef4b3dbcf52a298a6fef929` |
| Rust and Cargo used by setup | 1.94.0 |

`statements.py` and `declaration_order.py` are the unchanged accepted generic comparators, bundled locally. `l6_export_audit.py` selects f34's explicit root set and local reference and writes reports to the current output directory. The generic file's legacy f33 defaults are not used by this route. No external math-atlas checkout is needed to run it.
