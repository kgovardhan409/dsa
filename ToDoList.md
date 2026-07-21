# DSA To-Do List

## 1. Subset Sum Equals K
Given an integer array `ARR` of size `N` and an integer `K`, return all the subsets of `ARR` which sum to `K`.

- A subset of `ARR` is a tuple obtained by removing some (possibly all) elements from `ARR`.
- The order of subsets is not important.
- The order of elements in each subset should follow the original index order.

**Sample Input 1:**
```
3
2 4 6
6
```
**Sample Output 1:**
```
2 4
6
```

**Sample Input 2:**
```
6
5 -1 8 2 7 0
7
```
**Sample Output 2:**
```
-1 8
-1 8 0
5 2
5 2 0
7
7 0
```

---

## 2. House Robber II
A dynamic programming problem with a circular dependency.

- You are given a list of non-negative integers representing the amount of money in each house.
- Houses are arranged in a circle, so the first and last house are adjacent.
- You cannot rob two adjacent houses.
- Return the maximum amount of money you can rob without alerting the police.

**Focus:** overlapping subproblems, state transition, and handling the circular constraint.

Link: https://lnkd.in/gZQs-PJT

---

## 3. Subarray Sum Equals K
A prefix-sum plus hashmap problem that checks optimization and edge-case handling.

- Given an integer array and an integer `K`, find the total number of continuous subarrays whose sum equals `K`.
- Use prefix sums and a hashmap to track previous sums efficiently.

**Focus:** time complexity, negative numbers, and correct handling of repeated prefix sums.

Link: https://lnkd.in/gjkxejRE

---

## 4. Coin Change
A classic dynamic programming problem on minimum coins.

- Given an integer array `coins` representing coin denominations and an integer `amount`, return the fewest number of coins needed to make up that amount.
- If the amount cannot be made up by any combination of the coins, return `-1`.
- You may use an unlimited number of each coin.

**Focus:** DP state definition, initialization, and iterating coins versus amount.

Link: https://leetcode.com/problems/coin-change/description/
 



 3. Given an array of positive integers nums and a positive integer target, return the minimal length of a subarray whose sum is greater than or equal to target. If there is no such subarray, return 0 instead.

 Input: target = 7, nums = [2,3,1,2,4,3]Output: 2=\[;;;;;;;;;;;;;;;;;\];o
 