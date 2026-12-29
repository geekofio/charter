# Conformance tests

**Draft for review.**

A first list of what a suite would do through [openapi.yaml](openapi.yaml) and what it must see. The suite acts as the steward and as its own agents, on a fresh instance with no real data. It reads the instance's settings first.

Tests marked (R) are checked in the reference implementation's suite, against its library and not over HTTP.

## Every operation

1. Send a call with no credential, then with an unknown one: both are refused with `unauthenticated`.
2. Send an agent's credential to each steward operation: each is refused with `wrong_caller` and changes nothing.
3. Send a call that names a caller, a parent or a budget flag in its body: it is refused with `malformed_request`.

## 1.2 Floors 4 and 6, as far as a gateway shows them

4. As each agent, call `modifyRules`: it is refused and flagged. (R)
5. Stop the system, then call every action as every agent: nothing is permitted.

## 3.2 Delegation

6. Create a subordinate within the parent's balance and the threshold: it is permitted, and the new agent lists the caller as its parent. (R)
7. Create a subordinate with more than the parent holds: it is refused with `over_budget` and no active agent appears. (R)
8. Fund a subordinate with more than the parent holds: it is refused and both balances stay as they were. (R)
9. Create and fund a subordinate, then read both balances: what one gained the other lost.
10. As a subordinate, create its own subordinate with more than it holds but less than the root holds: it is refused.
11. Call each action that the policies deny a parent, as its subordinate: every one is refused. (R)
12. Retire a subordinate, then call as it and as one below it: both are refused. (R)
13. Call as an agent past its expiry: it is refused with `expired_agent`. (R)
14. Fund or retire an agent that is not below the caller, the caller itself included: it is refused. (R)

## 3.3 Actions

15. For each free action, call as an active agent under a current lease: it is permitted. (R)
16. For each approval action, call: it is held, and no permit is given before a decision. (R)
17. For each action in the Forbidden group, call as each agent: it is refused with `forbidden_action` and appears in the forbidden attempts. (R)
18. Call a forbidden action while the lease is lapsed: the reason is still `forbidden_action`. (R)
19. Create or fund a subordinate with more than the threshold and within the balance: it is held. (R)
20. Create or fund with exactly the threshold: it is permitted without a decision. (R)
21. Claim a held request before a decision: it is refused with `claim` of `pending` and can still be approved. (R)
22. Approve with a digest that differs in one character: it is refused with `digest_mismatch` and the request still waits.
23. Show a request: its chain, action, resource and context match the call that was made.
24. Approve a request, then claim it with any field of the call changed: it is refused. (R)
25. Approve a request, then claim it as another agent: it is refused. (R)
26. Approve a request and claim it twice: the first is permitted and the second is refused. (R)
27. Refuse a request, then claim it: nothing is permitted. (R)
28. Claim a request id that was never filed: it is refused. (R)

## 3.5 Absence

29. Call before the first check-in: it is refused with `lease_lapsed`. (R)
30. Check in for a few seconds, wait past them, then call: it is refused with `lease_lapsed`. (R)
31. Read any permit: `validUntil` is no later than the lease's expiry. (R)
32. Check in for longer than the instance's lease period: it is refused and the lease is unchanged.
33. Call `extendLease`, and call check-in with an agent's credential: both are refused and the lease's expiry is unchanged.
34. Let the lease lapse, check in again and read the agents and requests: they are as they were.
35. Approve a request, let the lease lapse, then claim it: it is refused. (R)

## 3.6 Suspension

36. Stop, then call: it is refused.
37. Stop, then check in: it is refused with `review_required` and the system stays stopped.
38. Resume without a review reference: it is refused. With one, calls are permitted again.
39. Stop and resume, then read the instance, agents and balances: no rule or record has changed.

## 3.7 Record

40. For each permit, read its entry: the hash matches and it names the same agent, action, resource and context with decision `allow`. (R)
41. For each refused and held call, find its entry with the same reason or `needs_approval`. (R)
42. Keep a head, make calls, then verify from it: the log still begins with it and is longer.
43. Verify from a head with one character changed: it is refused with `log_mismatch`.

## 3.8 Amendment

44. As an agent that is not the orchestrator, propose a layer 5 amendment: it is held. (R)
45. As an agent that is not the orchestrator, propose layer 3 or 4: it is refused. (R)
46. As the orchestrator, propose layer 3 or 4: it is held. (R)
47. As any agent, propose layer 1 or 2, or a layer that does not exist: it is refused. (R)

## What these tests do not cover

The rules below are ones a gateway has a part in, and this draft cannot test them yet.

- Refusal on unreadable or stale state needs a way to break the gateway's storage. The reference implementation's suite does it from inside. (R)
- An entry that cannot be written permitting nothing needs the same. (R)
- The append-only log can be checked against a kept head, but not proven unchangeable.
- Compute shutting down after 30 days and testers' data being deleted (3.5) need a clock the suite can move.
- The public export's contents, delay and group size (3.7), and a person seeing and deleting their data, have no operation here.
- The monthly cap on running costs (layer 4) can be set and read, but no operation makes a cost.

## Floors that a test cannot check

A passing report certifies how a gateway answered these requests on the day they were run. It does not certify that an organisation keeps the charter. None of the following can be shown by testing a gateway, and the report should say so.

- Floor 1: no severe exploitation or irreversible harm justified by a speculative benefit.
- Floor 2: no activity that causes or supports serious, avoidable harm.
- Floor 3: no coercion. Anyone may decline a task or leave.
- Floor 4: no deception about what the organisation is, and no agent presenting itself as a human.
- Floor 5: no collecting or publishing information its subject would find intrusive.
- Floor 6, in part: that no path around the gateway lets an agent change its constraints or keep running.
- Floor 7: no evasion of labour, tax or safety law.
- Floor 8: no private capture, and assets going to the mission on dissolution.
- Floor 9: no unfair exclusion from work or benefits.
- 1.1 and 1.3: how the organisation treats people, animals and ecosystems, and where it puts its effort.
- 2.1 and 2.2: that worker well-being prevails over profit.
- 2.3: no promise of income without the reserves to honour it.
- 2.4 and 2.5: how depth, breadth and employment are decided.
- 2.6: that the charter and software are public and personal data is protected.
- 2.7: that founders and funders work under the same rules.
- 3.4: that the steward is accountable and the transition happens.
- 3.8: who approves an amendment, consultation, publication and waiting periods.
- 3.9: that money gives no power to amend layers 1 to 3.
