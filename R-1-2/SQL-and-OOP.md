# SQL, OOP and System Thinking

Minimal direct answers for interview questions from Round 1 & 2.

## Splitwise-style Design
**Problem:** Build a group expense tracker.

**Solution:**
- Entities: `User`, `Group`, `Expense`, `Split`, `Payment`.
- Expense stores `payer`, `amount`, `participants`, `splitType`, `share`.
- Balance = `paid - owed` for each user.

**How to explain:**
- "I would use a group table, an expense table, and a split table to represent participants and amounts."
- "Settlements can be recorded separately so the history is preserved."

**Remember:** ask if splits are equal, percentage, or custom.

---

## SQL: Most Performed Product
**Short answer:** group by product and count orders.

**Example:**
```sql
SELECT p.product_id, p.product_name, COUNT(*) AS sales_count
FROM orders o
JOIN products p ON o.product_id = p.product_id
GROUP BY p.product_id, p.product_name
ORDER BY sales_count DESC
LIMIT 1;
```

**Explain:** "I join sales with product data, count rows per product, and order by count to get the top seller." 

---

## Input and Data Validation
**Short answer:** validate before you process.

**Rules:**
- Check required fields.
- Validate format and ranges.
- Use parameterized queries for SQL.
- For files, reject bad records and return clear errors.

**Explain:** "Validation prevents bad data from entering the system and keeps business logic safe." 

---

## Primitive vs Wrapper Types
**Java quick answer:**
- Primitive: `int`, `boolean`, `double`.
- Wrapper: `Integer`, `Boolean`, `Double`.

**Key point:** primitives are direct values; wrappers are objects and can be null.

**Example:** "Use `int` for performance and `Integer` when null is allowed or when using collections." 

---

## OOP Concepts
**Short answers:**
- Encapsulation: hide fields, expose methods.
- Inheritance: reuse code in subclasses.
- Polymorphism: call methods on base type at runtime.
- Abstraction: use interfaces or abstract classes.

**Example:** "I used a `PaymentStrategy` interface so checkout logic can support cards, wallets, and UPI." 

---

## Collections: Which to use?
**Simple rule:**
- `ArrayList` for ordered lists and fast access.
- `HashMap` for fast key lookups.
- `TreeMap` for sorted key order.
- `HashSet` for unique items.
- `LinkedList` for frequent head/tail insertions.

**Explain:** "I chose this structure because it gives the best time complexity for the required operation." 

---

## Use of DS in Projects
**Answer pattern:**
1. Problem: what the feature needed.
2. DS chosen: `HashMap`, `PriorityQueue`, `Tree`, etc.
3. Why: explain O(1) lookup, ordering, or fast insertion.
4. Example: "I used `HashMap` to cache product details and avoid repeated database calls." 

---

## SQL and DSA Integration
**Quick point:**
- If a question asks for a query, show joins, grouping, and aggregation.
- If a question asks for validation or sorting, mention indexes and query efficiency.

**Remember:** always state the complexity and any constraints.

## Java Stream API: Character Count

```java
Map<Character, Long> counts = str.chars()
    .mapToObj(c -> (char) c)
    .collect(Collectors.groupingBy(Function.identity(), Collectors.counting()));
```

**Explain:** `str.chars()` gives character codes, `mapToObj` converts them to `Character`, and `groupingBy + counting` creates a frequency map.

## Primitive vs Wrapper Clarification

- `int` is primitive and cannot be used as a generic type.
- `Integer` is a wrapper object and works in collections.
- `int[]` is an array object, so `List<int[]>` is valid.
- `List<int>` is invalid, but `List<Integer>` is valid.
