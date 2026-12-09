# Zimin words

Research by Mikhail Gruznov on Zimin patterns and their unavoidability thresholds.

This repository brings together papers, reproducible computations and formal proofs. The table below lists released results and links to the corresponding versioned materials.

## Notation

The Zimin patterns are defined by
$Z_1=x_1$ and $Z_{n+1}=Z_nx_{n+1}Z_n$.

A word contains $Z_n$ if one of its contiguous factors is obtained from $Z_n$ by substituting nonempty words for the variables. Different variables may have the same image.

For positive integers $n$ and $q$, we write $f(n,q)$ for the least integer $N$ such that every word of length $N$ over a fixed alphabet of $q$ letters contains $Z_n$. A word need not use every letter of the alphabet.

## Released results

| Exact value | Formal proof | Reproducible checks | Paper | Release |
|---|---|---|---|---|
| $f(4,2)=18615$ | [Lean 4](https://github.com/Gruznov/zimin-f42/blob/v2.5/lean/Zimin/Main.lean); [independent kernel check](https://github.com/Gruznov/zimin-f42/blob/v2.5/lean/INDEPENDENT_CHECK.md) | [Verification kit](https://github.com/Gruznov/zimin-f42/blob/v2.5/kit/README.md) | [Manuscript (PDF)](https://github.com/Gruznov/zimin-f42/releases/download/v2.5/zimin-f42-v2.5.pdf) | [v2.5](https://github.com/Gruznov/zimin-f42/releases/tag/v2.5) |

## Binary words avoiding the fourth Zimin pattern

Every binary word of length 18615 contains an instance of $Z_4$, and there is a binary word of length 18614 that avoids it.

The accompanying paper is *Binary words avoiding the fourth Zimin pattern: the exact threshold f(4,2) = 18615*. It has been submitted to arXiv; the public arXiv reference will be added after announcement.

The [released package](https://github.com/Gruznov/zimin-f42/releases/tag/v2.5) contains the manuscript, the extremal word, verification programs and the complete Lean development.

- **Read the result:** the [reader brief](https://github.com/Gruznov/zimin-f42/blob/v2.5/paper/READER_BRIEF.md) introduces the theorem and its proof.
- **Check the computations:** the [verification-kit instructions](https://github.com/Gruznov/zimin-f42/blob/v2.5/kit/README.md) describe the checks and how to run them.
- **Check the formal proof:** the [Lean instructions](https://github.com/Gruznov/zimin-f42/blob/v2.5/lean/README.md) describe the build and verification procedure. The released formal theorem was checked by Lean and independently by [nanoda](https://github.com/Gruznov/zimin-f42/blob/v2.5/lean/INDEPENDENT_CHECK.md), a Lean kernel implementation written in Rust.

## Citation and licences

Please cite the paper or the specific release used. The result package provides [citation metadata](https://github.com/Gruznov/zimin-f42/blob/v2.5/CITATION.cff).

The text of this README is copyright 2026 Mikhail Gruznov and is licensed under [Creative Commons Attribution 4.0 International (CC BY 4.0)](https://creativecommons.org/licenses/by/4.0/).

Linked materials carry their own licences. For the $f(4,2)$ package, programs and the Lean development use Apache-2.0, while the paper and data use CC BY 4.0; see its [licensing information](https://github.com/Gruznov/zimin-f42/blob/v2.5/LICENSES.md).

## Use of AI systems

This research project makes extensive use of large language models in mathematical research, programming, formalization and manuscript preparation. Details of their roles are documented in the corresponding papers and accompanying materials.
