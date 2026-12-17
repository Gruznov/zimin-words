"""Names are fixed separately from the module exported by the proof author."""
PREFIX = "ZiminF37."
def fq(names):
    return [PREFIX + name for name in names.split()]

PLAN = fq("""witness_spelling witness_length witness_free lower_bound lower_bound_morphic
             free_prefix upper_bound unavoidableAt_iff_morphic unavoidableAt_iff
             morphicUnavoidableAt_iff f_3_7 f_3_7_morphic""")
CURRENT = fq("""witness_spelling witness_length unavoidableAt_iff_morphic
                contains_iff_explicit morphic_iff_explicit free_of_covered literal_canonical
                Controls.empty_free Controls.six_a_free Controls.seven_a_morphic
                Controls.abaaba_touching Controls.abacaba_separated Controls.abcabdabcab_morphic
                Controls.alphabet_encoding instance_iff_morphic contains_three_iff
                pilot0 pilot1 pilot14 pilot2789 pilot3389 pilotAdjacent
                seamAnchor firstBlock_some_append coveredStarts_of_strict coveredStarts_compose covered_of_starts
                boundary508 boundary518 badAnchor508 truncated508 longBlock7381 spill1428479
                touch1735175 rightEdge gapRejected noMoreReturns""")
DEFINITIONS = fq("""OccursAt Factor zimin MorphicInstance Instance Contains Free Letter
                    UnavoidableAt MorphicUnavoidableAt encodeLetter through firstBlock covered
                    unpackLetters unpackChars PackedTree.word PackedTree.chars PackedTree.count
                    PackedTree.canonical coveredStarts strictStarts seamBlock longBlock spillBlock
                    touchBlock badAnchor AnchorPages.pageAt AnchorPages.get lookupAnchor anchor""")
DATA = set(fq("source witness literalTree seeds positions"))
