# DSA Concept Checklist

Track your progress concept by concept. Check off each item only after you fully understand it and solved the practice problems.

---

## Level 1 — Basics (Start Here)

> Master these before moving forward. They appear in 70% of all problems.

### 📦 Arrays
- [ ] Understand what an array is and how indexing works
- [ ] Loop through an array (forward and backward)
- [ ] Find max, min, and sum in an array
- [ ] Reverse an array in-place
- [ ] Remove duplicates from a sorted array
- [ ] **Practice Problems**
  - [ ] [Two Sum](https://leetcode.com/problems/two-sum/) — Easy
  - [ ] [Best Time to Buy and Sell Stock](https://leetcode.com/problems/best-time-to-buy-and-sell-stock/) — Easy
  - [ ] [Contains Duplicate](https://leetcode.com/problems/contains-duplicate/) — Easy

---

### 🔤 Strings
- [ ] Understand that strings are arrays of characters
- [ ] Reverse a string
- [ ] Check if a string is a palindrome
- [ ] Count character frequency using a loop
- [ ] Compare two strings
- [ ] **Practice Problems**
  - [ ] [Reverse String](https://leetcode.com/problems/reverse-string/) — Easy
  - [ ] [Valid Anagram](https://leetcode.com/problems/valid-anagram/) — Easy
  - [ ] [Longest Common Prefix](https://leetcode.com/problems/longest-common-prefix/) — Easy

---

### 🗂️ HashMap
- [ ] Understand key → value pairs
- [ ] put(), get(), containsKey() operations
- [ ] Count frequency of elements
- [ ] Group items by a key
- [ ] Use HashMap to avoid repeated lookups
- [ ] **Practice Problems**
  - [ ] [Two Sum](https://leetcode.com/problems/two-sum/) — Easy (solve again using HashMap this time)
  - [ ] [Ransom Note](https://leetcode.com/problems/ransom-note/) — Easy
  - [ ] [Word Pattern](https://leetcode.com/problems/word-pattern/) — Easy

---

### 👉 Two Pointers
- [ ] Understand the left + right pointer concept
- [ ] Move pointers toward each other based on a condition
- [ ] Use for pair sum in a sorted array
- [ ] Use for reversing and partitioning
- [ ] **Practice Problems**
  - [ ] [Valid Palindrome](https://leetcode.com/problems/valid-palindrome/) — Easy
  - [ ] [Squares of a Sorted Array](https://leetcode.com/problems/squares-of-a-sorted-array/) — Easy
  - [ ] [Move Zeroes](https://leetcode.com/problems/move-zeroes/) — Easy

---

## Level 2 — Patterns (Once Level 1 is Solid)

> These are techniques built on top of arrays and hashmaps.

### 🔍 Binary Search
- [ ] Understand that binary search only works on sorted arrays
- [ ] Know the lo, hi, mid pattern
- [ ] Know when to move lo vs hi
- [ ] Handle off-by-one errors (use lo <= hi)
- [ ] **Practice Problems**
  - [ ] [Binary Search](https://leetcode.com/problems/binary-search/) — Easy
  - [ ] [First Bad Version](https://leetcode.com/problems/first-bad-version/) — Easy
  - [ ] [Search Insert Position](https://leetcode.com/problems/search-insert-position/) — Easy

---

### 🪟 Sliding Window
- [ ] Understand fixed-size window (sum of k elements)
- [ ] Understand variable-size window (longest/shortest subarray)
- [ ] Move left pointer when condition is violated
- [ ] Track window max/min using a variable
- [ ] **Practice Problems**
  - [ ] [Maximum Average Subarray I](https://leetcode.com/problems/maximum-average-subarray-i/) — Easy
  - [ ] [Longest Substring Without Repeating Characters](https://leetcode.com/problems/longest-substring-without-repeating-characters/) — Medium
  - [ ] [Minimum Size Subarray Sum](https://leetcode.com/problems/minimum-size-subarray-sum/) — Medium

---

### ➕ Prefix Sum
- [ ] Understand what a cumulative sum array is
- [ ] Build a prefix sum array
- [ ] Answer range sum queries in O(1)
- [ ] **Practice Problems**
  - [ ] [Running Sum of 1d Array](https://leetcode.com/problems/running-sum-of-1d-array/) — Easy
  - [ ] [Find Pivot Index](https://leetcode.com/problems/find-pivot-index/) — Easy
  - [ ] [Subarray Sum Equals K](https://leetcode.com/problems/subarray-sum-equals-k/) — Medium

---

### 📚 Stack
- [ ] Understand LIFO (Last In, First Out)
- [ ] push() and pop() operations
- [ ] Use stack for matching brackets
- [ ] Use stack to convert recursion to iteration
- [ ] **Practice Problems**
  - [ ] [Valid Parentheses](https://leetcode.com/problems/valid-parentheses/) — Easy
  - [ ] [Baseball Game](https://leetcode.com/problems/baseball-game/) — Easy
  - [ ] [Min Stack](https://leetcode.com/problems/min-stack/) — Medium

---

### 🚌 Queue
- [ ] Understand FIFO (First In, First Out)
- [ ] offer() and poll() operations
- [ ] Use Queue for level-order traversal (BFS)
- [ ] **Practice Problems**
  - [ ] [Number of Recent Calls](https://leetcode.com/problems/number-of-recent-calls/) — Easy
  - [ ] [Implement Queue using Stacks](https://leetcode.com/problems/implement-queue-using-stacks/) — Easy
  - [ ] [Design Circular Queue](https://leetcode.com/problems/design-circular-queue/) — Medium

---

## Level 3 — Trees & Recursion

> Recursion unlocks everything in Level 4. Take your time here.

### 🔄 Recursion
- [ ] Understand what a base case is
- [ ] Understand how the call stack works
- [ ] Write factorial and fibonacci recursively
- [ ] Understand how to return values from recursive calls
- [ ] **Practice Problems**
  - [ ] [Fibonacci Number](https://leetcode.com/problems/fibonacci-number/) — Easy
  - [ ] [Power of Two](https://leetcode.com/problems/power-of-two/) — Easy
  - [ ] [Sum of Digits of String After Convert](https://leetcode.com/problems/sum-of-digits-of-string-after-convert/) — Easy

---

### 🔗 Linked List
- [ ] Understand node and next pointer
- [ ] Traverse a linked list
- [ ] Reverse a linked list (iterative first, then recursive)
- [ ] Use fast and slow pointers to find the middle
- [ ] Detect a cycle
- [ ] **Practice Problems**
  - [ ] [Reverse Linked List](https://leetcode.com/problems/reverse-linked-list/) — Easy
  - [ ] [Middle of the Linked List](https://leetcode.com/problems/middle-of-the-linked-list/) — Easy
  - [ ] [Linked List Cycle](https://leetcode.com/problems/linked-list-cycle/) — Easy

---

### 🌳 Binary Trees + BFS / DFS
- [ ] Understand root, left child, right child
- [ ] Traverse in-order, pre-order, post-order (DFS)
- [ ] Traverse level by level using a queue (BFS)
- [ ] Find depth and height of a tree
- [ ] **Practice Problems**
  - [ ] [Maximum Depth of Binary Tree](https://leetcode.com/problems/maximum-depth-of-binary-tree/) — Easy
  - [ ] [Invert Binary Tree](https://leetcode.com/problems/invert-binary-tree/) — Easy
  - [ ] [Binary Tree Level Order Traversal](https://leetcode.com/problems/binary-tree-level-order-traversal/) — Medium

---

## Level 4 — Advanced (After Everything Above)

> Now the hard stuff actually makes sense.

### 🏔️ Heap / Priority Queue
- [ ] Understand min-heap vs max-heap
- [ ] Know that PriorityQueue in Java is a min-heap by default
- [ ] Use heap for top-k problems
- [ ] Use heap for streaming median
- [ ] **Practice Problems**
  - [ ] [Kth Largest Element in a Stream](https://leetcode.com/problems/kth-largest-element-in-a-stream/) — Easy
  - [ ] [Last Stone Weight](https://leetcode.com/problems/last-stone-weight/) — Easy
  - [ ] [Top K Frequent Elements](https://leetcode.com/problems/top-k-frequent-elements/) — Medium

---

### 🌿 Backtracking
- [ ] Understand explore → check → undo pattern
- [ ] Know when to prune (stop early)
- [ ] Generate all combinations
- [ ] Generate all permutations
- [ ] **Practice Problems**
  - [ ] [Subsets](https://leetcode.com/problems/subsets/) — Medium
  - [ ] [Letter Combinations of a Phone Number](https://leetcode.com/problems/letter-combinations-of-a-phone-number/) — Medium
  - [ ] [Generate Parentheses](https://leetcode.com/problems/generate-parentheses/) — Medium

---

### 🕸️ Graphs
- [ ] Understand nodes and edges
- [ ] Represent a graph using adjacency list
- [ ] BFS on a graph (shortest path)
- [ ] DFS on a graph (connected components)
- [ ] Track visited nodes to avoid infinite loops
- [ ] **Practice Problems**
  - [ ] [Flood Fill](https://leetcode.com/problems/flood-fill/) — Easy
  - [ ] [Number of Islands](https://leetcode.com/problems/number-of-islands/) — Medium
  - [ ] [Number of Provinces](https://leetcode.com/problems/number-of-provinces/) — Medium

---

### 📈 Greedy
- [ ] Understand: pick the best local choice at every step
- [ ] Know that greedy doesn't always work — think before applying
- [ ] Apply greedy to interval and reachability problems
- [ ] **Practice Problems**
  - [ ] [Assign Cookies](https://leetcode.com/problems/assign-cookies/) — Easy
  - [ ] [Lemonade Change](https://leetcode.com/problems/lemonade-change/) — Easy
  - [ ] [Jump Game](https://leetcode.com/problems/jump-game/) — Medium

---

## Progress Tracker

| Concept          | Learned | Problems Done | Confident? |
|------------------|---------|---------------|------------|
| Arrays           | [ ]     | [ ]           | [ ]        |
| Strings          | [ ]     | [ ]           | [ ]        |
| HashMap          | [ ]     | [ ]           | [ ]        |
| Two Pointers     | [ ]     | [ ]           | [ ]        |
| Binary Search    | [ ]     | [ ]           | [ ]        |
| Sliding Window   | [ ]     | [ ]           | [ ]        |
| Prefix Sum       | [ ]     | [ ]           | [ ]        |
| Stack            | [ ]     | [ ]           | [ ]        |
| Queue            | [ ]     | [ ]           | [ ]        |
| Recursion        | [ ]     | [ ]           | [ ]        |
| Linked List      | [ ]     | [ ]           | [ ]        |
| Trees + BFS/DFS  | [ ]     | [ ]           | [ ]        |
| Heap             | [ ]     | [ ]           | [ ]        |
| Backtracking     | [ ]     | [ ]           | [ ]        |
| Graphs           | [ ]     | [ ]           | [ ]        |
| Greedy           | [ ]     | [ ]           | [ ]        |

---

## Rules to Follow

1. **Learn one concept at a time.** Do not jump ahead.
2. **Solve at least 3 problems** before marking a concept done.
3. **Explain the concept out loud** in your own words after learning it.
4. **Come back and re-solve** a problem if you got stuck the first time.
5. **Only move to the next level** after all boxes in the current level are checked.
