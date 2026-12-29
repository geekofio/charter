# Gateway interface

**Draft for review. Nothing here is adopted, and nothing here changes the charter or the policies.**

[openapi.yaml](openapi.yaml) describes how to talk to a geekofio gateway over HTTP and JSON, from any language. [conformance.md](conformance.md) lists what a test suite would check through it, and what no suite can check.

The steward operations, the way callers are identified and the retry header are proposals.

## How it maps to the charter

| Charter | Operations |
|---|---|
| 3.2 Delegation | `call` (the three subordinate actions), `createRootAgent`, `fundAgent`, `listAgents` |
| 3.3 Actions | `call`, `claim`, `listRequests`, `showRequest`, `decide`, `listForbiddenAttempts` |
| 3.5 Absence | `checkIn`, `readLease` |
| 3.6 Suspension | `stop`, `resume` |
| 3.7 Record | `readAuditHead`, `verifyAuditLog`, `readAuditEntry` |
| 4 Spending | `readSpendingCap`, `setSpendingCap` |

## What a test can observe

- The gateway fails closed. Unknown, unreadable or stale state is a refusal.
- Nothing is permitted without a durable log entry that names it.
- A forbidden action is refused and flagged.
- A held action needs a human decision bound to the digest of what was displayed.
- No agent can extend the lease, or act while it is lapsed or the system is stopped.
- An agent's permissions and budget are within its parent's.

## Open questions

Scope of the standard:

1. Instances share only layers 1 and 2, and each writes its own layer 3. Most tests come from the reference instance's layer 3. Is that what the suite certifies?
2. Does the interface version follow the charter's version, or only name it?
3. Which license covers this directory?

Callers and retries:

4. Is a bearer token per sandbox over mutual TLS the right binding? How does a sandbox get its token?
5. How long is an `Idempotency-Key` remembered?

Behaviour:

6. Who carries out a permitted action? This draft has the gateway apply subordinate changes and nothing else.
7. Charter 3.2 gives every agent a scope. Neither the policies nor this interface has one.
8. May an agent fund or retire any descendant, as the policies allow, or only its children?
9. Should an agent read its own record, balance and pending requests? Nothing gives it that today.
10. What is the review before a resume, and who else holding a role may stop the system?
11. Are check-ins, stops and approvals entries in the log? Charter 3.7 says every action and decision.
12. Is a request with no valid credential, or a malformed one, logged?
13. An over-budget create is `over_budget` and an over-budget funding is `not_permitted`. One code or two?
14. `unknown_agent` and `retired_agent` let an agent probe which agents exist. Should they?
15. Must a subordinate expire no later than its parent?
16. Should the identifier and integer limits be part of the standard?
17. Unreadable state cannot be induced from outside. Does a suite need a fault hook?
