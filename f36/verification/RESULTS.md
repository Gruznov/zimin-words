# Verification report for the six-letter proof

**The proof was rebuilt and verified on Linux x86-64.** The run used the [cached-dependency workflow](README.md#optional-dependency-reuse) with Lean 4.19.0, nine pinned dependencies and prebuilt checking tools. All 111 project modules were compiled from the extracted sources. Installation from scratch was not tested in this run.

The checks covered all 245 ranges of the witness and the types of all twelve public theorems. The 3418 project theorems used only `propext`, `Classical.choice` and `Quot.sound`. Fresh replay with `lean4checker --verbose --fresh ZiminF36.Exact` completed in 1574.205 seconds.

Strict single-threaded nanoda checked both complete exports, taking 709.963 seconds for A and 708.756 seconds for B. Each contained 9824 declarations in 9241 groups. Both exports matched the earlier SHA-256 digests below. Each agreed with the independent specification and reproduced all 125274 witness bytes. All 12 negative Lean tests and 24 expected rejections in the kernel and comparison tests gave the expected diagnostics.

The successful run took 5136.357 seconds of wall time. Peak sampled process-tree RSS was 2727424000 bytes. The [machine-readable report](RUN.json) records the checker revisions, timings and input archive digest. All 183 [execution inputs](../provenance/EXECUTION_INPUTS.sha256) are byte-identical in the released archive. Only this report, the measurements and the file inventory changed after the run.

## Measured local checks

Using the executable inputs extracted from a source tar on macOS with Python 3.11, 26 sequential subprocesses took 63.860 seconds of summed wall time and 62.842 seconds of CPU time. These totals cover the commands in [RUN.json](RUN.json), including expected rejections. They exclude the test harness, compilation, tool installation and kernel replay.

The literal, spelling, anchor and interval generators matched the supplied files. A separate read of the interval proofs found 245 chunks, 244 joins and 125274 starts. Tests rejected an omitted chunk, an offset error, a repeated join operand, a changed base-six digit and swapped chunks.

## Earlier proof exports used as test inputs

The local checks used two existing exports of the proof development and a previously compiled isolated reference. The exports predate the edits to three Lean comments for this distribution. They are external comparison inputs and are not shipped. The packaged scripts rebuilt B from A byte for byte, compared the two representations both structurally and directly, and checked completeness, reference agreement and proof dependencies in each. Both contained 9824 declarations in 9241 groups. The direct comparison decoded 38 strings.

Each reader recovered all 125274 bytes. Both rejected a last-letter change and a chunk swap. The completeness test rejected a dropped declaration.

| Input | SHA-256 |
|---|---|
| ASCII witness | `e74942878b29af941a9a11207e5fe881d501c459a4e7031151e2c43f32fcadb1` |
| A, original export | `20629c43999a33b339cf8558fc3c553545d4c764f9db71bfc5e3a2ffc32ea3aa` |
| B, constructor export | `f19202f2f1ad069c95f36d48f0941a171013e976cc59e57008518b78a563c514` |
