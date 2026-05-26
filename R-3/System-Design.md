# System Design and Architecture Questions

Short, interview-friendly answers for R-3 topics.

## How to answer a design question
1. Clarify requirements.
2. Define API and main entities.
3. Show architecture components.
4. Explain major tradeoffs.
5. Mention scaling, reliability, and monitoring.

---

## Design a Rate Limiter
Goal: stop too many requests from a user or service.

Solution:
- Use token bucket for burstiness: add tokens at rate `R`, consume one per request.
- If no token, reject or delay.
- For distributed systems, store counters in Redis with expiry.

Explain: "Token bucket allows bursts while enforcing an average rate." 

Key tradeoffs: fixed window is simpler, sliding window is more accurate.

---

## Batch OMS Updates to Legacy System
Goal: send one file to a legacy consumer.

Solution:
- Collect updates into a batch buffer.
- Serialize as one file at fixed intervals.
- Persist the file and retry on failure.

Explain: "We batch events to produce one file per delivery window and avoid duplicate processing with idempotent payloads." 

---

## Distributed Cache
Goal: speed up reads and reduce DB load.

Solution:
- Use Redis/Memcached.
- Cache-aside: application checks cache first, then DB.
- Invalidate with TTL or on writes.

Explain: "A cache-aside strategy keeps data fresh and avoids stale responses if we expire or invalidate correctly." 

---

## LRU Cache (LLD)
Goal: keep recently-used data available.

Solution:
- Use a hash map for fast lookup.
- Use a doubly-linked list to order items by recency.
- On access, move node to head.
- Evict tail when full.

Explain: "This gives O(1) get and put with automatic eviction of the least recent item." 

---

## Event Monitoring System
Goal: collect and analyze events in real time.

Solution:
- Ingest events via API or agents.
- Publish to a queue like Kafka.
- Process streams to aggregate metrics.
- Store results in a time-series DB.
- Expose dashboards and alert rules.

Explain: "We decouple ingestion from processing so the system can scale and keep data for analysis." 

---

## Shipment Tracking Aggregator
Goal: unify tracking data from carriers.

Solution:
- Build carrier adapters for each API.
- Normalize data to a common shipment schema.
- Store current shipment state and event history.
- Provide an API for status and timeline.

Explain: "Adapters handle each carrier’s format, and a unified schema lets us show a single view." 

---

## Inventory Management System
Goal: real-time inventory and low-stock alerts.

Solution:
- Use event sources for stock changes.
- Store inventory in a fast DB.
- Publish alerts when quantity falls below threshold.
- Optionally cache hot item status.

Explain: "Events keep inventory updates decoupled, and alerts are generated when thresholds are crossed." 

---

## UI and React
React hooks to remember:
- `useEffect` for side effects.
- `useState` for component state.
- `useMemo` / `useCallback` for expensive computations.

**Debounce search**:
- Start a timer on input change.
- Clear and reset timer if input changes again.
- Trigger search after delay.

Example:
```js
useEffect(() => {
  const timer = setTimeout(() => performSearch(query), 300);
  return () => clearTimeout(timer);
}, [query]);
```

Explain: "Debouncing avoids extra requests while typing." 

---

## Spring Boot / Backend
Key patterns:
- Controller -> Service -> Repository.
- DTOs to separate API model from DB model.
- `@ControllerAdvice` for exceptions.
- Use API versioning for compatibility.

Explain: "This keeps code clean and testable by separating layers." 

---

## Service communication
Sync vs async:
- Sync for immediate responses.
- Async for background processing and decoupling.

Explain: "Use REST for request/response and queues for eventual processing." 

---

## Design patterns to mention
- Factory: create objects without exposing construction.
- Strategy: choose behavior at runtime.
- Observer: notify listeners on state changes.
- Adapter: normalize external APIs.
- Singleton: one shared instance for config or cache.

Explain: "Each pattern solves a common design problem with a standard structure."

## Top Product in Last One Hour

Goal: find the most purchased product in a moving one-hour window.

Small-scale design:
- Queue stores purchase events in time order.
- HashMap stores `productId -> count`.
- Evict events older than one hour and decrement counts.
- Scan the map or use a heap/sorted set for top product.

Large-scale design:
- Kafka for event ingestion.
- Stream processor for rolling aggregation.
- Redis sorted set or time-bucketed store for fast top product queries.

Clarify first: top by purchases, revenue, conversion rate, or unique buyers.
