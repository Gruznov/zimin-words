# Why the threshold is 125275

The [word definitions](lean/ZiminF36/Words.lean) use lists. A factor can have arbitrary left and right contexts. At rank three, [both definitions](lean/ZiminF36/Semantics.lean) describe precisely a contiguous $ABACABA$ with nonempty images. Equal images are allowed. Word positions start at zero. Indices of run lengths in the formulas start at one.

## 1. From words to returns

Suppose a word avoids the pattern. Each letter has at most one run of length at least three. Two such runs of the same letter would supply two copies of $xxx$ separated by a nonempty gap. No run reaches length seven. Split each long run after two letters and retain at most two on the other side, deleting at most two in the middle. This leaves at most seven pieces with runs of length one or two and at most twelve deleted letters.

Within a piece, track the longest suffix of runs on distinct letters. If the next run repeats a letter in this suffix, the scan records a return. Its label consists of the repeated letter, the intervening runs and the same letter again. The number of intervening runs is its rank. A chain is a maximal sequence of consecutive scan steps within one piece that all return at the same rank. The [scan and chain lemmas](lean/ZiminF36/L3/Final.lean) group returns into chains and restrict the positions where a label may repeat.

## 2. A length balance

Write $v_1,\ldots,v_k$ for the lengths in the suffix. Its potential starts at 12 when empty. For $1 \le k \le 4$ it is $14-2k-v_k$, and for $4 \le k \le 6$ it is $6-\sum_{j=4}^k v_j$. The two expressions agree at four. Adding the change in potential to the length of each new run gives a payment on a return and a nonpositive contribution otherwise.

Let $P_r$ be the sum of payments at rank $r$. The unused deletion and piece allowances, final potentials and losses at other steps give a nonnegative $H$ for a free word. Telescoping gives the [balance](lean/ZiminF36/L4/Balance.lean)

$$
|w|+H=96+P_1+P_2+P_3+P_4+P_5.
$$

## 3. Bounding the other four rows

In a chain, let $U$ be the distinct labels, $D$ the doubled labels, $m_0$ the first label and $z$ its entry payment. For a label of rank $r$, the [price table](lean/ZiminF36/L4/Prices.lean) gives $\alpha$ at suffix length $r+1$ and $\beta$ as the largest payment over admissible entries. Each later return pays the base price $\alpha(m)$. Subtracting the chain payment from the sum of label allowances $\beta(m)$ leaves

$$
\beta(m_0)-z+\sum_{m\in U\setminus\{m_0\}}(\beta(m)-\alpha(m))-\sum_{m\in D}\alpha(m). \tag{1}
$$

The [chain estimates](lean/ZiminF36/L5/Budgets.lean) control this remainder, including the case when the first label occurs twice. At rank three, a doubled first label with lengths $(a,b,c)$ can fall short by at most $c$. The next two labels have lengths $(b,c,d)$ and $(c,d,e)$, so their combined remainder is at least $(b+c-d)+(c+d-e)=b+2c-e \ge c$, even if both occur twice.

Summing over disjoint label sets bounds rows one to three by 570, 3360 and 12960 respectively. [Rank five](lean/ZiminF36/L4/RankFive.lean) contributes at most 69120. Thus $|w|+H \le 86106+P_4$.

## 4. Why read backwards?

Reversal preserves avoidance. The [correspondence](lean/ZiminF36/L6/Final.lean) pairs the rank-four chains in the two readings. For a label with intervening run lengths $(a,b,c,d)$ write $B=b+c$. The paired payment $Q$ of a chain counts each $B$ with its multiplicity plus two end bonuses totalling at most four.

If all labels are distinct, the end bonuses fit within the sum of the $B$ values. Otherwise the chain has at least five distinct labels, each occurring at most twice. In that case the extra allowance of four per distinct label covers five times the bonuses. Either way, [the chain inequality](lean/ZiminF36/L7/Budget.lean) gives $5Q \le \sum_{m\in U}(10B(m)+4)$.

There are $6\cdot5\cdot4\cdot3\cdot2=720$ ways to choose the ordered distinct letters and $2^4$ choices of internal run lengths, giving 11520 labels. Each of $b,c$ is one on half the labels and two on the rest. The [sum](lean/ZiminF36/L4/Sums.lean) of $B$ is therefore $3\cdot11520=34560$. Consequently

$$
5(P_4(w)+P_4(w^{\mathrm{rev}})) \le 10\cdot34560+4\cdot11520=391680.
$$

The resulting 78336 bounds the **sum** of the two payments. Adding the length estimates and dropping the two nonnegative losses gives $2|w| \le 172212+78336=250548$. Hence [every avoiding word](lean/ZiminF36/L7/Final.lean) has length at most 125274.

## 5. A word attaining the bound

The [witness](compat-01/ports.txt) consists of 125274 ASCII bytes, with no trailing newline. The letters a through f encode 0 through 5. [Spelling](lean/ZiminF36/Spelling.lean) connects the packed base-six representation to the literal word.

Write $A=xT$ with first letter $x$. An occurrence contains $x(TB)x(TC)x(TB)x$, with the final $T$ moved into the right context. The two copies of $x(TB)x$ therefore share a shortest prefix of the form $xYx$ with $Y$ nonempty. Their starting positions differ by more than the length of this shortest block.

The [certificate](lean/ZiminF36/Cover.lean) assigns each such block a closed interval of that length containing all its starts. This rules out the separation just described. The [assembly](lean/ZiminF36/Lower/Assembly.lean) covers 244 intervals of 512 starts and a final 346, with checks across the joins. The [lower branch](lean/ZiminF36/L2.lean) proves freedom of the word and of its exact-length prefixes, including the empty one.

## 6. The least length

For $N \le 125274$ the prefix of length $N$ refutes unavoidability. For $N \ge 125275$ an avoiding word of length $N$ contradicts the upper bound. The [final module](lean/ZiminF36/Exact.lean) proves both directions, transfers the result to morphic instances, and proves membership and minimality for each set of lengths.

```lean
unavoidableAt_iff (N : Nat) : UnavoidableAt N ↔ 125275 ≤ N
morphicUnavoidableAt_iff (N : Nat) : MorphicUnavoidableAt N ↔ 125275 ≤ N
f_3_6 : IsLeast {N : Nat | UnavoidableAt N} 125275
f_3_6_morphic : IsLeast {N : Nat | MorphicUnavoidableAt N} 125275
```
