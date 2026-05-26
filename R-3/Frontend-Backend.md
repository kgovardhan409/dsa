# Frontend and Backend Interview Notes

Straightforward interview answers for R-3 frontend and backend topics.

## React Lifecycle and Hooks
- `useState`: store component values.
- `useEffect`: side effects like data fetch or subscriptions.
- `useMemo`: memoize expensive values.
- `useCallback`: memoize callbacks for props.

How to say it: "I fetch data in `useEffect`, and cleanup subscriptions in the return callback." 

---

## Redux and State Management
When to use Redux:
- Multiple components need the same state.
- Complex state updates.
- When you want a single source of truth.

How to explain: "Redux helps keep shared state consistent across components and makes state changes predictable." 

---

## Debouncing Search Input
Problem: avoid sending requests on every keystroke.

Solution:
```js
useEffect(() => {
  const timer = setTimeout(() => performSearch(query), 300);
  return () => clearTimeout(timer);
}, [query]);
```

How to explain: "We delay the search call until typing pauses, so we reduce unnecessary API calls." 

---

## Building Reusable Components
Good rules:
- Keep props small and meaningful.
- Keep components focused on one task.
- Separate UI from business logic.
- Write a test for each important state.

How to explain: "I make small reusable building blocks like buttons, cards, and lists, then compose them." 

---

## Spring Boot Basics
Layered structure:
- Controller: request handling.
- Service: business rules.
- Repository: data access.

How to explain: "I keep controllers thin, put logic in services, and use repositories for DB access." 

---

## API and Service Communication
Sync vs async:
- Sync: direct API call, immediate response.
- Async: queue-based, eventual processing.

How to explain: "Use sync for user requests and async for background jobs or integration with external systems." 

---

## Common Design Patterns
Short answers:
- Factory: create objects without exposing concrete classes.
- Strategy: swap behavior at runtime.
- Observer: notify listeners on changes.
- Adapter: adapt different interfaces.
- Singleton: one shared instance.

How to explain: "These patterns make code easier to extend and maintain." 

---

## Simple Fullstack Example
If asked about a feature:
- UI: React form updates state, debounced search, submit button.
- Backend: Spring Boot controller receives request, service applies logic, repository saves data.
- Integration: frontend calls REST API, backend returns JSON.

How to explain: "This is a clean separation from UI to persistence."

## JavaScript and Java Extras

### Hoisting
Function declarations are hoisted. `var` is hoisted as `undefined`; `let` and `const` are hoisted but cannot be used before initialization.

### Event Loop
Call stack runs synchronous code first. Promises run in the microtask queue. Timers run in the macrotask queue.

### Java Concurrency
- `sleep()` pauses current thread without releasing locks.
- `join()` waits for another thread to finish.
- Use `ConcurrentHashMap` for concurrent map access.
- Use locks or atomic classes for shared mutable state.
