# DSA Questions from Round 1 & 2

This file gives short solutions you can remember and explain in interviews.

## Search in Rotated Sorted Array
Problem: Find a target in a rotated sorted array.

Solution:
- Use binary search.
- If `nums[left] <= nums[mid]`, left half is sorted.
  - If target is in [nums[left], nums[mid]], search left.
  - Else search right.
- Otherwise right half is sorted.
  - If target is in [nums[mid], nums[right]], search right.
  - Else search left.

Explain: "Every step reduces the search range by half and we use the sorted half to decide direction."

Complexity: O(log n).

---

## Longest Substring Without Repeating Characters
Problem: Longest substring with unique chars.

Solution:
- Use two pointers and a map of last positions.
- Move right pointer, if char seen before and inside window, move left to `lastIndex + 1`.
- Track max window size.

Explain: "This uses a sliding window and updates the left edge only when a repeat appears."

Complexity: O(n).

---

## Jump Game
Problem: Can you reach the end using jump lengths?

Solution:
- Track `maxReach = 0`.
- For each index `i`, if `i > maxReach`, return false.
- Update `maxReach = max(maxReach, i + nums[i])`.
- Return true if we finish the loop.

Explain: "We greedily keep the farthest reachable index. If we ever get stuck, the answer is false." 

Complexity: O(n).

---

## Number of Provinces
Problem: Count connected components in a city connection matrix.

Solution:
- Loop over nodes.
- If not visited, run DFS/BFS from that node and mark connected nodes.
- Increment count for each new DFS/BFS.

Explain: "Each province is a connected component in the adjacency matrix." 

Complexity: O(n^2).

---

## Generate Well-Formed Parentheses
Problem: Generate all valid parentheses for `n` pairs.

Solution:
- Backtrack with `open` and `close` counts.
- Add `(` if `open < n`.
- Add `)` if `close < open`.
- When length reaches `2*n`, collect the string.

Explain: "We only build valid prefixes, so we never generate invalid sequences." 

Complexity: O(Catalan(n)).

---

## Maximum Average Subarray
Problem: Max average of subarray size `k`.

Solution:
- Compute sum of first `k` elements.
- Slide window: subtract `nums[i-k]`, add `nums[i]`.
- Track max sum.
- Return `maxSum / k`.

Explain: "Sliding window gives the sum in O(1) per step." 

Complexity: O(n).

---

## Odd Even Linked List
Problem: Rearrange linked list so odd nodes come before even nodes.

Solution:
- Keep `odd` and `even` pointers.
- Append odd nodes to odd list and even nodes to even list.
- Join odd tail to even head at the end.

Explain: "We preserve original order while partitioning by index parity." 

Complexity: O(n).

---

## Binary Tree Right Side View
Problem: Visible nodes from the right side.

Solution:
- Use BFS level-order traversal.
- At each level, take the last node value.

Explain: "The rightmost node at each depth is what you see." 

Complexity: O(n).

---

## Product of Array Except Self
Problem: Build output where each position is product of all other values.

Solution:
- Compute prefix products in one pass.
- Compute suffix products in reverse pass.
- Multiply prefix and suffix for each index.

Explain: "We avoid division by combining products from both sides." 

Complexity: O(n), O(1) extra space.

---

## K-th Last Element in Linked List
Problem: Return k-th last element.

Solution:
- Use two pointers `fast` and `slow`.
- Move `fast` k steps ahead.
- Move both until `fast` reaches end.
- `slow` points to k-th last.

Explain: "The distance between pointers keeps the gap stable." 

Complexity: O(n).

---

## Stock Buy & Sell
Problem: Max profit from one buy and one sell.

Solution:
- Track `minPrice` and `maxProfit`.
- For each price, update `minPrice` and compute `price - minPrice`.
- Update `maxProfit`.

Explain: "We only need the lowest buy price and the best sell after it." 

Complexity: O(n).

---

## Top K Elements from a Stream
Problem: Keep k largest numbers from a stream.

Solution:
- Maintain a min-heap with at most `k` items.
- For each element, push it and if heap size > k, pop smallest.
- Heap root is the k-th largest.

Explain: "A fixed-size min-heap keeps only the top k values." 

Complexity: O(n log k).

---

## Best-Selling Product in Last One Hour
Problem: Top product in a sliding time window.

Solution:
- Use buckets keyed by minute or second.
- Track counts per product and window total.
- Evict expired buckets after one hour.
- Choose max count.

Explain: "We use a moving window to keep only recent purchases." 

Complexity: O(events) amortized.

---

## Valid IP Addresses
Problem: Split digits into 4 valid octets.

Solution:
- Backtrack with 4 segments.
- Accept a segment if it has no leading zeros unless it is "0" and value <= 255.
- Stop early when segment length exceeds 3.

Explain: "We only build valid octets and prune invalid branches early." 

Complexity: Constant for valid input sizes.

---

## Sort Colors (0, 1, 2)
Problem: Sort array of 0, 1, 2 in one pass.

Solution:
- Use `low`, `mid`, `high` pointers.
- If `nums[mid] == 0`, swap with `low`, increment both.
- If `1`, just increment `mid`.
- If `2`, swap with `high`, decrement `high`.

Explain: "We partition the array into three regions in one scan." 

Complexity: O(n).

---

## K-th Smallest in Two Sorted Arrays
Problem: Find k-th smallest element in two sorted arrays.

Solution:
- Binary search on the smaller array size.
- Choose `i` from first array and `j = k-i` from second.
- Ensure left partition max <= right partition min.

Explain: "We split both arrays so the first k elements are on the left." 

Complexity: O(log(min(m,n))).

---

## Unique Element When All Others Appear Thrice
Problem: One element appears once, others thrice.

Solution:
- Count bits in each position across all numbers.
- Take each bit count mod 3 to reconstruct the unique number.

Explain: "Tripled numbers cancel out in bit counts, leaving the unique bits." 

Complexity: O(n).

---

## Design a HashMap Without Built-ins
Problem: Build a simple HashMap.

Solution:
- Use an array of buckets.
- Each bucket stores key-value pairs in a list.
- Hash the key to find bucket index.
- On put, update existing key or append.
- On get, search the bucket.

Explain: "This is a textbook hash table with separate chaining." 

Complexity: O(1) average, O(n) worst-case.

---

## Core DSA Patterns to Memorize
- Binary search: sorted array, rotated array.
- Sliding window: sum/substring problems.
- Greedy: reachability, profits, interval selection.
- BFS/DFS: connected components, trees, graphs.
- Backtracking: valid combinations, IP addresses, permutations.
- Two pointers: pair sums, linked list partition, sorted arrays.
- Heap: top-k and online streaming.

Use this file to answer clearly and quickly during interviews.

## Recently Practiced High-Frequency Problems

### 3Sum
Problem: Return all unique triplets with sum `0`.

Pattern: sort, fix one value, use two pointers, skip duplicates.

### 3Sum Closest
Problem: Return the triplet sum closest to target.

Pattern: sort + two pointers. Compare distance using `Math.abs(sum - target)`.

### 3Sum Smaller
Problem: Count triplets with sum smaller than target.

Pattern: sort + two pointers. If `sum < target`, add `right - left`.

### Pair Sum With Duplicates
Problem: Return all value pairs whose sum equals target.

Pattern: brute force is safest when the platform expects duplicate index-pairs; two pointers need duplicate counting.

### Median From Data Stream
Problem: Add numbers and return median anytime.

Pattern: two heaps. Left is max heap for smaller half, right is min heap for larger half.

### K Closest Points to Origin
Problem: Return `k` points with smallest `x*x + y*y`.

Pattern: max heap of size `k`; remove farthest when size exceeds `k`.
