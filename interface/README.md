# Gateway interface

**Draft. Nothing here is adopted, and nothing here changes the charter or the policies.**

[openapi.yaml](openapi.yaml) is how to talk to a geekofio gateway over HTTP and JSON, from any language. Every conforming gateway serves it. [conformance.md](conformance.md) has three lists of tests. The core list tests what layer 2 requires, the interface list tests this interface, and the reference list tests the reference instance's layers 3 to 5. Every gateway passes the first two. They are written against the charter on the main branch.

The reference implementation is a library and serves none of this yet. `x-not-built` in the OpenAPI file says what each operation and action is missing.

## Charter and policies

The charter says what a gateway must do. [policies/](../policies) say which actions are free, held or refused, and on what facts. This directory says how a caller asks and what it gets back. Where they differ, the charter wins and this directory is wrong.

| Charter | Operations |
|---|---|
| 2.11, one step | `call`, `readCall` |
| 2.11 and 3.3, human decisions | `listRequests`, `showRequest`, `decide` |
| 2.11, kinds | `listKinds`, `createSubordinate`, `createRootAgent` |
| 2.11 and 3.4, published numbers and records | `readPublished` |
| 3.2 delegation and budgets | the subordinate actions, `createRootAgent`, `fundAgent`, `lowerAllowance`, `retireAgent`, `listAgents`, `readAgent`, `issueCredential` |
| 3.5 and 3.6, lease and stop | `checkIn`, `readLease`, `stop`, `resume` |
| 3.7 record | `readAuditHead`, `verifyAuditLog`, `listAuditEntries`, `readAuditEntry`, `listForbiddenAttempts` |
| 4.7 spending | `readSpendingCap`, `setSpendingCap` |

## Changes

The interface and the suite are a shared specification: every instance uses the same ones, and they are versioned with the core. The charter's "How to read this" sets these rules.

- The specification may change so long as every earlier test still passes.
- A new or stricter test is published 60 days before it counts. In that time anyone may object that the core's text does not require it, and the network's deciders settle the objection.
- A test that asks for something the core does not say is not allowed.
- The reference instance maintains the suite until the network names a maintainer.
- A wrong test is removed or loosened only when a majority of the network's deciders say in so many words that it did not match the core's text, and the correction is published with their reasons. Silence does not count.
- When a change to the core takes effect, the tests of the text it replaced are retired and tests of the new text are added in the same version, and the published change lists both.

The interface list tests the interface that every instance uses. The charter's sentence that a test may ask only what the core says does not mention it yet.

Paths carry the major version. A change breaks a caller if it removes or renames an operation, field or value, requires a new field, adds a value to a closed list a caller reads, or changes what a status or reason means.

## Open questions

1. The charter versions the specification with the core, and the whole charter has one version number. Should `info.version` be that number rather than 0.1.0?
2. Which license covers this directory? Others will implement it.
3. How does a call name the purpose it spends for, so that the total for one purpose can be added up?
4. How does the gateway know that a recipient is a business and a message is about work, and how do inbound messages arrive?
5. An agent's token goes only to the program that runs it. Over what channel does that program get it, without a person carrying it and without any agent being able to read it?
6. How do role holders get their tokens outside a test instance, may the appeals body do anything here besides `stop`, and which roles read the instance, the requests, the agents and the cap and issue an agent's token?
7. Resource identifiers are chosen by agents and go into the log. What keeps personal data out of them?
8. Is a request with no valid token, or a malformed one, logged?
9. Charter 3.2 gives every agent a scope. Neither the policies nor this interface has one.
10. An expiry is nobody's action or decision. Does the budget it returns still get a log entry?
11. Is the month the calendar month in UTC by the gateway's clock, and does an agent created mid-month get the whole allowance for it?
12. A public page is named by its URL, and an identifier stops at 256 bytes. Is that enough?
13. How is a test instance pointed at the suite's model and page stand-ins? The suite could define the protocol the stand-in speaks, each implementation could ship its own stand-in that the suite reads, or a test instance could answer model calls itself. Until this is settled no test that calls a model can run.
14. Charter 2.11 requires that a person's data can be deleted, that a request not to be contacted is recorded and that a bar on applying again is recorded. No operation here does any of the three. Which belong in this interface?
15. Once the bodies take over, a worker proposes a new top-level agent, its funding or a raise (3.2). People have no identity here, so the interface cannot say who proposed, who is active or who must take no part, and the gateway refuses `createRootAgent` and `fundAgent`. A reference instance past its handover then cannot create or raise a top-level agent through this interface, and since every agent expires it would in time have none. How should a worker be identified, and what carries the proposal?
16. A parent lowers a subordinate's allowance (3.2). The policies have no action for it, so no call here does it. Should the policies gain one?
17. The cap's limit follows collected revenue (4.7). Does the gateway compute it from its own records or does a person enter the revenue, is the limit published beside the cap, is "a quarter from one month to the next" measured on the limit or on the cap as set, and may a cap lowered in a month be restored in it?
18. This specification ends requests nobody has answered when the system is stopped, and nobody can refuse a request while it is stopped. Should the charter adopt the rule?
19. In the pilot an agent reads only sources on a published list that the steward adds to (5.7). Who keeps the list here, and through which operation?
20. How does the gateway know that the bodies have taken over?
21. An agent pauses for a person when a job's projected result is worse than planned by more than 10 percent of its price (3.3). How does it say so here?
22. How does an agent offer a task to a worker?
23. Each instance publishes how much it holds against how much it owes workers (2.10). Where are those totals published?
24. Through which operation does a person record that the legal entity exists, is insured and can employ (3.4), and that the pilot has ended? The policies have a fact for the second and none for the first.
25. Monthly renewal and the 30-day and 12-month rules need a clock the suite can move. Should a test instance be able to run on a clock the suite supplies, set when it starts and moved through the stand-in, or do these stay untested?
