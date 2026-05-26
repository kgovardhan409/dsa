# Full Design and OOP Solutions for Round 1 & 2

This file contains complete design answers, OOP explanations, and patterns for interview questions.

## 1. Splitwise-Style Expense Tracker
**Problem:** Design a group expense tracking system.

**Entities:**
- `User(user_id, name, email)`
- `Group(group_id, name)`
- `GroupMember(group_id, user_id, role)`
- `Expense(expense_id, group_id, payer_id, amount, created_at)`
- `ExpenseShare(expense_id, user_id, share_amount)`
- `Settlement(settlement_id, group_id, from_user, to_user, amount, settled_at)`

**Behavior:**
- Create group and add members.
- Add expense with payer and participants.
- Compute balance for each user: `paid - owed`.
- Optionally settle balances and record transactions.

**Explain in interview:**
- "I would store each expense and the split amounts separately so totals and balances are easy to compute."
- "For equal split, calculate each share as `amount / participant_count`. For custom split, store the explicit share value."

**Optimization:**
- Precompute group balances daily or on demand.
- Use caching for active groups.
- Use batch settlement when multiple small payments can be consolidated.

---

## 2. OOP Concepts and Use Cases
### Primitive vs Wrapper
**Answer:**
- Primitive types like `int`, `boolean`, and `double` are value types.
- Wrapper classes like `Integer`, `Boolean`, and `Double` are objects that can be `null`.

**Use case:** Use wrapper types for collections or when a value can be missing.

### Encapsulation
**Answer:** Hide internal state and expose methods.

**Example:** a `User` object with private fields and public getters/setters.

### Inheritance and Polymorphism
**Answer:** Use a base class or interface to reuse behavior and allow interchangeable implementations.

**Example:** `PaymentMethod` interface with `CreditCardPayment` and `WalletPayment`.

### Abstraction
**Answer:** Expose only necessary behavior.

**Example:** `ExpenseManager` interface can hide payment and balance calculation details.

---

## 3. Common Design Patterns
### Strategy Pattern
**Use case:** Different expense split strategies.

**Example:**
- `EqualSplitStrategy`
- `PercentageSplitStrategy`
- `CustomSplitStrategy`

**Explain:** "I use Strategy when I want to choose one of several algorithms at runtime."

---

### Factory Pattern
**Use case:** Create payment handlers or notification senders.

**Explain:** "I use Factory to encapsulate object creation and avoid conditionals in business logic." 

---

### Observer Pattern
**Use case:** Notify users after an expense is added or settled.

**Explain:** "I use Observer when multiple components need to react to the same event." 

---

### Adapter Pattern
**Use case:** Normalize external carrier APIs for shipment tracking.

**Explain:** "I use Adapter to convert different external interfaces to a common internal interface." 

---

## 4. Collections by Scenario
- `ArrayList`: ordered sequence and fast random access.
- `HashMap`: fast key-value lookup.
- `HashSet`: unique elements and membership tests.
- `TreeMap`: sorted keys.
- `LinkedList`: frequent front/back insertion.

**Explain:** "I choose based on read vs write frequency and whether order matters." 

---

## 5. DS Usage in Projects
### Example 1: `HashMap`
**Answer:** "I used `HashMap` to cache user session data and avoid repeated database queries."

### Example 2: `PriorityQueue`
**Answer:** "I used `PriorityQueue` to implement top-k recommendations and schedule urgent tasks." 

### Example 3: Sliding Window
**Answer:** "I used sliding window to compute rolling metrics from a stream of events." 

### Example 4: Trees
**Answer:** "I used a tree structure to represent hierarchical categories and enable fast tree traversal." 

---

## 6. How to Answer Design Questions
**Structure:**
1. Clarify requirements.
2. Identify core entities.
3. Describe storage and APIs.
4. Explain high-level flow.
5. Discuss scalability and consistency.

**Example:** "For Splitwise, I would store expenses and splits, compute balances lazily, and use caching for active groups."

## 7. Splitwise API Sketch

Useful API examples:

```text
POST /groups
POST /groups/{groupId}/members
POST /groups/{groupId}/expenses
GET  /groups/{groupId}/balances
POST /groups/{groupId}/settlements
```

Interview point: store immutable expense history, then derive balances from expenses and settlements. For scale, maintain a materialized balance table per group.
