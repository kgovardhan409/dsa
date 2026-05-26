# Full Architecture and System Design Solutions for Round 3

This file contains complete system design answers for architecture questions.

## 1. Design a Rate Limiter
**Problem:** Prevent too many requests from a user or service.

**Solution:** Token Bucket.
- Use a counter of available tokens.
- Add tokens at a fixed rate (e.g. 5 per second).
- Allow a request only if a token is available.
- If the bucket is full, do not add more tokens.

**Pseudo-code:**
```python
class RateLimiter:
    def __init__(self, rate, capacity):
        self.rate = rate
        self.capacity = capacity
        self.tokens = capacity
        self.last_time = current_time()

    def allow_request(self):
        now = current_time()
        self.tokens = min(self.capacity, self.tokens + (now - self.last_time) * self.rate)
        self.last_time = now
        if self.tokens >= 1:
            self.tokens -= 1
            return True
        return False
```

**Interview script:** "I would use token bucket for bursty traffic because it allows bursts up to capacity while enforcing an average rate." 

**Scaling:** use Redis or distributed counters with atomic operations.

---

## 2. Batch OMS Updates to Legacy System
**Problem:** The legacy system accepts one file per update.

**Solution:**
- Collect changes in a buffer.
- Serialize updates into one file at a fixed interval.
- Persist the file and transfer it via SFTP or API.
- Track the file status and retry failed deliveries.

**Components:**
- Producer: receives updates.
- Batch processor: groups records.
- File generator: writes the payload.
- Delivery agent: sends the file.
- Monitoring: verifies success.

**Important:** use idempotent file names and sequence numbers to avoid duplicates.

---

## 3. Distributed Cache
**Problem:** Speed up reads and reduce DB load.

**Solution:** Cache-aside pattern.
1. Application reads from cache first.
2. If miss, read from DB and write to cache.
3. For writes, update DB then invalidate or update cache.

**Considerations:**
- TTL to expire stale entries.
- Cache stampede prevention with locks or request coalescing.
- Sharding and replication for scale.

**Interview answer:** "Cache-aside is simple and gives control over consistency. For more demanding read loads, I would use a replicated Redis cluster." 

---

## 4. LRU Cache (LLD)
**Problem:** Keep most recently used items in memory.

**Solution:** Use a doubly-linked list and a hash map.
- Hash map stores key -> node.
- Doubly-linked list stores node order from most recent to least.
- On `get`, move node to head.
- On `put`, insert or update node and evict tail if needed.

**Pseudo-code:**
```python
class Node:
    def __init__(self, key, value):
        self.key = key
        self.value = value
        self.prev = None
        self.next = None

class LRUCache:
    def __init__(self, capacity):
        self.capacity = capacity
        self.map = {}
        self.head = Node(0, 0)
        self.tail = Node(0, 0)
        self.head.next = self.tail
        self.tail.prev = self.head

    def _remove(self, node):
        prev, nxt = node.prev, node.next
        prev.next = nxt
        nxt.prev = prev

    def _add(self, node):
        node.next = self.head.next
        node.prev = self.head
        self.head.next.prev = node
        self.head.next = node

    def get(self, key):
        if key not in self.map:
            return -1
        node = self.map[key]
        self._remove(node)
        self._add(node)
        return node.value

    def put(self, key, value):
        if key in self.map:
            self._remove(self.map[key])
        node = Node(key, value)
        self._add(node)
        self.map[key] = node
        if len(self.map) > self.capacity:
            lru = self.tail.prev
            self._remove(lru)
            del self.map[lru.key]
```

**Explain:** "Hash map for O(1) access, doubly-linked list for O(1) move and eviction." 

---

## 5. Event Monitoring System
**Problem:** Track events in real time and raise alerts.

**Solution:**
- Ingest events through API and push to a queue.
- Process events with a streaming engine.
- Store aggregated metrics in a time-series database.
- Use dashboards and alert rules.

**Architecture:**
- Frontend sends events to API gateway.
- API persists raw events in Kafka.
- Stream processor computes counts and anomalies.
- Monitor service stores metrics in InfluxDB or Prometheus.
- Dashboard queries aggregated data.

**Explain:** "This decouples ingestion from processing, so the system can scale." 

---

## 6. Shipment Tracking Aggregator
**Problem:** Consolidate tracking info from multiple carriers.

**Solution:**
- Build adapter services for each carrier.
- Normalize carrier data to a common `ShipmentEvent` format.
- Store shipment state and event history.
- Provide unified search and status API.

**Important:**
- Use polling or webhooks for updates.
- Deduplicate events by carrier tracking ID.
- Handle retries for failed carrier calls.

**Explain:** "Adapters isolate carrier differences and let the rest of the system work with one schema." 

---

## 7. Inventory Management System
**Problem:** Provide real-time stock levels and alerts.

**Solution:**
- Use event-driven stock updates.
- Keep inventory state in a fast, transactional store.
- Emit alerts when stock falls below threshold.
- Optionally cache hot product inventory.

**Architecture:**
- Order service emits stock change events.
- Inventory service processes updates and updates database.
- Alert service checks thresholds and notifies stakeholders.

**Explain:** "Events make the inventory system responsive and loosely coupled." 

---

## 8. Concurrency and Service Communication
**Problem:** Choose sync vs async and handle concurrent updates.

**Solution:**
- Use synchronous REST when the client needs an immediate response.
- Use asynchronous queues for background processing or slower downstream services.
- For concurrency, use optimistic locking or conflict-free update patterns.

**Example:** "Use `CompletableFuture` or message queues for parallel tasks, and `ConcurrentHashMap` or locks for shared state." 

---

## 9. Design Patterns for Architecture Answers
- Factory: create transport adapters.
- Strategy: choose rate limit policy.
- Observer: notify users or services on events.
- Adapter: normalize external APIs.
- Singleton: shared config or connection pool.

**Explain:** "I use these patterns to keep code modular and easy to extend."

## 10. Top Product in Last One Hour

**Problem:** Find the best performing product in the last hour from e-commerce events.

**Clarify:** "Top performing" may mean purchase count, revenue, conversion rate, or unique buyers. If unspecified, assume purchase count.

**Simple solution:**
- Store recent events in a queue.
- Maintain `Map<ProductId, Count>`.
- On each new event, add it, evict events older than one hour, then return max count.

**Scalable solution:**
- Ingest events through Kafka.
- Use a stream processor with one-hour sliding windows.
- Store rolling results in Redis sorted sets or a time-series store.
- Expose an API like `GET /analytics/top-products?window=1h`.

**Tradeoff:** exact sliding windows are more accurate; minute buckets are simpler and usually good enough for dashboards.
