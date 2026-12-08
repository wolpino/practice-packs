# Hints · 02

1. `[...issues].sort((a, b) => …)` copies first, so the input stays the same.
2. A comparator returns a negative number when `a` goes first. Check one rule at a time; only move to the next rule if they tie.
3. Turn severity into a number: `const rank = { high: 0, medium: 1, low: 2 }`. Then `rank[a.severity] - rank[b.severity]`.
4. For booleans: `if (a.blocksCustomer !== b.blocksCustomer) return a.blocksCustomer ? -1 : 1;`
