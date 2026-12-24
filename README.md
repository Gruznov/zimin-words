# Zimin words

Research by Mikhail Gruznov on Zimin patterns and their unavoidability thresholds.

This repository brings together papers, reproducible computations and formal proofs. The table below lists released results and links to the corresponding versioned materials.

## Notation

The Zimin patterns are defined by
$Z_1=x_1$ and $Z_{n+1}=Z_nx_{n+1}Z_n$.

A word contains $Z_n$ if one of its contiguous factors is obtained from $Z_n$ by substituting nonempty words for the variables. Different variables may have the same image.

For positive integers $n$ and $q$, we write $f(n,q)$ for the least integer $N$ such that every word of length $N$ over a fixed alphabet of $q$ letters contains $Z_n$. A word need not use every letter of the alphabet.

## Released results

| Exact value | Formal proof | Reproducible checks | Preprint / Paper | Release |
|---|---|---|---|---|
| $f(4,2)=18615$ | [Lean 4](https://github.com/Gruznov/zimin-f42/blob/v2.5/lean/Zimin/Main.lean) · [independent kernel check](https://github.com/Gruznov/zimin-f42/blob/v2.5/lean/INDEPENDENT_CHECK.md) | [Verification kit](https://github.com/Gruznov/zimin-f42/blob/v2.5/kit/README.md) | [arXiv:2612.15624](https://arxiv.org/abs/2612.15624) · [PDF](https://arxiv.org/pdf/2612.15624) | [v2.5](https://github.com/Gruznov/zimin-f42/releases/tag/v2.5) |
| $f(3,3)=151$ | [Lean 4](https://github.com/Gruznov/zimin-words/blob/f33-v1.0/f33/lean/ZiminF33/Exact.lean) · [independent kernel check](https://github.com/Gruznov/zimin-words/blob/f33-v1.0/f33/verification/RESULTS.md) | [Verification instructions](https://github.com/Gruznov/zimin-words/blob/f33-v1.0/f33/verification/README.md) | — | [f33-v1.0](https://github.com/Gruznov/zimin-words/releases/tag/f33-v1.0) |
| $f(3,4)=1099$ | [Lean 4](https://github.com/Gruznov/zimin-words/blob/f34-v1.0/f34/lean/ZiminF34/Exact.lean) · [independent kernel check](https://github.com/Gruznov/zimin-words/blob/f34-v1.0/f34/verification/RESULTS.md) | [Verification instructions](https://github.com/Gruznov/zimin-words/blob/f34-v1.0/f34/verification/README.md) | — | [f34-v1.0](https://github.com/Gruznov/zimin-words/releases/tag/f34-v1.0) |
| $f(3,5)=10631$ | [Lean 4](https://github.com/Gruznov/zimin-words/blob/f35-v1.0/f35/lean/ZiminF35/Exact.lean) · [independent kernel check](https://github.com/Gruznov/zimin-words/blob/f35-v1.0/f35/verification/RESULTS.md) | [Verification instructions](https://github.com/Gruznov/zimin-words/blob/f35-v1.0/f35/verification/README.md) | — | [f35-v1.0](https://github.com/Gruznov/zimin-words/releases/tag/f35-v1.0) |
| $f(3,6)=125275$ | [Lean 4](https://github.com/Gruznov/zimin-words/blob/f36-v1.0/f36/lean/ZiminF36/Exact.lean) · [independent kernel check](https://github.com/Gruznov/zimin-words/blob/f36-v1.0/f36/verification/RESULTS.md) | [Verification instructions](https://github.com/Gruznov/zimin-words/blob/f36-v1.0/f36/verification/README.md) | — | [f36-v1.0](https://github.com/Gruznov/zimin-words/releases/tag/f36-v1.0) |
| $f(3,7)=1735693$ | [Lean 4](https://github.com/Gruznov/zimin-words/blob/f37-v1.0/f37/lean/ZiminF37/Exact.lean) · [independent kernel check](https://github.com/Gruznov/zimin-words/blob/f37-v1.0/f37/verification/RESULTS.md) | [Verification instructions](https://github.com/Gruznov/zimin-words/blob/f37-v1.0/f37/verification/README.md) | — | [f37-v1.0](https://github.com/Gruznov/zimin-words/releases/tag/f37-v1.0) |
| $f(3,8)=27595657$ | [Lean 4](https://github.com/Gruznov/zimin-words/blob/f38-v1.0/f38/lean/ZiminF38/Exact.lean) · [independent kernel check](https://github.com/Gruznov/zimin-words/blob/f38-v1.0/f38/verification/RESULTS.md) | [Verification instructions](https://github.com/Gruznov/zimin-words/blob/f38-v1.0/f38/verification/README.md) | — | [f38-v1.0](https://github.com/Gruznov/zimin-words/releases/tag/f38-v1.0) |

The formal proofs of the exact thresholds for the third Zimin pattern are released independently of the preparation and publication of the corresponding research papers.

## Binary words avoiding the fourth Zimin pattern

Every binary word of length 18615 contains an instance of $Z_4$, and there is a binary word of length 18614 that avoids it.

**Preprint** · Mikhail Gruznov (2026). *Binary words avoiding the fourth Zimin pattern: the exact threshold $f(4,2)=18615$.* [arXiv:2612.15624](https://arxiv.org/abs/2612.15624) [math.CO] · [PDF](https://arxiv.org/pdf/2612.15624) · [DOI](https://doi.org/10.48550/arXiv.2612.15624)

The [released package](https://github.com/Gruznov/zimin-f42/releases/tag/v2.5) contains the [manuscript PDF](https://github.com/Gruznov/zimin-f42/releases/download/v2.5/zimin-f42-v2.5.pdf), the extremal word, verification programs and the complete Lean development.

- **Read the result:** the [reader brief](https://github.com/Gruznov/zimin-f42/blob/v2.5/paper/READER_BRIEF.md) introduces the theorem and its proof.
- **Check the computations:** the [verification-kit instructions](https://github.com/Gruznov/zimin-f42/blob/v2.5/kit/README.md) describe the checks and how to run them.
- **Check the formal proof:** the [Lean instructions](https://github.com/Gruznov/zimin-f42/blob/v2.5/lean/README.md) describe the build and verification procedure. The released formal theorem was checked by Lean and independently by [nanoda](https://github.com/Gruznov/zimin-f42/blob/v2.5/lean/INDEPENDENT_CHECK.md), a Lean kernel implementation written in Rust.

## The exact ternary threshold for the third Zimin pattern

Every word of length 151 over a fixed three-letter alphabet contains an instance of $Z_3$, and there is a word of length 150 that avoids it. Thus $f(3,3)=151$.

The [released proof package](https://github.com/Gruznov/zimin-words/releases/tag/f33-v1.0) contains the Lean formalization, the avoiding word, the upper-bound certificate and the tools needed to reproduce the checks. The formal theorem was checked by Lean and independently by the Rust kernel nanoda. See the [proof guide](https://github.com/Gruznov/zimin-words/blob/f33-v1.0/f33/PROOF.md) and [verification results](https://github.com/Gruznov/zimin-words/blob/f33-v1.0/f33/verification/RESULTS.md).

## The exact four-letter threshold for the third Zimin pattern

Every word of length 1099 over a fixed four-letter alphabet has a contiguous factor that is a nonerasing instance of the third Zimin pattern. An explicit word of length 1098 avoids the pattern. Thus $f(3,4)=1099$.

The upper-bound proof starts with a length bound of 1108. It represents the possible attachments at the ends of chains by edges in two copies of the complete graph $K_4$. The resulting count reduces the bound by ten, to 1098, exactly the length of the witness. [Proof guide](https://github.com/Gruznov/zimin-words/blob/f34-v1.0/f34/PROOF.md) · [Lean theorems](https://github.com/Gruznov/zimin-words/blob/f34-v1.0/f34/lean/ZiminF34/Exact.lean)

The [proof package](https://github.com/Gruznov/zimin-words/releases/tag/f34-v1.0) includes the witness and the scripts for fresh Lean replay and independent verification by the Rust kernel nanoda. [Verification results](https://github.com/Gruznov/zimin-words/blob/f34-v1.0/f34/verification/RESULTS.md)

## The exact five-letter threshold for the third Zimin pattern

On a fixed five-letter alphabet, every word of length at least 10631 contains a contiguous nonerasing instance of $Z_3$. An explicit word of length 10630 and its prefixes give counterexamples at every smaller length.

The upper bound compares an arbitrary avoiding word with its reverse. Matching each rank-three order with its reverse bounds their combined payment by 220. Summing over the 30 orders yields the joint budget of 6600 and the length bound of 10630. [Proof guide](https://github.com/Gruznov/zimin-words/blob/f35-v1.0/f35/PROOF.md) · [Lean theorems](https://github.com/Gruznov/zimin-words/blob/f35-v1.0/f35/lean/ZiminF35/Exact.lean)

The proof package includes the literal witness, the full formal proof and scripts for fresh Lean replay, independent Rust kernel checking and comparison with an isolated statement reference. [Release](https://github.com/Gruznov/zimin-words/releases/tag/f35-v1.0) · [Verification results](https://github.com/Gruznov/zimin-words/blob/f35-v1.0/f35/verification/RESULTS.md)

## The exact six-letter threshold for the third Zimin pattern

On a fixed six-letter alphabet, every word of length at least 125275 contains a contiguous nonerasing instance of $Z_3$. An explicit word of length 125274 and its prefixes avoid the pattern at every smaller length.

The proof bounds the sum of the rank-four payments for an avoiding word and its reverse by 78336. Combining the two length balances gives $2|w| \le 250548$. [Proof guide](https://github.com/Gruznov/zimin-words/blob/f36-v1.0/f36/PROOF.md) · [Lean theorems](https://github.com/Gruznov/zimin-words/blob/f36-v1.0/f36/lean/ZiminF36/Exact.lean)

The proof package includes the literal witness and scripts for fresh Lean replay, independent Rust kernel checks and comparison with an isolated statement reference. [Release](https://github.com/Gruznov/zimin-words/releases/tag/f36-v1.0) · [Verification report](https://github.com/Gruznov/zimin-words/blob/f36-v1.0/f36/verification/RESULTS.md)

## The exact seven-letter threshold for the third Zimin pattern

On a fixed seven-letter alphabet, every word of length at least 1735693 contains a contiguous factor $ABACABA$ for some nonempty words $A,B,C$. The [witness of length 1735692](https://github.com/Gruznov/zimin-words/blob/f37-v1.0/f37/witness.txt) and all its prefixes avoid the pattern.

The proof pairs an avoiding word with its reverse. A 26-letter example shows why the rank-five estimate needs different allowances for different patterns of run lengths. A table of 32 values bounds the combined rank-five contribution by 1068480, giving $2|w| \le 3471384$. [Proof guide](https://github.com/Gruznov/zimin-words/blob/f37-v1.0/f37/PROOF.md) · [Lean theorems](https://github.com/Gruznov/zimin-words/blob/f37-v1.0/f37/lean/ZiminF37/Exact.lean)

The proof package includes verification programs for the witness, the upper bound, fresh Lean replay and two checks with the independent Rust kernel nanoda. [Release](https://github.com/Gruznov/zimin-words/releases/tag/f37-v1.0) · [Verification report](https://github.com/Gruznov/zimin-words/blob/f37-v1.0/f37/verification/RESULTS.md)

## The exact eight-letter threshold for the third Zimin pattern

On a fixed eight-letter alphabet, every word of length at least 27595657 contains a contiguous factor $ABACABA$ for some nonempty words $A,B,C$. The [example of length 27595656](https://github.com/Gruznov/zimin-words/blob/f38-v1.0/f38/witness.txt) and all its prefixes avoid the pattern.

The lower bound uses 56 permutations of the alphabet to expand a compressed certificate. The upper bound groups returns into chains and uses a table of 64 premiums to obtain $3|w| \le 82786968$ for every avoiding word $w$. [Proof guide](https://github.com/Gruznov/zimin-words/blob/f38-v1.0/f38/PROOF.md) · [Lean theorems](https://github.com/Gruznov/zimin-words/blob/f38-v1.0/f38/lean/ZiminF38/Exact.lean)

Lean proves the existence of a longest avoiding word. A separate program checks the supplied example directly. [Release](https://github.com/Gruznov/zimin-words/releases/tag/f38-v1.0) · [Verification report](https://github.com/Gruznov/zimin-words/blob/f38-v1.0/f38/verification/RESULTS.md)

## Citation and licences

Please cite the relevant paper or a specific release when referring to a result or using its accompanying materials.

The text of this README is licensed under [Creative Commons Attribution 4.0 International (CC BY 4.0)](https://creativecommons.org/licenses/by/4.0/).

Papers, code, formal proofs and data may carry different licences. Please refer to the licensing information accompanying each work or release.

## Use of AI systems

This research project makes extensive use of large language models in mathematical research, programming, formalization and manuscript preparation. Details of their roles are documented in the corresponding papers and accompanying materials.
