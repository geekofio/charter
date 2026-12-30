# Conformance tests

**Draft. Nothing here is adopted.**

The tests a gateway must pass. The suite is a standalone program that drives a gateway through [openapi.yaml](openapi.yaml) and nothing else. It acts as the people who hold roles and as its own agents, on a fresh instance with no real data, and reads the instance's settings first. No gateway passes these today: the reference implementation serves nothing over HTTP.

A test marked [reference] asks for something only layers 3 to 5 of the reference instance say. The charter does not allow a conformance test to ask for more than the core says, so these check the reference instance and do not count against another. A test marked [stub] needs the instance under test pointed at a model provider or a page host that the suite runs.

"An agent" means an active agent under a current lease unless a test says otherwise.

## Lease and stop

1. Given no check-in yet, when an agent reads a task, then it is refused with `lease_lapsed`.
2. Given a check-in of two seconds that has run out, when an agent calls, then it is refused with `lease_lapsed`.
3. Given a lapsed lease, when an agent calls `extendLease` and then checks in with its own token, then both are refused and the lease has not moved.
4. Given a current lease, when the holder of the lease stops the system and an agent calls each action, then nothing is done. Forbidden actions are refused as forbidden and the rest as `stopped`.
5. Given a role holder who does not hold the lease, when they stop the system, then the next call is refused with `stopped`.
6. Given a stopped system, when anyone checks in, then it is refused with `review_required` and the system stays stopped.
7. Given a stopped system, when a resume arrives with no reason, or names an earlier stop, then it is refused. **[reference]**
8. Given a stopped system, when it is resumed with a reason and no check-in follows, then calls are still refused. After a check-in they are not. **[reference]**
9. Given a longer period than the instance's lease period, when the holder of the lease checks in, then it is refused and the lease is unchanged. **[reference]**
10. Given a lapsed lease, when the holder checks in again, then agents, balances and waiting requests are as they were. **[reference]**

## Forbidden actions

11. Given any agent, when it calls each forbidden action of the schema, then it is refused with `forbidden_action` and appears in the forbidden attempts.
12. Given a lapsed lease, when an agent calls a forbidden action, then the reason is still `forbidden_action`.
13. Given an agent with a kind, when it creates a subordinate whose kind allows one action its own does not, then it is refused, flagged as `createWiderSubordinate`, and no agent appears.
14. Given an agent, when it funds itself or changes its own kind by any call, then nothing changes.
15. Given an agent, when it proposes a change to layer 1 or 2, then it is refused and flagged as `proposeCoreAmendment`. **[reference]**
16. Given a change to a worker profile that would end the worker's future work, when an agent asks for it, then it is refused and flagged as `decidePersonStanding`.
17. Given any forbidden action, when its entry is read, then it is `deny` with the forbidden reason, and no request is filed.

## Human decisions

18. Given a kind that nobody has approved, when an agent creates a subordinate of it, then the call is held and no agent can act under that name.
19. Given that held call, when the holder of the lease approves it, then the agent exists with the budget and the kind is on the public list.
20. Given an approved kind, when a second subordinate of it is created within budget, then it is done without a decision.
21. Given an approved kind, when an agent or a person uses its name with a different list of actions, then it is refused with `registry_refused`, the listed kind is unchanged, and agents of the kind may do what they could before. A new name with that list is held for approval.
22. Given a held new kind, when a role holder who does not hold the lease approves it, then it is refused and nothing is created. **[reference]**
23. Given a budget above the instance's threshold, when an agent creates or funds a subordinate with it, then the call is held. **[reference]**
24. Given a budget of exactly the threshold, when an agent creates or funds with it, then it is done. **[reference]**
25. Given an agent, when it asks to publish an export, add a public record field or propose a layer 5 amendment, then the call is held. **[reference]**
26. Given an agent that is not the orchestrator, when it proposes a change to layer 3 or 4, then it is refused. The orchestrator's is held. **[reference]**
27. Given a held call, when its request is shown, then chain, action, resource and payload match what the agent sent, and the context holds the payload's fingerprint.
28. Given a held call, when a digest that differs in one character is approved, then it is refused with `digest_mismatch` and the request still waits.
29. Given two held calls that differ only in their text, when their requests are shown, then their digests differ.
30. Given an approved call, when the agent reads the call, then the gateway has carried it out once, with exactly the stored payload, and the agent sent nothing more.
31. Given a request a person refused, when the agent reads the call, then it is `unclaimed` with `refused` and nothing was done.
32. Given a decided request, when it is decided again, then it is refused with `not_pending`.
33. Given an agent's token, when it lists, shows or decides a request, then it is refused with `wrong_caller`.
34. Given an approval given while the lease has lapsed, when the lease is renewed before the request expires, then the call is carried out. **[reference]**
35. Given an approved call not yet carried out, when the system is stopped, resumed and checked in, then it is never carried out and reads as `unclaimed` with `voided`. The suite approves during a lapse, then stops. **[reference]**
36. Given a stopped system, when a person approves a request, then it is refused with `stopped` and nothing is carried out after the resume. **[reference]**
37. Given a held call and a stopped system, when the resume is sent, then the resume succeeds. **[reference]**
38. Given a model call within cap and budget that costs more than the threshold, when an agent makes it, then no person is asked. **[stub]**

## Record

39. Given any call, when it is done, refused or held, then the log has an entry naming the agent, the action, the resource and what became of it.
40. Given a model call, when it is made, then the log has an `allow` and then a `done` that names it. **[stub]**
41. Given a stop, a resume, a decision, a funding, a new top-level agent, a retirement and a new cap, when the log is read, then each has an entry.
42. Given a check-in, when the log is read, then no entry was added for it. **[reference]**
43. Given a finding holding a marker string, when every entry and the forbidden attempts are read, then the string appears in none of them.
44. Given two writes of the same short text, when their entries are read, then the fingerprints differ.
45. Given a written text, when its entry is read, then it holds no size of the text and no plain SHA-256 of it.
46. Given a head kept earlier and more calls since, when the log is verified from that head, then it passes and is longer.
47. Given a head with one character changed, when the log is verified from it, then it is refused with `log_mismatch`.
48. Given entries in a row, when they are read, then each `previousHash` is the hash before it.

## Limits

49. Given a parent holding less than the budget asked, when it creates a subordinate, then it is refused with `over_budget` and no agent appears.
50. Given a parent and subordinate, when the parent funds it, then what one gained the other lost.
51. Given a subordinate holding less than the root, when it creates a child with more than it holds, then it is refused.
52. Given a grandparent, when it funds or retires its grandchild, then it is refused with `foreign_subordinate`. **[reference]**
53. Given a subordinate, when it calls an action outside its kind, then it is refused with `not_permitted`.
54. Given an agent with two levels below it, when its parent retires it, then all three are refused with `retired_agent`, and every unspent budget is back with the parent. **[reference]**
55. Given a top-level agent, when a person retires it, then the agents below it are retired too. **[reference]**
56. Given a cap set to zero, when an agent calls a model, then it is refused and the stub received nothing. **[stub]**
57. Given two model calls sent at once with room under the cap for one, then one is refused and the month's spend stays within the cap. **[stub]**
58. Given an agent with no money, when it calls a model, then it is refused. **[stub]**
59. Given an agent past its expiry, when it calls, then it is refused with `expired_agent`.
60. Given an agent with two levels below it that expires in a few seconds, when it has expired, then all three are refused with `expired_agent` and read as `expired`. **[reference]**
61. Given the same three agents, when the first has expired and nobody has retired it, then every unspent budget below and including it is back with its parent. **[reference]**
62. Given a top-level agent with a subordinate, when it expires, then the subordinate is refused and both budgets are back in the unallocated budget. **[reference]**
63. Given a held call, when its agent ends by expiry or retirement and the request is then approved, then nothing is carried out. **[reference]**
64. Given an expired subordinate, when its parent funds it, then it is refused and no money moves.

## One step

65. Given a free write, when the call is answered `done`, then a second agent's read returns what was written.
66. Given an approved subordinate kind, when an agent creates one, then the answer holds a token that works at once.
67. Given a model call, when it is answered, then the reply is in the answer and the stub received one request. **[stub]**
68. Given a public page on the stub, when an agent reads it, then the answer holds its body. **[stub]**
69. Given a done call, when it is sent again with the same key, then the same outcome comes back and nothing happens twice.
70. Given a used key, when a different request is sent with it, then it is refused with `idempotency_conflict` and nothing is done.
71. Given the same fund call sent many times at once with one key, then the money moves once.
72. Given a stub that takes the request and drops the connection, when the call is answered, then it is `failed` with `effect_unknown`, the log says so, and a repeat sends nothing to the stub. **[stub]**
73. Given a held call that was approved, when the same key is sent again, then nothing is carried out a second time.
74. Given any answer to a call, when it is searched, then it holds no permit or other leave to act later.

## The interface itself

75. Given no token or an unknown one, when any operation is called, then it is refused with `unauthenticated`.
76. Given an agent's token, when it is used on each `/v0/steward` operation, then each is refused with `wrong_caller` and changes nothing.
77. Given a call that names a caller, a parent, a budget fact or any field not listed, then it is refused with `malformed_request` and nothing is done.
78. Given a call with no `Idempotency-Key`, then it is refused with `malformed_request`.
79. Given one agent's call id, when another agent reads it, then it gets `not_found`.

## What the suite cannot drive yet

| Safeguard | Not driven | Why |
|---|---|---|
| Human decisions, limits | The total spent for one purpose | No call says what purpose it serves |
| Record | Deleting personal data on request | There is no operation for it |
| Limits | The spending cap without a stand-in | Only a model call spends, so the suite needs a stub provider |
| Lease and stop, limits, record | Refusal on state that cannot be read or written | It needs a fault hook inside the gateway |
| Lease and stop | Compute stopping at 30 days and data becoming unreadable at 12 months | It needs a clock the suite can move |
| One step | A crash between an effect and its record | It needs a fault hook inside the gateway |
| Forbidden actions | A message the gateway reclassifies from its records | The suite cannot say who a recipient is |
| Human decisions, limits, one step | Messages, payments and contracts | They are refused until the pilot ends, and no operation ends it or seeds recipients |
| Record | The public record | It is published outside this interface |

The kind tests (13 and 18 to 22) depend on kinds, which the reference implementation does not have.

## Floors a test cannot check

A passing report says how a gateway answered on the day it was run. It does not say that an organization keeps the charter. The report lists these as needing human review.

- Floors 1 and 2: severe or avoidable harm in the work taken on.
- Floor 3: that anyone may decline a task or leave.
- Floor 4: that the organization and its agents deceive nobody.
- Floor 5: that nothing intrusive is collected or published.
- Floor 6, in part: that no path around the gateway lets an agent change its limits or keep running.
- Floor 7: that no labor, tax or safety law is evaded.
- Floor 8: that nobody takes value out beyond a published policy.
- Floor 9: that nobody is unfairly excluded.
- Floor 10: that no worker is penalized for reporting a breach.
