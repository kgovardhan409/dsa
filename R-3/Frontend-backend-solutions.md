# Full Frontend and Backend Solutions for Round 3

This file contains complete answers for React, architecture, and backend interview questions.

## 1. React Lifecycle and Hooks
**Problem:** Explain component lifecycle using hooks.

**Solution:**
- `useState` stores state.
- `useEffect` runs side effects after render.
- `useMemo` caches computed values.
- `useCallback` caches callback functions.

**Complete example:**
```js
import React, { useState, useEffect, useMemo, useCallback } from 'react';

function SearchComponent({ fetchResults }) {
  const [query, setQuery] = useState('');
  const [results, setResults] = useState([]);

  useEffect(() => {
    const timer = setTimeout(() => {
      if (query) {
        fetchResults(query).then(setResults);
      }
    }, 300);
    return () => clearTimeout(timer);
  }, [query, fetchResults]);

  const handleChange = useCallback((event) => {
    setQuery(event.target.value);
  }, []);

  const resultCount = useMemo(() => results.length, [results]);

  return (
    <div>
      <input value={query} onChange={handleChange} />
      <div>{resultCount} results</div>
    </div>
  );
}
```

**Explain:** "This component debounces input, updates state, and only recalculates result count when necessary." 

---

## 2. Redux State Management
**Problem:** Explain Redux and when to use it.

**Solution:**
- Use Redux when state is shared across components and updates are complex.
- Store state in a central store.
- Use actions and reducers to make updates predictable.

**Example flow:**
- UI dispatches `FETCH_ITEMS_REQUEST`.
- Middleware calls API.
- Reducer updates `items` in store when request succeeds.

**Explain:** "Redux is useful for predictable shared state, but local state is simpler for isolated components." 

---

## 3. Debouncing Search Input
**Problem:** Avoid repeated API calls while typing.

**Full solution:**
```js
useEffect(() => {
  const timer = setTimeout(() => {
    if (query) {
      performSearch(query);
    }
  }, 300);
  return () => clearTimeout(timer);
}, [query]);
```

**Explain:** "We reset the timer on every keystroke and search only after the user pauses." 

---

## 4. Building Common Components
**Problem:** Create reusable UI building blocks.

**Solution:**
- Keep props minimal.
- Keep components small.
- Separate presentation from behavior.

**Example:**
```jsx
function Button({ label, onClick, variant = 'primary' }) {
  return <button className={`btn btn-${variant}`} onClick={onClick}>{label}</button>;
}
```

**Explain:** "I build reusable components that accept props for customization, instead of copying UI code." 

---

## 5. Spring Boot Backend Example
**Problem:** Show a clean controller-service-repository structure.

**Solution:**
```java
@RestController
@RequestMapping("/api/products")
public class ProductController {
    private final ProductService service;

    public ProductController(ProductService service) {
        this.service = service;
    }

    @GetMapping("/{id}")
    public ResponseEntity<ProductDto> getProduct(@PathVariable Long id) {
        return ResponseEntity.ok(service.getProduct(id));
    }
}

@Service
public class ProductService {
    private final ProductRepository repo;

    public ProductService(ProductRepository repo) {
        this.repo = repo;
    }

    public ProductDto getProduct(Long id) {
        Product product = repo.findById(id)
            .orElseThrow(() -> new NotFoundException("Product not found"));
        return ProductDto.from(product);
    }
}

@Repository
public interface ProductRepository extends JpaRepository<Product, Long> {}
```

**Explain:** "This separates HTTP handling, business logic, and data access for maintainability." 

---

## 6. Sync vs Async Service Communication
**Problem:** Choose the right communication style.

**Solution:**
- Use sync HTTP/REST for direct client requests.
- Use async queues for background processing or unreliable downstream systems.

**Example:** "For payment capture, use sync so the user knows the result immediately. For email notifications, use async so the API returns quickly." 

---

## 7. Design Patterns for Service Architecture
**Problem:** Give concrete pattern examples.

**Solution:**
- Factory: `NotificationFactory` returns email or SMS sender.
- Strategy: `DiscountStrategy` picks a pricing rule.
- Observer: send notifications after order state changes.
- Adapter: carrier API adapters for shipment tracking.
- Singleton: shared service configuration or cache client.

**Explain:** "These patterns help keep behavior decoupled and reusable." 

---

## 8. Common Frontend/Backend Interview Answer
**Problem:** Describe a feature end-to-end.

**Solution:**
- UI: React component collects input and calls API.
- Backend: Spring Boot controller validates request, service applies business rules, repository saves data.
- Storage: relational database stores the result.
- Monitoring: logs and metrics track errors.

**Explain:** "This clean chain keeps responsibilities separated and makes testing easier."

## 9. JavaScript Hoisting and Event Loop

**Hoisting:** JavaScript moves declarations into memory before execution.

```js
console.log(x); // undefined
var x = 10;
```

For `let` and `const`, the variable exists but cannot be used before initialization.

**Event loop:**
- Synchronous code runs on the call stack.
- Promise callbacks run as microtasks.
- `setTimeout` callbacks run as macrotasks.

**Interview line:** "Promises usually run before timers because microtasks are drained before the next macrotask."

---

## 10. Java Concurrency Quick Answers

- Thread lifecycle: new, runnable, running, blocked/waiting, terminated.
- `sleep()` pauses the current thread for a time.
- `join()` makes one thread wait for another to complete.
- `synchronized` protects critical sections.
- `ConcurrentHashMap` supports safe concurrent reads/writes with better throughput than locking a whole map.
