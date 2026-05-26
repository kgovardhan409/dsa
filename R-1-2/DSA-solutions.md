# Full DSA Solutions for Round 1 & 2 (Java)

This file contains complete Java solutions for the main interview problems.

## 1. Search in Rotated Sorted Array
**Problem:** Find a target in a rotated sorted array and return its index, or -1.

```java
public int search(int[] nums, int target) {
    int lo = 0, hi = nums.length - 1;
    while (lo <= hi) {
        int mid = lo + (hi - lo) / 2;
        if (nums[mid] == target) {
            return mid;
        }
        if (nums[lo] <= nums[mid]) {
            if (nums[lo] <= target && target < nums[mid]) {
                hi = mid - 1;
            } else {
                lo = mid + 1;
            }
        } else {
            if (nums[mid] < target && target <= nums[hi]) {
                lo = mid + 1;
            } else {
                hi = mid - 1;
            }
        }
    }
    return -1;
}
```

**Explain:** One half of the array is always sorted. Decide which half can contain the target and search there.

---

## 2. Longest Substring Without Repeating Characters
**Problem:** Find the length of the longest substring with all unique characters.

```java
public int lengthOfLongestSubstring(String s) {
    int[] lastIndex = new int[128];
    Arrays.fill(lastIndex, -1);
    int left = 0, best = 0;
    for (int right = 0; right < s.length(); right++) {
        char ch = s.charAt(right);
        if (lastIndex[ch] >= left) {
            left = lastIndex[ch] + 1;
        }
        lastIndex[ch] = right;
        best = Math.max(best, right - left + 1);
    }
    return best;
}
```

**Explain:** Use a sliding window and move the left pointer past duplicates.

---

## 3. Jump Game
**Problem:** Determine if you can reach the last index.

```java
public boolean canJump(int[] nums) {
    int maxReach = 0;
    for (int i = 0; i < nums.length; i++) {
        if (i > maxReach) {
            return false;
        }
        maxReach = Math.max(maxReach, i + nums[i]);
    }
    return true;
}
```

**Explain:** Track the farthest reachable position and fail if the current index exceeds it.

---

## 4. Number of Provinces
**Problem:** Count connected components in a city adjacency matrix.

```java
public int findCircleNum(int[][] isConnected) {
    int n = isConnected.length;
    boolean[] visited = new boolean[n];
    int count = 0;
    for (int i = 0; i < n; i++) {
        if (!visited[i]) {
            count++;
            dfs(isConnected, visited, i);
        }
    }
    return count;
}

private void dfs(int[][] graph, boolean[] visited, int node) {
    visited[node] = true;
    for (int neighbor = 0; neighbor < graph.length; neighbor++) {
        if (graph[node][neighbor] == 1 && !visited[neighbor]) {
            dfs(graph, visited, neighbor);
        }
    }
}
```

**Explain:** Each province is a connected component. DFS marks all reachable cities.

---

## 5. Generate Well-Formed Parentheses
**Problem:** Generate all valid combinations of `n` pairs of parentheses.

```java
public List<String> generateParenthesis(int n) {
    List<String> result = new ArrayList<>();
    backtrack(result, new StringBuilder(), 0, 0, n);
    return result;
}

private void backtrack(List<String> result, StringBuilder current, int open, int close, int max) {
    if (current.length() == 2 * max) {
        result.add(current.toString());
        return;
    }
    if (open < max) {
        current.append('(');
        backtrack(result, current, open + 1, close, max);
        current.deleteCharAt(current.length() - 1);
    }
    if (close < open) {
        current.append(')');
        backtrack(result, current, open, close + 1, max);
        current.deleteCharAt(current.length() - 1);
    }
}
```

**Explain:** Only add `)` when there are more open parentheses than closed ones.

---

## 6. Maximum Average Subarray of Size K
**Problem:** Find the maximum average of any contiguous subarray of length `k`.

```java
public double maxAverage(int[] nums, int k) {
    int n = nums.length;
    if (n < k) return 0;
    int windowSum = 0;
    for (int i = 0; i < k; i++) {
        windowSum += nums[i];
    }
    int maxSum = windowSum;
    for (int i = k; i < n; i++) {
        windowSum += nums[i] - nums[i - k];
        maxSum = Math.max(maxSum, windowSum);
    }
    return (double) maxSum / k;
}
```

**Explain:** Use a sliding window to update sum in constant time.

---

## 7. Odd Even Linked List
**Problem:** Group odd-indexed nodes followed by even-indexed nodes.

```java
class ListNode {
    int val;
    ListNode next;
    ListNode(int x) { val = x; }
}

public ListNode oddEvenList(ListNode head) {
    if (head == null || head.next == null) return head;
    ListNode odd = head;
    ListNode even = head.next;
    ListNode evenHead = even;
    while (even != null && even.next != null) {
        odd.next = even.next;
        odd = odd.next;
        even.next = odd.next;
        even = even.next;
    }
    odd.next = evenHead;
    return head;
}
```

**Explain:** Maintain two lists and connect odd list to even list.

---

## 8. Binary Tree Right Side View
**Problem:** Return values visible from the right side.

```java
class TreeNode {
    int val;
    TreeNode left;
    TreeNode right;
    TreeNode(int x) { val = x; }
}

public List<Integer> rightSideView(TreeNode root) {
    List<Integer> result = new ArrayList<>();
    if (root == null) return result;
    Queue<TreeNode> queue = new LinkedList<>();
    queue.offer(root);
    while (!queue.isEmpty()) {
        int size = queue.size();
        for (int i = 0; i < size; i++) {
            TreeNode node = queue.poll();
            if (i == size - 1) {
                result.add(node.val);
            }
            if (node.left != null) queue.offer(node.left);
            if (node.right != null) queue.offer(node.right);
        }
    }
    return result;
}
```

**Explain:** Take the last node of each BFS level.

---

## 9. Product of Array Except Self
**Problem:** Return an array where each element is the product of all other elements.

```java
public int[] productExceptSelf(int[] nums) {
    int n = nums.length;
    int[] result = new int[n];
    result[0] = 1;
    for (int i = 1; i < n; i++) {
        result[i] = result[i - 1] * nums[i - 1];
    }
    int suffix = 1;
    for (int i = n - 1; i >= 0; i--) {
        result[i] *= suffix;
        suffix *= nums[i];
    }
    return result;
}
```

**Explain:** Use prefix products and suffix products.

---

## 10. K-th Last Element in Linked List
**Problem:** Return the k-th last element.

```java
public ListNode kthFromEnd(ListNode head, int k) {
    ListNode fast = head;
    ListNode slow = head;
    for (int i = 0; i < k; i++) {
        if (fast == null) return null;
        fast = fast.next;
    }
    while (fast != null) {
        fast = fast.next;
        slow = slow.next;
    }
    return slow;
}
```

**Explain:** Keep a gap of `k` between two pointers.

---

## 11. Stock Buy & Sell
**Problem:** Maximize profit from one buy and one sell.

```java
public int maxProfit(int[] prices) {
    int minPrice = Integer.MAX_VALUE;
    int maxProfit = 0;
    for (int price : prices) {
        minPrice = Math.min(minPrice, price);
        maxProfit = Math.max(maxProfit, price - minPrice);
    }
    return maxProfit;
}
```

**Explain:** Track the lowest buy price and compute profit.

---

## 12. Top K Elements from a Stream
**Problem:** Maintain the k largest values in a stream.

```java
public List<Integer> topKStream(int[] nums, int k) {
    PriorityQueue<Integer> minHeap = new PriorityQueue<>();
    for (int num : nums) {
        minHeap.offer(num);
        if (minHeap.size() > k) {
            minHeap.poll();
        }
    }
    List<Integer> result = new ArrayList<>(minHeap);
    result.sort(Collections.reverseOrder());
    return result;
}
```

**Explain:** Keep a min-heap of size `k` and drop smaller values.

---

## 13. Best Selling Product in the Last One Hour
**Problem:** Find the top product in a sliding time window.

```java
class Event {
    long timestamp;
    String product;
    Event(long timestamp, String product) {
        this.timestamp = timestamp;
        this.product = product;
    }
}

public String topProductLastHour(List<Event> events, long windowSeconds) {
    Deque<Event> window = new ArrayDeque<>();
    Map<String, Integer> count = new HashMap<>();
    String bestProduct = null;

    for (Event event : events) {
        window.offerLast(event);
        count.put(event.product, count.getOrDefault(event.product, 0) + 1);

        long threshold = event.timestamp - windowSeconds;
        while (!window.isEmpty() && window.peekFirst().timestamp < threshold) {
            Event old = window.pollFirst();
            count.put(old.product, count.get(old.product) - 1);
            if (count.get(old.product) == 0) {
                count.remove(old.product);
            }
        }

        int bestCount = 0;
        bestProduct = null;
        for (Map.Entry<String, Integer> entry : count.entrySet()) {
            if (entry.getValue() > bestCount) {
                bestCount = entry.getValue();
                bestProduct = entry.getKey();
            }
        }
    }
    return bestProduct;
}
```

**Explain:** Use a queue and counts to keep only recent events.

---

## 14. Valid IP Addresses
**Problem:** Generate valid IPv4 addresses from a digit string.

```java
public List<String> restoreIpAddresses(String s) {
    List<String> result = new ArrayList<>();
    backtrack(s, 0, new ArrayList<>(), result);
    return result;
}

private void backtrack(String s, int start, List<String> path, List<String> result) {
    if (path.size() == 4 && start == s.length()) {
        result.add(String.join(".", path));
        return;
    }
    if (path.size() == 4) {
        return;
    }
    for (int len = 1; len <= 3; len++) {
        if (start + len > s.length()) break;
        String segment = s.substring(start, start + len);
        if (isValidSegment(segment)) {
            path.add(segment);
            backtrack(s, start + len, path, result);
            path.remove(path.size() - 1);
        }
    }
}

private boolean isValidSegment(String segment) {
    if (segment.length() > 1 && segment.startsWith("0")) return false;
    int value = Integer.parseInt(segment);
    return value >= 0 && value <= 255;
}
```

**Explain:** Generate 4 segments and only accept valid octets.

---

## 15. Sort Colors (0, 1, 2)
**Problem:** Sort an array with only 0, 1, and 2.

```java
public void sortColors(int[] nums) {
    int low = 0, mid = 0, high = nums.length - 1;
    while (mid <= high) {
        if (nums[mid] == 0) {
            swap(nums, low++, mid++);
        } else if (nums[mid] == 1) {
            mid++;
        } else {
            swap(nums, mid, high--);
        }
    }
}

private void swap(int[] nums, int i, int j) {
    int temp = nums[i];
    nums[i] = nums[j];
    nums[j] = temp;
}
```

**Explain:** Partition the array into three regions in one pass.

---

## 16. K-th Smallest in Two Sorted Arrays
**Problem:** Find the k-th smallest element in two sorted arrays.

```java
public int findKth(int[] a, int[] b, int k) {
    if (a.length > b.length) {
        return findKth(b, a, k);
    }
    if (a.length == 0) {
        return b[k - 1];
    }
    if (k == 1) {
        return Math.min(a[0], b[0]);
    }
    int i = Math.min(a.length, k / 2);
    int j = k - i;
    if (a[i - 1] <= b[j - 1]) {
        return findKth(Arrays.copyOfRange(a, i, a.length), b, k - i);
    } else {
        return findKth(a, Arrays.copyOfRange(b, j, b.length), k - j);
    }
}
```

**Explain:** Recursively discard the smaller partition.

---

## 17. Unique Element Where Others Appear Thrice
**Problem:** Every number appears three times except one.

```java
public int singleNumber(int[] nums) {
    int[] bitCounts = new int[32];
    for (int num : nums) {
        for (int i = 0; i < 32; i++) {
            bitCounts[i] += (num >> i) & 1;
        }
    }
    int result = 0;
    for (int i = 0; i < 32; i++) {
        if (bitCounts[i] % 3 != 0) {
            result |= (1 << i);
        }
    }
    return result;
}
```

**Explain:** Bits appearing three times cancel out; the unique number remains.

---

## 18. Design a HashMap Without Built-ins
**Problem:** Implement a simple hash map.

```java
class SimpleHashMap<K, V> {
    private static class Entry<K, V> {
        K key;
        V value;
        Entry<K, V> next;
        Entry(K key, V value) {
            this.key = key;
            this.value = value;
        }
    }

    private final Entry<K, V>[] buckets;
    private final int capacity;

    @SuppressWarnings("unchecked")
    public SimpleHashMap(int capacity) {
        this.capacity = capacity;
        this.buckets = new Entry[capacity];
    }

    private int hash(K key) {
        return (key.hashCode() & 0x7fffffff) % capacity;
    }

    public void put(K key, V value) {
        int index = hash(key);
        Entry<K, V> head = buckets[index];
        for (Entry<K, V> e = head; e != null; e = e.next) {
            if (e.key.equals(key)) {
                e.value = value;
                return;
            }
        }
        Entry<K, V> newEntry = new Entry<>(key, value);
        newEntry.next = head;
        buckets[index] = newEntry;
    }

    public V get(K key) {
        int index = hash(key);
        for (Entry<K, V> e = buckets[index]; e != null; e = e.next) {
            if (e.key.equals(key)) {
                return e.value;
            }
        }
        return null;
    }

    public void remove(K key) {
        int index = hash(key);
        Entry<K, V> prev = null;
        Entry<K, V> curr = buckets[index];
        while (curr != null) {
            if (curr.key.equals(key)) {
                if (prev == null) {
                    buckets[index] = curr.next;
                } else {
                    prev.next = curr.next;
                }
                return;
            }
            prev = curr;
            curr = curr.next;
        }
    }
}
```

**Explain:** Use buckets with separate chaining for collisions.

---

## 19. Number of Islands
**Problem:** Count islands in a 2D grid.

```java
public int numIslands(char[][] grid) {
    if (grid == null || grid.length == 0) return 0;
    int rows = grid.length;
    int cols = grid[0].length;
    int count = 0;
    for (int r = 0; r < rows; r++) {
        for (int c = 0; c < cols; c++) {
            if (grid[r][c] == '1') {
                count++;
                dfs(grid, r, c);
            }
        }
    }
    return count;
}

private void dfs(char[][] grid, int r, int c) {
    if (r < 0 || c < 0 || r >= grid.length || c >= grid[0].length || grid[r][c] != '1') {
        return;
    }
    grid[r][c] = '0';
    dfs(grid, r + 1, c);
    dfs(grid, r - 1, c);
    dfs(grid, r, c + 1);
    dfs(grid, r, c - 1);
}
```

**Explain:** DFS removes each island and counts how many start points appear.

---

## 20. Next Greater Number with Same Digits
**Problem:** Find the next larger number using the same digits.

```java
public int nextGreaterElement(int n) {
    char[] digits = String.valueOf(n).toCharArray();
    int i = digits.length - 2;
    while (i >= 0 && digits[i] >= digits[i + 1]) {
        i--;
    }
    if (i < 0) return -1;
    int j = digits.length - 1;
    while (digits[j] <= digits[i]) {
        j--;
    }
    swap(digits, i, j);
    reverse(digits, i + 1, digits.length - 1);
    long value = Long.parseLong(new String(digits));
    return value <= Integer.MAX_VALUE ? (int) value : -1;
}

private void swap(char[] digits, int i, int j) {
    char tmp = digits[i];
    digits[i] = digits[j];
    digits[j] = tmp;
}

private void reverse(char[] digits, int left, int right) {
    while (left < right) {
        swap(digits, left++, right--);
    }
}
```

**Explain:** Find the first descending pair from the right, swap with the next larger digit, and sort the tail.

---

## How to use these solutions
For each problem:
- memorize the pattern in the code.
- explain why it is optimal.
- mention time and space complexity.

## 21. 3Sum
**Problem:** Return all unique triplets whose sum is `0`.

```java
public List<List<Integer>> threeSum(int[] nums) {
    Arrays.sort(nums);
    List<List<Integer>> ans = new ArrayList<>();

    for (int i = 0; i < nums.length - 2; i++) {
        if (i > 0 && nums[i] == nums[i - 1]) continue;

        int left = i + 1, right = nums.length - 1;
        while (left < right) {
            int sum = nums[i] + nums[left] + nums[right];
            if (sum < 0) {
                left++;
            } else if (sum > 0) {
                right--;
            } else {
                ans.add(Arrays.asList(nums[i], nums[left], nums[right]));
                left++;
                right--;
                while (left < right && nums[left] == nums[left - 1]) left++;
                while (left < right && nums[right] == nums[right + 1]) right--;
            }
        }
    }
    return ans;
}
```

**Explain:** Sorting lets us use two pointers and skip duplicates.

---

## 22. 3Sum Closest
**Problem:** Return the triplet sum closest to target.

```java
public int threeSumClosest(int[] nums, int target) {
    Arrays.sort(nums);
    int closest = nums[0] + nums[1] + nums[2];

    for (int i = 0; i < nums.length - 2; i++) {
        int left = i + 1, right = nums.length - 1;
        while (left < right) {
            int sum = nums[i] + nums[left] + nums[right];
            if (Math.abs(sum - target) < Math.abs(closest - target)) {
                closest = sum;
            }
            if (sum < target) left++;
            else if (sum > target) right--;
            else return target;
        }
    }
    return closest;
}
```

**Explain:** Closer means smaller absolute distance from target.

---

## 23. 3Sum Smaller
**Problem:** Count triplets where sum is less than target.

```java
public int threeSumSmaller(int[] nums, int target) {
    Arrays.sort(nums);
    int count = 0;

    for (int i = 0; i < nums.length - 2; i++) {
        int left = i + 1, right = nums.length - 1;
        while (left < right) {
            int sum = nums[i] + nums[left] + nums[right];
            if (sum < target) {
                count += right - left;
                left++;
            } else {
                right--;
            }
        }
    }
    return count;
}
```

**Explain:** If the biggest `right` works, every index between `left + 1` and `right` also works.

---

## 24. K Closest Points to Origin
**Problem:** Return `k` points closest to `[0,0]`.

```java
public int[][] kClosest(int[][] points, int k) {
    PriorityQueue<int[]> pq = new PriorityQueue<>((a, b) -> {
        int da = a[0] * a[0] + a[1] * a[1];
        int db = b[0] * b[0] + b[1] * b[1];
        return db - da;
    });

    for (int[] point : points) {
        pq.offer(point);
        if (pq.size() > k) pq.poll();
    }

    int[][] ans = new int[k][2];
    for (int i = 0; i < k; i++) ans[i] = pq.poll();
    return ans;
}
```

**Explain:** Use a max heap of size `k` and remove the farthest point.

---

## 25. Median From Data Stream
**Problem:** Add numbers and return median anytime.

```java
class MedianFinder {
    PriorityQueue<Integer> left = new PriorityQueue<>(Collections.reverseOrder());
    PriorityQueue<Integer> right = new PriorityQueue<>();

    public void addNum(int num) {
        left.offer(num);
        right.offer(left.poll());

        if (right.size() > left.size()) {
            left.offer(right.poll());
        }
    }

    public double findMedian() {
        if (left.size() > right.size()) return left.peek();
        return (left.peek() + right.peek()) / 2.0;
    }
}
```

**Explain:** Left keeps the smaller half and right keeps the bigger half. Left is equal size or one bigger.

---

## 26. Occurrences of Each Character Using Stream API

```java
public Map<Character, Long> countChars(String str) {
    return str.chars()
        .mapToObj(c -> (char) c)
        .collect(Collectors.groupingBy(Function.identity(), Collectors.counting()));
}
```

**Explain:** Convert character codes to `Character`, then group and count.
