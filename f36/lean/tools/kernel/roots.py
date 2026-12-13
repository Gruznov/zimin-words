"""Names are fixed separately from the module exported by the proof author."""
PREFIX = "ZiminF36."
def fq(names):
    return [PREFIX + name for name in names.split()]

PLAN = fq("""witness_spelling witness_length witness_free lower_bound lower_bound_morphic
             free_prefix upper_bound unavoidableAt_iff_morphic unavoidableAt_iff
             morphicUnavoidableAt_iff f_3_6 f_3_6_morphic""")
CURRENT = fq("""witness_spelling witness_length unavoidableAt_iff_morphic
                contains_iff_explicit morphic_iff_explicit free_of_covered literal_canonical
                Controls.empty_free Controls.six_a_free Controls.seven_a_morphic
                Controls.abaaba_touching Controls.abacaba_separated Controls.abcabdabcab_morphic
                Controls.alphabet_encoding pilot0 pilot1 pilot3 pilot96 pilot244 pilotAdjacent
                seamAnchor firstBlock_some_append coveredStarts_of_strict coveredStarts_compose covered_of_starts
                boundary501 boundary512 badAnchor501 truncated501 longBlock1718""")
DEFINITIONS = fq("""OccursAt Factor zimin MorphicInstance Instance Contains Free Letter
                    UnavoidableAt MorphicUnavoidableAt encodeLetter through firstBlock covered
                    unpackLetters unpackChars PackedTree.word PackedTree.chars PackedTree.count
                    PackedTree.canonical coveredStarts strictStarts seamBlock longBlock badAnchor""")
DATA = set(fq("source witness literalTree anchor"))
