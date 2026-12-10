# Why the threshold is 1099

Every word of length 1099 over a fixed four-letter alphabet contains a contiguous factor `ABACABA`, with nonempty words substituted for `A`, `B` and `C`. The images may coincide, and the ambient word may use fewer than four letters. An explicit word of length 1098 avoids every such factor. These statements establish $f(3,4)=1099$.

The alphabet in the formalization is `Fin 4`. [Words.lean](lean/ZiminF34/Words.lean) defines contiguous factors, recursive Zimin instances and nonerasing morphisms, and proves that the two descriptions of an instance agree. [Exact.lean](lean/ZiminF34/Exact.lean) contains the final threshold theorems.

## From an arbitrary word to a length budget

The upper proof starts with an arbitrary word $w$ that avoids the third Zimin pattern. It decomposes the word into runs of equal letters, cuts it into suitable pieces, and scans each piece for returns to a letter. The scan records short return patterns and groups their occurrences into maximal chains. The objects in this accounting are constructed from $w$ itself. Lean proves the coverage, multiplicity and disjointness properties needed to count them. [Cut.lean](lean/ZiminF34/L2/Cut.lean) · [Scan.lean](lean/ZiminF34/L2/Scan.lean) · [Structural interface](lean/ZiminF34/L2/Certified.lean)

A potential calculation assigns a budget to the boundary terms and to chains involving two, three or four letters. Summing the local inequalities gives the exact identity

$$
D:=1108-|w|=A+\sum_\tau L_\tau+\sum_\sigma d_\sigma.
$$

All terms on the right are nonnegative integers. The quantity $A$ collects losses in the cut and piece budgets, terminal potentials and scan slack, together with the two-letter-chain budget deficit. The index $\tau$ ranges over the eight oriented cyclic triples, and $L_\tau$ is the unused budget for that triple. The index $\sigma$ ranges over the six oriented cyclic orders of all four letters, and $d_\sigma$ measures missing contributions in that order. Cyclic rotations identify the same order; reversing it generally gives a different order.

The initial budget is $8+40+132+352+576=1108$. It already proves $|w|\le1108$. To obtain the exact upper bound, the rest of the proof shows that at least ten units of this budget must be lost. The identity and all sign information are proved over integers, so the subsequent subtraction does not use truncated natural-number arithmetic. [Potential.lean](lean/ZiminF34/L3/Potential.lean) · [ChainCosts.lean](lean/ZiminF34/L3/ChainCosts.lean) · [Balance.lean](lean/ZiminF34/L3/Balance.lean)

## Short ends and the cost of receiving them

Each chain involving all four letters has two distinguished ends. An end is called short when its marked run has length one. Its neighbouring step either pays for it locally or attaches it to a chain involving three letters. The formalization records the actual address of every end, proves the necessary injections, and keeps the entry and exit of a chain distinct even when their letters coincide.

Let $E$ count local short ends. Their total satisfies $E\le A$. For a cyclic triple $\tau$, let $H_\tau$ count attached short ends received by that triple. The key capacity facts are

$$
L_\tau=0\Longrightarrow H_\tau=0,
\qquad
L_\tau=1\Longrightarrow H_\tau\le2.
$$

The finite part of this argument classifies small residual configurations of three-letter chains. Lean proves that its classification covers the relevant chains, checks the finite cases, and transfers the resulting bounds back to the real endpoints in $w$. [Finite classification](lean/ZiminF34/L4/Catalogue.lean) · [Transfer.lean](lean/ZiminF34/L4/Transfer.lean) · [Receiving capacity](lean/ZiminF34/L5/Capacity.lean) · [Short-end interface](lean/ZiminF34/L5/Certified.lean)

## Opposite pairs give twelve demands

For each four-letter cyclic order $\sigma$, split its letters into the two pairs of opposite letters. For one of its pairs $P$, let $s_{\sigma,P}$ count the short ends of chains with order $\sigma$ whose marked letter belongs to $P$. The index is the tagged pair $(\sigma,P)$: the same unordered letter pair in a different cyclic order is a different demand. Give each demand at most two credits, and define the missing credit by

$$
b_\sigma=4-\sum_{P\text{ opposite in }\sigma}\min(2,s_{\sigma,P}).
$$

Lean proves $b_\sigma\le2d_\sigma$. When $d_\sigma=0$, a parity argument for the fully repeated blocks supplies at least two short ends to each opposite pair. When $d_\sigma=1$, the exceptional chain containing the unique label counted only once by the scan has two short ends, giving at least two credits. For $d_\sigma\ge2$, the elementary bound $b_\sigma\le4$ suffices. [Parity.lean](lean/ZiminF34/L5/Parity.lean) · [Singleton.lean](lean/ZiminF34/L5/Singleton.lean) · [Opposite.lean](lean/ZiminF34/L5/Opposite.lean)

The six orders and their two opposite pairs give twelve demands. An attached end marked by a letter $u$ is received by the cyclic triple obtained by deleting the letter opposite $u$. Each demand therefore has two possible receiving triples. Regard the demand as an edge between them.

Writing the four letters as $a,b,c,d$, the twelve edges form two disjoint complete graphs on four vertices:

$$
\{abd,acb,adc,bcd\},\qquad
\{abc,acd,adb,bdc\}.
$$

Lean checks this identification against the actual endpoint definitions, including coverage, distinctness of the twelve edges, and degree three at every vertex. [Incidence.lean](lean/ZiminF34/L6/Incidence.lean)

## Each complete graph limits the available credit

For one copy of $K_4$, let $h_e$ count the attached ends assigned to edge $e$, at either of its endpoints. Sum these contributions before clipping: $q_e=\min(2,h_e)$. Let $Q=\sum_e q_e$ and $L$ be the sum of the four vertex losses. The graph lemma proves

$$
Q\le2+2L.
$$

Here is the argument used in the formal proof. Let $S$ contain vertices whose loss is at least two. Every edge touching $S$ contributes at most two. All other contributions come from vertices of loss zero or one, which together can receive at most twice their total loss. For every subset of the four vertices,

$$
2\,|\{e:e\cap S\ne\varnothing\}|\le2+4|S|.
$$

Each vertex in $S$ has loss at least two, so $4|S|$ is at most twice their total loss. Adding the two estimates proves the graph lemma. Only the sixteen vertex subsets are finite cases; the losses and endpoint counts are unrestricted. [Credits.lean](lean/ZiminF34/L6/Credits.lean)

The formal transfer preserves the exact row and column sums of the endpoint counts. Adding the bounds for the two components yields

$$
\sum_e q_e\le4+2\sum_\tau L_\tau.
$$

Before removing the $E$ local ends, the total credit was $24-\sum_\sigma b_\sigma$. Removing one end reduces a clipped count by at most one. Consequently,

$$
24-2\sum_\sigma d_\sigma-E
\le\sum_e q_e
\le4+2\sum_\tau L_\tau.
$$

Together with $E\le A$ and $A\ge0$, this gives

$$
20\le A+2\sum_\tau L_\tau+2\sum_\sigma d_\sigma
\le2D.
$$

Thus $D\ge10$ and $|w|\le1098$. [Physical.lean](lean/ZiminF34/L6/Physical.lean) · [Final balance](lean/ZiminF34/L6/Balance.lean)

## A word attaining the bound

The [witness](lean/ZiminF34/word1098.txt) supplies exactly 1098 ASCII letters. Lean proves its decoded length and that re-encoding the decoded word recovers the entire source.

For the avoidance check, every forbidden occurrence contains a factor `xBxCxBx`, with `x` a single letter and nonempty words `B` and `C`. At each position, the checker selects the shortest prefix of the form `xBx`. A function assigns the selected block $b$ an interval $[p,p+|b|]$ that must contain every selected start. A forbidden pair would select the same block at starts farther than $|b|$ apart, which cannot pass this interval test.

Lean proves the soundness of the interval criterion for every choice of the assigning function. It then checks a concrete table generated from the witness. The table generator and its choice of endpoints are not mathematical assumptions. [Normal.lean](lean/ZiminF34/Normal.lean) · [Cover.lean](lean/ZiminF34/Cover.lean) · [Anchors.lean](lean/ZiminF34/Anchors.lean) · [Witness.lean](lean/ZiminF34/Witness.lean)

Avoidance passes to prefixes. The witness therefore supplies a counterexample of every length from 0 to 1098. In [Exact.lean](lean/ZiminF34/Exact.lean), `unavoidableAt_iff` combines these prefixes with the universal upper bound, while `f_3_4` and `f_3_4_morphic` express the least threshold in the recursive and morphic formulations.

## What the checks establish

The proof uses only `propext`, `Classical.choice` and `Quot.sound`. Fresh replay checks the declarations with Lean's own kernel. The independent Rust kernel nanoda checks the exported dependency closure, and a separate comparison checks the statements and definitions against a frozen semantic reference.

For the pinned Lean and nanoda versions, string literals in the export are expanded to Lean 4.19 constructors. A separate structural check verifies this representation change throughout all declaration types and bodies before nanoda checks the resulting stream. The kernel implementations, exporter, constructor conversion and its separate structural checker, statement comparison, built-in arithmetic and execution environment remain part of the trust assumptions. See the [verification guide](verification/README.md) and [recorded results](verification/RESULTS.md) for the exact scope and commands.
