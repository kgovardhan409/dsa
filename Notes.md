# Walmart DSA Study Notes

Goal: concise checklist of core data-structures and algorithms to review for Walmart interviews.

## Current Progress

- [x] Arrays and HashMap basics: Two Sum, Contains Duplicate, Valid Anagram, Group Anagrams.
- [x] Frequency counting: `int[26]`, HashMap counts, Top K Frequent.
- [x] Two pointers: 3Sum, 3Sum Closest, 3Sum Smaller idea, Pair Sum basics.
- [x] Greedy: Jump Game, Stock Buy & Sell.
- [x] PriorityQueue basics: Last Stone Weight, Kth Largest, Top K Frequent, K Closest Points.
- [ ] Two heaps: Median from Data Stream.
- [ ] Backtracking: Generate Parentheses and Restore IP Addresses.
- [ ] Sliding window: Longest Substring Without Repeating Characters, Maximum Average Subarray.
- [ ] Graph/DFS: Number of Provinces and Number of Islands.

## Pattern Memory

- Same frequency? Use counting array or HashMap.
- Sorted pair/triplet? Use two pointers.
- Top `k`? Use heap or sort by frequency/value.
- Reachability? Track farthest reachable index.
- Middle of stream? Use two heaps.
- All combinations? Backtracking: choose, explore, undo.

## Daily Practice Rule

1. Write brute force first if stuck.
2. Identify the pattern.
3. Write the optimized template.
4. Dry-run one corner case.
5. Say time and space complexity out loud.

## Corner Cases To Always Check

- Empty or single element input.
- Duplicates.
- Negative numbers and zero.
- Answer at beginning or end.
- No valid answer.
- Ties in frequency or distance.
