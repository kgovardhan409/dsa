# Walmart Previous Round Missed Problems

These are the two problems that came in the previous Walmart round. Treat this file as a focused revision sheet.

## 1. Minimum Cost To Merge Parties

### Problem

You have multiple parties with given number of members.

You can merge only two parties at a time.

Cost of merging two parties:

```text
members in party A + members in party B
```

Keep merging until one party remains. Return the minimum total cost.

This is the same pattern as:

- Minimum cost to connect ropes
- Huffman coding merge cost
- Optimal merge pattern

### Example

```text
parties = [4, 3, 2, 6]
```

Wrong greedy idea:

```text
merge random big parties first
```

Correct greedy idea:

```text
always merge the two smallest parties first
```

Dry run:

```text
[2, 3, 4, 6]

merge 2 + 3 = 5
cost = 5
remaining: [4, 5, 6]

merge 4 + 5 = 9
cost = 5 + 9 = 14
remaining: [6, 9]

merge 6 + 9 = 15
cost = 14 + 15 = 29
remaining: [15]
```

Answer:

```text
29
```

### Why Smallest Two First?

Every merge result gets used again in future merges.

So if a large party is merged early, that large cost may be counted again and again.

To minimize repeated cost, keep intermediate sums as small as possible. That is why we always merge the two smallest current parties.

### Java Solution

```java
import java.util.*;

class Solution {
    public long minCostToMergeParties(int[] parties) {
        if (parties == null || parties.length <= 1) {
            return 0;
        }

        PriorityQueue<Integer> minHeap = new PriorityQueue<>();

        for (int members : parties) {
            minHeap.offer(members);
        }

        long totalCost = 0;

        while (minHeap.size() > 1) {
            int first = minHeap.poll();
            int second = minHeap.poll();

            int merged = first + second;
            totalCost += merged;

            minHeap.offer(merged);
        }

        return totalCost;
    }
}
```

Use `long` for `totalCost` because repeated merge costs can become large.

### Complexity

```text
Time: O(n log n)
Space: O(n)
```

### Memory Hook

```text
Minimum merge cost -> min heap -> merge two smallest.
```

## 2. Rotten Oranges In Basket

### Problem

You are given a 2D grid:

```text
1  = fresh orange
-1 = rotten orange
0  = empty cell
```

Every minute, a rotten orange makes its 4-directional neighbors rotten:

```text
up, down, left, right
```

Find the minimum time needed until no fresh orange is left.

If impossible, return `-1`.

This is the same pattern as:

- Rotting Oranges
- Multi-source BFS
- Level order BFS on a grid

### Example

```text
grid = [
  [-1, 1, 1],
  [ 1, 1, 0],
  [ 0, 1, 1]
]
```

Minute 0:

```text
R F F
F F E
E F F
```

Minute 1:

```text
R R F
R F E
E F F
```

Minute 2:

```text
R R R
R R E
E F F
```

Minute 3:

```text
R R R
R R E
E R F
```

Minute 4:

```text
R R R
R R E
E R R
```

Answer:

```text
4
```

### Core Idea

All rotten oranges spread at the same time.

So do not start BFS from one rotten orange only.

Put all initially rotten oranges into the queue first. This is called multi-source BFS.

### Java Solution

```java
import java.util.*;

class Solution {
    public int orangesRotting(int[][] grid) {
        int rows = grid.length;
        int cols = grid[0].length;

        Queue<int[]> queue = new LinkedList<>();
        int fresh = 0;

        for (int r = 0; r < rows; r++) {
            for (int c = 0; c < cols; c++) {
                if (grid[r][c] == -1) {
                    queue.offer(new int[] { r, c });
                } else if (grid[r][c] == 1) {
                    fresh++;
                }
            }
        }

        if (fresh == 0) {
            return 0;
        }

        int minutes = 0;
        int[][] directions = {
            { 1, 0 },
            { -1, 0 },
            { 0, 1 },
            { 0, -1 }
        };

        while (!queue.isEmpty() && fresh > 0) {
            int size = queue.size();

            for (int i = 0; i < size; i++) {
                int[] cell = queue.poll();
                int row = cell[0];
                int col = cell[1];

                for (int[] dir : directions) {
                    int newRow = row + dir[0];
                    int newCol = col + dir[1];

                    if (newRow < 0 || newCol < 0 || newRow >= rows || newCol >= cols) {
                        continue;
                    }

                    if (grid[newRow][newCol] != 1) {
                        continue;
                    }

                    grid[newRow][newCol] = -1;
                    fresh--;
                    queue.offer(new int[] { newRow, newCol });
                }
            }

            minutes++;
        }

        return fresh == 0 ? minutes : -1;
    }
}
```

### Complexity

```text
Time: O(rows * cols)
Space: O(rows * cols)
```

### Why BFS?

Because the problem asks for minimum time.

Each BFS level is one minute.

```text
level 0 -> initially rotten
level 1 -> rotten after 1 minute
level 2 -> rotten after 2 minutes
```

### Impossible Case

```text
grid = [
  [-1, 0, 1]
]
```

The fresh orange is blocked by an empty cell.

Answer:

```text
-1
```

### Memory Hook

```text
Rot spreads minute by minute -> BFS.
Multiple rotten starts -> put all in queue first.
Need minimum time -> count BFS levels.
```

## Interview Recovery Notes

### If You Get Problem 1 Again

Say:

```text
This is a minimum merge cost problem. Since every merged group may be used again,
we should always merge the two smallest groups first. I will use a min heap.
```

### If You Get Problem 2 Again

Say:

```text
This is a grid BFS problem. Since all rotten oranges spread simultaneously,
I will push all rotten oranges into the queue first and process BFS level by level.
Each level represents one minute.
```

## What Went Wrong Last Time

### Problem 1

You had the correct instinct:

```text
small numbers should be added first
```

The missing implementation tool was:

```text
PriorityQueue min heap
```

### Problem 2

The missing pattern was:

```text
multi-source BFS
```

This one is not a normal array problem. It is a graph/grid BFS problem disguised as a basket problem.
