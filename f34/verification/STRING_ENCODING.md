# String literals in the independent kernel check

This package pins Lean 4.19.0 and nanoda revision `0da9f98feadd3a0a2ef4b3dbcf52a298a6fef929`. Their direct string-literal reduction rules use different constructor names. Lean 4.19 uses `String.mk`; this nanoda revision looks up `String.ofList`.

The original export of the accepted proof contains 39 distinct literal expressions. The pinned nanoda rejected a reduction used by the witness spelling proof. A one-character control isolates the same issue: Lean proves `("a" : String).data = ['a']` by reflexivity, whereas nanoda accepts the export when the string is written as `String.mk ['a']`.

## The conversion

The compatibility pass writes each literal exactly as Lean 4.19's kernel does. It decodes the literal into Unicode scalar values, constructs a list with `List.nil`, `List.cons` and `Char.ofNat`, and applies `String.mk`. These declarations are already included by the stock exporter. The checker executable and its strict axiom policy remain unchanged.

- [Lean 4.19 literal expansion](https://github.com/leanprover/lean4/blob/6caaee842e9495688c1567e78c0e68dbb96942aa/src/kernel/inductive.cpp#L1195)
- [Lean 4.19 definitional equality](https://github.com/leanprover/lean4/blob/6caaee842e9495688c1567e78c0e68dbb96942aa/src/kernel/type_checker.cpp#L1041)
- [Exporter dependencies for literals](https://github.com/leanprover/lean4export/blob/bae5a4a9c1cddec1fd97a82907cb5be9da884b2d/Export.lean#L220)
- [Pinned nanoda string handling](https://github.com/ammkrn/nanoda_lib/blob/0da9f98feadd3a0a2ef4b3dbcf52a298a6fef929/src/expr.rs#L606)

## Separate checks of preservation

A separately implemented structural verifier reads both exports without using the converter's expression map. It resolves expression references and compares the ordered declaration streams: names, universe parameters, types, bodies, binder fields, recursor rules and safety fields. On the original side, it assigns a literal the structural fingerprint of its Lean 4.19 constructor expansion. The target side must contain no string-literal expressions.

In the accepted source verification, all 8019 declaration groups matched, all 8616 declarations were retained, and the 39 literal expressions became zero. The controls covered ASCII, the empty string and two non-ASCII scalars. A single-character substitution was rejected. nanoda then checked the complete constructor-form proof, and a separate semantic comparison checked that same stream against the frozen result reference and Lean's initial declarations.

The verification report lists the SHA-256 digests of the original export and the constructor-form stream passed to nanoda. It also records the expected failure on the original literal form. [Verification results](RESULTS.md)

## Scope

The compatibility argument is for the pinned Lean version and standard export format 3.1 without `export-mdata`. It is not a claim about arbitrary future export formats or other Lean versions. The conversion and structural checker are part of the verification boundary; they do not justify substituting unrelated declarations or weakening the permitted-axiom policy.
