# Why the seven-letter threshold is 1,735,693

## 1. The problem and the result

How long can a word on seven letters avoid two equal blocks $ABA$ separated by a nonempty gap? Together the blocks and the gap spell $ABACABA$. Each of $A,B,C$ is a nonempty word. They may coincide, and the ambient word can use any subset of the alphabet.

This is the third Zimin pattern, obtained from $Z_1=x_1$ and $Z_{k+1}=Z_kx_{k+1}Z_k$. Call a word **free** if it avoids this pattern. The longest free word has length **1,735,692**, so the threshold is **1,735,693**.

We first bound the length of an arbitrary free word. A 26-letter example explains the key difficulty in counting returns in both directions. We then check a single [word attaining the bound](witness.txt) by a separate argument.

## 2. From words to returns

A **run** is a maximal block of identical letters. No run in a free word reaches length seven, since seven copies of one letter already form the pattern. Two separate runs of length at least three cannot use the same letter. Each would supply a copy of the same triple, with a nonempty gap between the copies.

[Cut](lean/ZiminF37/L3/Cut.lean) each run of length at least three. Keep its first two letters on the left and up to two of the remaining letters on the right, deleting any excess in the middle. Thus a triple splits into two letters and one, while a run of six loses two letters. This yields at most seven cuts, eight pieces and fourteen deleted letters. Every surviving run within a piece has length one or two.

[Scan](lean/ZiminF37/L3/Scan.lean) each piece from left to right, one run at a time. Keep the longest suffix of runs whose letters are all distinct. When the incoming letter already appears in that suffix, record a **return** and drop the earlier occurrence and everything before it from the suffix. The **label** of a return extends from the last letter of the earlier run to the first letter of the incoming run. Its **rank** counts the intervening runs.

In `abccddefa` the final `a` returns to the initial `a`. The five intervening runs are `b`, `cc`, `dd`, `e` and `f`. The label has rank five and internal lengths $(1,2,2,1,1)$. The new suffix starts at `b`. A following `b` would give another rank-five return.

A **chain** is a maximal sequence of consecutive scan steps in one piece that are all returns of the same rank. A label $xBx$ can occur at most twice. Its interior contains no $x$, so two copies must overlap in one letter or touch. A positive gap would give the forbidden pattern. Three copies would leave such a gap between the first and last. The [repeat theorem](lean/ZiminF37/L3/Final.lean) places both returns with a repeated label in the same chain, exactly $r+1$ steps apart at rank $r$. Different chains therefore use disjoint sets of labels.

## 3. Accounting for the length

The scan assigns a [potential](lean/ZiminF37/L4/Potential.lean) to the current suffix. The empty suffix starts at 14. For a suffix with run lengths $v_1,\ldots,v_k$, the potential is

- $16-2k-v_k$ for $1\le k\le4$,
- $8-\sum_{j=4}^k v_j$ for $4\le k\le7$.

The formulas agree at $k=4$. For each new run, add the change in potential to the length of the run. On a return this quantity is its **payment**. On any other step it is nonpositive. For instance, the first run of length $t$ lowers the potential from 14 to $14-t$, so its contribution is zero.

Let $P_r(w)$ sum the payments of rank $r$. When we add the steps, the intermediate potentials cancel. Eight pieces can supply at most $8\cdot14$ in initial potential. Restoring the deleted letters adds at most 14 more. This explains the constant 126 in the [exact balance](lean/ZiminF37/L4/Balance.lean)

$$
|w|+H(w)=126+\sum_{r=1}^6 P_r(w).
$$

The nonnegative loss $H(w)$ collects the unused allowances for pieces and deletions, the final potentials and the losses on steps without a return.

## 4. Bounding five of the six ranks

To form a rank-$r$ label, choose $r+1$ distinct letters in order and one of two lengths for each internal run. This gives $2^r\cdot7!/(6-r)!$ [possible labels](lean/ZiminF37/L4/Marks.lean). Write $a,b,c,\ldots$ for the successive internal lengths. The [payment formulas](lean/ZiminF37/L4/Prices.lean) distinguish the first return in a chain from all later returns.

|Rank|Labels|Later payment|Maximum entry payment|Bound on the total|
|---|---:|---|---|---:|
|1|84|$a$|$10+a$|966|
|2|840|$b$|$6+a+b$|7,560|
|3|6,720|$c$|$2+a+b+c$|43,680|
|4|40,320|$c$|$a+b+c$|181,440|
|5|161,280|$c$|$b+c$|See §§5–7|
|6|322,560|$c$|$c$|967,680|

For ranks one to four, allocate the maximum entry payment once per distinct label. Why does this cover repeats? In the first three ranks, each label other than the first saves at least 10, 7 or 4 respectively on its first appearance. A repeat costs at most two, and a chain with a repeat contains at least $r+1$ distinct labels.

At rank four the allowance for each label other than the first covers two payments because $a+b\ge c$. If the first label repeats, its allowance can fall short by up to $c$. The next two labels have internal lengths $(b,c,d,e)$ and $(c,d,e,f)$. Even if both repeat, their combined surplus is

$$
(b+c-d)+(c+d-e)=b+2c-e\ge c.
$$

This [compensation](lean/ZiminF37/L5/Budgets.lean) makes the first four bounds valid after summing over labels. For [rank six](lean/ZiminF37/L4/RankSix.lean), allow two payments of $c$ per label. Half the labels have $c=1$ and half have $c=2$. Adding the five bounds and 126 gives

$$
|w|+H(w)\le 1201452+P_5(w).
$$

## 5. Why read the word backwards?

At rank five the entry allowance $b+c$ can fall short of two payments of $c$ when $b<c$. Reversing the word preserves freedom and gives another count of exactly the same length. The [chain correspondence](lean/ZiminF37/L6/Correspondence.lean) pairs the returns in reverse order. A cut through a triple can change the lengths of the end fragments, but the five internal lengths of each label reverse exactly.

Write $Q$ for the sum of the payments of a chain and its reverse. Both readings pay the middle length $c$ on each return. The forward entry can add at most $b_1$ and the reverse entry at most $d_N$, where $N$ counts returns in forward order. Thus

$$
Q\le 2\sum_{j=1}^N c_j+b_1+d_N.
$$

Consecutive windows shift by one run. This lets us [redistribute the two bonuses](lean/ZiminF37/L6/Shift.lean) over the chain. We scale the calculation by six to use integer weights. Give each occurrence weight $U=3(2c+b+d)$. Then

$$
6Q\le\sum_{j=1}^N U_j+E,\qquad E=3(b_1+c_1+c_N+d_N)\le24.
$$

Each distinct forward label gets two copies of $U$, since it can occur twice, plus a **premium** $G$ paid once. Any unused copies and the premiums together must cover $E$.

## 6. Why a uniform premium fails

Consider the free word `gabccddefabccddefabccddefg`, or `g` followed by three copies of `abccddef` and a final `g`. Its rank-five chain has twelve returns. The first six labels each occur again six steps later. Both entries earn their full bonus, and $Q=18+18=36$.

|Internal lengths in order|Two copies of $U$|Premium $G$|
|---|---:|---:|
|1 2 2 1 1|42|4|
|2 2 1 1 1|30|3|
|2 1 1 1 1|24|3|
|1 1 1 1 2|24|3|
|1 1 1 2 2|30|7|
|1 1 2 2 1|42|4|
|**Total**|**192**|**24**|

The chain needs $6Q=216$. A premium of three per label gives only $192+18=210$. Lean [checks this example](lean/tests/l7/Refute.lean), including freedom and equality with the chosen table.

The table below spends 120 units across the 32 length types. Sharing them equally gives $120/32=3.75$ per label. These six would receive only 22.5 of the required 24 units. A uniform four would work here but cost 128 units per ordered choice of letters, losing 3,360 letters in the final bound.

## 7. A table for five internal lengths

The [table](lean/ZiminF37/L7/Table.lean) assigns a premium of at least three to each of the 32 types. For a type $(a,b,c,d,e)$, read the first two lengths down the left and the last three across the top. For example, $(1,1,1,2,2)$ receives seven.

|First two / last three|111|112|121|122|211|212|221|222|
|---|---:|---:|---:|---:|---:|---:|---:|---:|
|11|3|3|3|7|3|3|4|4|
|12|3|4|3|5|4|4|4|4|
|21|3|3|4|5|3|3|4|4|
|22|3|4|4|4|3|4|4|4|

One can reconstruct the table by starting every entry at three. Consider all cyclically indexed six-tuples of ones and twos with an odd number of twos and at least one adjacent pair of twos, including across the boundary. There are 24 such tuples. Encode a two at position $i$ by setting bit $i$, starting at bit zero. Omit position zero, except for codes 7, 11, 14, 35 and 41, where the omitted positions are 2, 2, 3, 1 and 1 respectively. Read the next five lengths cyclically and add one to that entry.

This gives $32\cdot3+24=120$. Lean checks the resulting values directly. To see why they suffice, first account for [unused copies](lean/ZiminF37/L7/Reserve.lean).

- With no repeats, each label leaves one unused copy of $U$. The first and last cover their respective end terms. For a single return its one unused copy equals $E$.
- With a repeat there are at least six distinct labels. If any occurs just once, its unused copy supplies at least 12 more units on top of at least 18 in premiums.
- With eight or more distinct labels, the premiums alone supply at least 24.

That leaves [fully doubled chains](lean/ZiminF37/L7/Doubles.lean) with six or seven distinct labels. Repeated labels are six steps apart, so the first six returns must pair with the next six. In a chain of fourteen, the thirteenth return could only pair with the seventh, which already pairs with the first. Thus only twelve returns are possible.

Their overlapping windows repeat with period six. The six windows arise by omitting one coordinate of a cyclic six-tuple of lengths and reading the next five in order. The [end cost](lean/ZiminF37/L7/Star.lean) is six times the sum of two adjacent coordinates. For each of the $2^6=64$ vertices of the six-dimensional cube, Lean [checks all six adjacent pairs](lean/ZiminF37/L7/Vertex.lean). The six premiums cover even the largest such cost.

Over all 32 types, each coordinate averages 1.5. The sum of $2U$ is therefore $32\cdot36=1152$. Adding 120 gives 1272. There are $7! = 5040$ ordered choices of six distinct letters from seven. Since chains share no labels, [summing the budgets](lean/ZiminF37/L7/Final.lean) gives

$$
6\bigl(P_5(w)+P_5(w^{\mathrm{rev}})\bigr)\le5040\cdot1272.
$$

## 8. A word attaining the bound

The search for the [witness](witness.txt) joined blocks into five cycles. Three swaps of successors merged these into two cycles. Opening them gave pieces of lengths 152 and 1,735,442. Six further pieces each consist of seven doubled letters in some order. At each of the seven joins, inserting two letters between matching double runs creates a run of six. The total is

$$
152+1735442+6\cdot14+7\cdot2=1735692.
$$

The proof checks the finished word directly. Write $A=xT$ with first letter $x$. An occurrence of $ABACABA$ starts with $x(TB)x(TC)x(TB)x$. Thus two equal blocks $x(TB)x$ would have a nonempty gap between them.

At each start the [checker](lean/ZiminF37/CheckFree.lean) selects the shortest prefix $xDx$ with nonempty interior, if one exists. The two equal blocks would select the same prefix. Their starts would differ by more than its length. For each of the 1,032,687 distinct selected blocks, a certificate puts all its starts in a closed interval of that length, ruling out this separation. Equality allows two copies to touch.

Lean [checks every start](lean/ZiminF37/Lower/Assembly.lean) in 3,389 groups of 512 and a last group of 524. A check can read across a group boundary.

## 9. The exact threshold

Dividing by six bounds the combined rank-five contribution by 1,068,480. Adding the two length inequalities and dropping the nonnegative losses gives

$$
2|w|\le 2\cdot1201452+1068480=3471384.
$$

Every free word therefore has length at most 1,735,692. The witness and its [prefixes](lean/ZiminF37/L2.lean) realize every length up to that maximum, including zero. The [final theorems](lean/ZiminF37/Exact.lean) establish $f(3,7)=1735693$ both for the recursive definition and for nonerasing morphisms.
