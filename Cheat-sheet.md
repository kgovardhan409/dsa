# Cheat Sheet: Walmart Interview Patterns

## Top DSA Patterns

- **HashMap frequency:** count, group, detect duplicates, anagrams.
- **Two pointers:** sorted pair sum, 3Sum, 3Sum Closest, 3Sum Smaller.
- **Sliding window:** fixed-size sums, longest substring without repeats.
- **Greedy:** Jump Game, Stock Buy/Sell, interval decisions.
- **Prefix sum:** subarray sum equals k, range sums.
- **Heap / PriorityQueue:** top-k, k closest, streaming median, scheduling.
- **Stack:** valid parentheses, infix to postfix, monotonic stack.
- **Backtracking:** Generate Parentheses, Restore IP Addresses, permutations.
- **DFS/BFS:** Number of Provinces, Number of Islands, tree views.

## Java Templates

```java
Map<Integer, Integer> freq = new HashMap<>();
for (int n : nums) freq.put(n, freq.getOrDefault(n, 0) + 1);
```

```java
PriorityQueue<Integer> minHeap = new PriorityQueue<>();
PriorityQueue<Integer> maxHeap = new PriorityQueue<>(Collections.reverseOrder());
```

```java
int[] count = new int[26];
count[ch - 'a']++;
```

## Must-Know Explanations

- **Jump Game:** `farthest` is the farthest index reachable so far. If `i > farthest`, we are stuck.
- **3Sum:** sort, fix `i`, use `left/right`; move left if sum too small, right if sum too big.
- **3Sum Smaller:** if `sum < target`, add `right - left` because all smaller right choices also work.
- **Median Finder:** left max heap holds smaller half, right min heap holds larger half.
- **Backtracking:** append choice, recurse, delete last char to undo and try another branch.

## SQL Must-Know Facts

- Use `GROUP BY` for aggregations and `ORDER BY COUNT(*) DESC` for top results.
- Use `JOIN` to combine entity data, `WHERE` for row filters, `HAVING` for aggregate filters.
- Use window functions for rank/top-k-per-group queries.
- Mention indexes on join columns and time filters.

## Behavioral Answer Reminder

Use this structure:

```text
Problem -> Action -> Result
```

Keep answers short, concrete, and tied to project impact.
