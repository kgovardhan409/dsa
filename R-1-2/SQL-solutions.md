# Full SQL Solutions and Patterns

This file contains full answers for SQL interview questions and common query patterns.

## 1. Most Performed Product
**Problem:** Find the product with the highest sales count.

**Solution:**
```sql
SELECT p.product_id,
       p.product_name,
       COUNT(*) AS sales_count
FROM orders o
JOIN products p ON o.product_id = p.product_id
GROUP BY p.product_id, p.product_name
ORDER BY sales_count DESC
LIMIT 1;
```

**Explanation:** Join order records to product names, group by product, then sort by count.

**Interview points:** use indexes on `product_id`, ensure correct grouping, and handle ties if needed.

---

## 2. Top-N Product in a Time Window
**Problem:** Find the best performing product in the last hour.

**Solution:**
```sql
SELECT product_id,
       COUNT(*) AS purchases
FROM purchases
WHERE purchase_time >= NOW() - INTERVAL '1 hour'
GROUP BY product_id
ORDER BY purchases DESC
LIMIT 1;
```

**Explanation:** Filter by time, group by product, and return the highest count.

**Interview points:** use partitioning or materialized views for large data.

---

## 3. Data Validation Query Example
**Problem:** Validate incoming orders for required fields and referential integrity.

**Solution:**
```sql
SELECT o.order_id
FROM orders o
LEFT JOIN customers c ON o.customer_id = c.customer_id
WHERE o.order_date IS NULL
   OR o.total_amount < 0
   OR c.customer_id IS NULL;
```

**Explanation:** This query finds invalid orders with missing dates, negative amounts, or missing customer references.

---

## 4. Common SQL Interview Patterns
### Join and Count
**Pattern:** find totals per category.
```sql
SELECT c.category_name,
       COUNT(*) AS product_count
FROM categories c
JOIN products p ON p.category_id = c.category_id
GROUP BY c.category_name;
```

### Window Function
**Pattern:** running totals or rank.
```sql
SELECT order_id,
       order_date,
       SUM(amount) OVER (ORDER BY order_date ROWS BETWEEN UNBOUNDED PRECEDING AND CURRENT ROW) AS running_total
FROM orders;
```

### Top-k per group
**Pattern:** get top products per category.
```sql
SELECT * FROM (
  SELECT p.product_id,
         p.category_id,
         SUM(s.quantity) AS total_qty,
         ROW_NUMBER() OVER (PARTITION BY p.category_id ORDER BY SUM(s.quantity) DESC) AS rn
  FROM sales s
  JOIN products p ON s.product_id = p.product_id
  GROUP BY p.product_id, p.category_id
) t
WHERE t.rn = 1;
```

### Existence Check
**Pattern:** verify related records exist.
```sql
SELECT o.order_id
FROM orders o
WHERE NOT EXISTS (
  SELECT 1 FROM customers c WHERE c.customer_id = o.customer_id
);
```

---

## 5. SQL Hands-On Example
**Problem:** Calculate total sales per day and top product.

**Solution:**
```sql
WITH daily_sales AS (
  SELECT sale_date,
         product_id,
         SUM(quantity) AS total_qty,
         SUM(amount) AS total_amount
  FROM sales
  GROUP BY sale_date, product_id
)
SELECT ds.sale_date,
       p.product_name,
       ds.total_qty,
       ds.total_amount
FROM daily_sales ds
JOIN products p ON ds.product_id = p.product_id
ORDER BY ds.sale_date DESC, ds.total_amount DESC
LIMIT 10;
```

**Explanation:** Use a CTE to aggregate daily sales then join product metadata.

---

## 6. SQL Theory — Quick Recall
- `INNER JOIN`: only matching rows.
- `LEFT JOIN`: all left rows, matched or null right rows.
- `GROUP BY`: aggregate rows by columns.
- `HAVING`: filter aggregate results.
- `WINDOW FUNCTIONS`: operate on a row set while preserving row detail.
- `INDEXES`: speed reads, can slow writes.
- `NORMALIZATION`: remove redundancy; denormalization can improve read performance.

---

## 7. Optimize SQL Answers for Interview
- Mention indexes on join columns and filter columns.
- Explain why you choose a window function or aggregation.
- Highlight if the dataset is large and whether you would use partitioning.

**Example answer:** "I would index `purchase_time` and `product_id`, then group by `product_id` and sort by count to find the top seller."

## 8. Handling Ties and Revenue

If the interviewer asks for all products tied for first place, use `RANK()`:

```sql
WITH product_counts AS (
  SELECT product_id, COUNT(*) AS purchases
  FROM purchases
  WHERE purchase_time >= NOW() - INTERVAL '1 hour'
  GROUP BY product_id
), ranked AS (
  SELECT product_id,
         purchases,
         RANK() OVER (ORDER BY purchases DESC) AS rnk
  FROM product_counts
)
SELECT product_id, purchases
FROM ranked
WHERE rnk = 1;
```

If "top performing" means revenue, use `SUM(quantity * price)` or order amount instead of `COUNT(*)`.
