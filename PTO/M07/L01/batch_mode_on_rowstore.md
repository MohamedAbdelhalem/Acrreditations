### What changes with batch mode on rowstore?
Batch mode on rowstore requires database to `compatibility level 150`.

Even if a query doesn't access any tables with columnstore indexes, the query processor uses heuristics to decide whether to consider batch mode. The heuristics consist of these checks:

1. An initial check of `table sizes`, `operators used`, and `estimated cardinalities` in the input query.
2. Additional checkpoints, as the optimizer discovers new, `cheaper plans` for the query. If these alternative plans don't make significant use of batch mode, the optimizer stops exploring batch mode alternatives.

If batch mode on rowstore is used, you see the actual run mode as batch mode in the query plan. The scan operator uses batch mode for on-disk heaps and B-tree indexes. This batch mode scan can evaluate batch mode bitmap filters. You might also see other batch mode operators in the plan. Examples are hash joins, hash-based aggregates, sorts, window aggregates, filters, concatenation, and compute scalar operators.
