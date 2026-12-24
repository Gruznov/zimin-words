# Why the threshold is 27595657

Let $M=27\,595\,656$. We need an avoiding word of length $M$ and a proof that no avoiding word is longer. The two parts share the [definition of an occurrence](lean/ZiminF38/Words.lean). The upper bound applies to an arbitrary word over eight letters.

## A test for avoidance

Call a factor a *return* if it starts and ends with the same letter and has at least one letter between them. A return is minimal if it contains no shorter return.

An occurrence of the third Zimin pattern consists of two identical copies of $ABA$ with a nonempty gap $C$. The first letters of the two copies of $A$ in the first $ABA$ bound a return. Shrink that return to a minimal one. The second $ABA$ has an identical minimal return at the same offset, still separated from the first by a nonempty gap.

Conversely, two identical minimal returns separated by at least one letter give an occurrence. Take their common endpoint letter as $A$, the interior of a return as $B$ and the intervening word as $C$. This proves the [separation criterion](lean/ZiminF38/Separation.lean).

The gap matters. The two copies of `aba` in `abaaba` touch. They supply no nonempty middle word. In `abacaba` the letter `c` separates them.

## Building a long avoiding word

The [lower-bound theorem](lean/ZiminF38/L1.lean) accepts a certificate of local checks, a schedule showing that the pieces can be assembled, and a total weight. Lean proves that these three facts suffice. The generator supplies concrete data for each of them.

### Local checks and renamings

A record describes a starting window of eight runs, a sequence of runs to append and the resulting window. Its weight is the number of letters appended. The [local scanner](lean/Local.lean) finds the minimal returns ending in the appended part and records their starting positions in letters. A return can start in the preceding window, so the scan covers returns that cross a join.

The main part uses 31440 records. Each stands for 56 copies under permutations of the alphabet. These are the maps $x\mapsto ax+b$ on the field with eight elements, with $a\ne0$. Given two distinct letters, exactly one such map sends them to 0 and 1 in that order. This gives a common spelling for comparing returns up to a change of letters.

The other 20656 records are used once. The proof checks their exact spellings against one another and their normalized spellings against the main part. In total the expansion uses

$$
56\cdot 31\,440+20\,656=1\,781\,296
$$

records. The proof checks the behavior of the renamings once, so it can certify the 56 images without scanning them all again.

### Pages, joins and the final cut

[The page generator](lean/l2/pages.py) packs the 52096 records into 3151 pages. Each record occupies 19 bytes. The [page theorem](lean/ZiminF38/Packet.lean) combines the packed check with a guard tied to the reference scanner. It preserves the actual list of decoded records and the sets of return labels. The record number alone would lose information about the rest of the packed page.

[The schedule generator](lean/l2/chains.py) supplies the joins. The main paths meet at specified windows, and 757 additional closed walks attach at 752 positions. Five positions take two walks each. Retaining those multiplicities matters for the length. The main part contributes 27292160 letters and the added walks contribute 303336.

[The end of the word](lean/ZiminF38/Tail.lean) requires separate treatment because it contains constant triples. Start with a 16-letter window, follow the assembled path back to that window and append 144 more letters. The returning copy of the window is already counted in the path. The [soundness theorem](lean/ZiminF38/Sound.lean) gives

$$
16+27\,292\,160+303\,336+144=27\,595\,656.
$$

This proves existence. For the [ASCII example](witness.txt) a separate traversal of the certified records gave one concrete spelling. The [direct checker](verification/witness.py) scans its letters from left to right. At each right endpoint it finds the latest equal letter at distance at least two. A minimal return ends there precisely when this left endpoint is strictly later than every earlier candidate. For each distinct return the checker keeps its earliest occurrence. That occurrence leaves the largest possible gap to a later copy, so it suffices to compare each later copy with the first.

## Bounding every avoiding word

### Cutting long runs

A run is a maximal block of identical letters. A run of length seven contains the pattern with all three images equal to one letter. Two different runs of the same letter, each of length at least three, also give the pattern by using a constant triple in each run. Hence an avoiding word has at most eight runs of length three or more, each of length at most six.

[Cut](lean/ZiminF38/L3/Cut.lean) each such run after its first two letters and retain at most two letters on the other side. Even if no letter is removed, keep the cut. The result has at most nine pieces and omits at most sixteen letters. Every run in a piece has length one or two.

### A potential measured in thirds

Scan each piece in run order. Keep the longest suffix whose run letters are distinct. When a new run repeats a letter in the suffix, the scan records a return. Its label starts at the last letter of the earlier run and ends at the first letter of the new one. Its rank $r$ is the number of internal runs, from 1 to 7.

For the current suffix with run lengths $v_1,\ldots,v_k$, the [potential](lean/ZiminF38/L4/Profiles.lean) is

$$
D(v)=6\min(k,4)+3\sum_{j=5}^{k}v_j+v_4-v_5.
$$

Only in the correction $v_4-v_5$ do missing entries count as two. A step appending a run of length $t$ has cost $3t+D(\mathrm{before})-D(\mathrm{after})$. Steps without a return have nonpositive cost. On summation the intermediate potentials cancel. Each final potential is at most 48, and each omitted letter costs three units.

Let $P_r$ be the sum of the actual costs at returns of rank $r$. The [balance identity](lean/ZiminF38/L4/Balance.lean) retains all the unused allowances as a nonnegative quantity $H(w)$. The constant is $9\cdot48+3\cdot16=480$.

$$
3|w|+H(w)=480+\sum_{r=1}^7 P_r,\qquad H(w)\ge0.
$$

### Counting each label once

A chain is a maximal sequence of adjacent scan steps in one piece, each returning at the same positive rank. A step without a return breaks the chain. For example, in `abacdc` the rank-one returns `aba` and `cdc` belong to different chains.

In an avoiding word, a label occurs at most twice. If it occurs twice, both visits are in the same chain. These are consequences of avoidance proved in the [scan and chain analysis](lean/ZiminF38/L3/Final.lean). Thus a bound paid once per distinct label in a chain also works when summed over all chains of that rank.

[Six row estimates](lean/ZiminF38/L5/Rows.lean) give the following bounds in thirds of a letter.

| Rank | 1 | 2 | 3 | 4 | 5 | 7 |
|---|---:|---:|---:|---:|---:|---:|
| Bound | 4536 | 44352 | 342720 | 2042880 | 8709120 | 46448640 |

Including 480 gives $3|w|+H(w)\le 57\,592\,728+P_6$.

### Why rank six needs a separate estimate

Write $e_1,\ldots,e_6$ for the ordered internal run lengths of a label. Put $B=e_2+e_3+e_4$, $C=e_3+e_4+e_5$ and $\beta=B+C$. The first return in a chain costs at most $\beta$ and each later return costs at most $C$ for its label. Shifting the window by one run makes the next $B$ equal to the current $C$. If the visits are $m_1,\ldots,m_s$, [telescoping](lean/ZiminF38/L6/Ends.lean) bounds the chain payment $P$ by

$$
2P\le\sum_{i=1}^{s}\beta(m_i)+B(m_1)+C(m_s).
$$

The [table](lean/ZiminF38/L6/Table.lean) assigns a premium $G$ to each of the 64 ordered six-tuples of ones and twos. Each premium is at least 7. To see how these premiums work, multiply the last inequality by seven. The two endpoint terms then cost at most $7\cdot12=84$. Each label can be visited at most twice. Budgeting $14\beta$ per distinct label therefore covers its visits and leaves $7\beta\ge42$ unused for any label visited only once.

- **No repeats.** The first visit costs at most $\beta$ and every later visit costs at most $C\le\beta$. The base prices alone suffice.
- **Both single and double visits.** [Any repeat forces at least seven distinct labels](lean/ZiminF38/L5/Repeats.lean). Their premiums and the saving from a single visit provide at least $7\cdot7+42=91$.
- **Every label visited twice.** The [pairing argument](lean/ZiminF38/L6/Pairs.lean) gives either 14 visits or at least 28. In the latter case there are at least 14 distinct labels, so the premiums provide at least $14\cdot7=98$.

The critical case has 14 visits and just seven labels. Here the order of the lengths matters. Place seven run lengths around a circle. Omit one and read the other six in order, starting just after the omitted entry. This selects a premium. Sum those premiums over the seven omissions. The [finite check](lean/ZiminF38/L6/Cover.lean) proves that the sum is at least 14 times any consecutive triple sum on the circle. It checks all 128 profiles and seven starting positions. The [window argument](lean/ZiminF38/L6/Windows.lean) relates these profiles to the actual endpoint triples. It uses periodicity on the interval forced by the repeated label, without assuming periodic widths along an arbitrary continuation of a chain.

For the set $U$ of distinct labels in any rank-six chain, [the resulting bound](lean/ZiminF38/L6/Final.lean) is

$$
14P\le\sum_{m\in U}\bigl(14\beta(m)+G(m)\bigr).
$$

There are $8!=40320$ ordered choices of seven distinct letters from eight and 64 profiles per choice. Across the profiles the base prices sum to 576 and the premiums sum to 684. All budgets are nonnegative. [Summing over the legal labels](lean/ZiminF38/L7/Totals.lean) therefore gives

$$
14P_6\le 40\,320(14\cdot576+684)=352\,719\,360.
$$

Divide by 14 after summing. The resulting bound is $P_6\le25\,194\,240$. The [upper-bound theorem](lean/ZiminF38/L7/Final.lean) now gives

$$
3|w|\le 57\,592\,728+25\,194\,240=82\,786\,968,
\qquad |w|\le27\,595\,656.
$$

## The least unavoidable length

Every prefix of an avoiding word avoids the pattern. The lower bound therefore supplies an avoiding word of every length from zero through $M$. The upper bound excludes every length above $M$. [Exact.lean](lean/ZiminF38/Exact.lean) proves that $M+1=27\,595\,657$ is the least unavoidable length under the recursive, morphic and explicit definitions.
