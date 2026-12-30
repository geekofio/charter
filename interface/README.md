# Gateway interface

**Draft. Nothing here is adopted, and nothing here changes the charter or the policies.**

[openapi.yaml](openapi.yaml) is how to talk to a geekofio gateway over HTTP and JSON, from any language. Every conforming gateway serves it. [conformance.md](conformance.md) has three lists of tests. The core list tests what layer 2 requires, the interface list tests what this interface specifies, and the reference list tests the reference instance's layers 3 to 5. Every gateway passes the first two. They are written against the charter on the main branch.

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

## Awaiting the charter's text

These rules are in this draft and are not yet sentences of the charter. Their tests are marked [awaiting].

1. A stop ends the lease, so a check-in has to follow the resume. The reference implementation does this today (R4).
2. A stop ends requests nobody has answered, so each is asked again after the resume (R21).
3. When a parent's month cannot cover its subordinates, what the parent has already spent comes off first (R42).

## Changes

The interface and the suite are a shared specification: every instance uses the same ones, and they are versioned with the core. The charter's "How to read this" sets these rules.

- The specification may change so long as every earlier test still passes.
- A new or stricter test is published 60 days before it counts. In that time anyone may object that neither the core's text nor the interface requires it, and the network's deciders settle the objection.
- A test asks only for what the core says or what the interface specifies, and any other is not allowed.
- The reference instance maintains the suite until the network names a maintainer.
- A wrong test is removed or loosened only when a majority of the network's deciders say in so many words that it matched neither the core's text nor the interface, and the correction is published with their reasons. Silence does not count.
- When a change to the core takes effect, the tests of the text it replaced are retired and tests of the new text are added in the same version, and the published change lists both.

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
13. How is a test instance pointed at the suite's model and page stand-ins, which model name does it accept and what does a call to it cost? The suite could define the protocol and the model, each implementation could ship its own stand-in and declare them, or a test instance could answer model calls itself. Until this is settled no test that calls a model can run.
14. Charter 2.11 requires that a person's data can be deleted, that a request not to be contacted is recorded and that a bar on applying again is recorded, and 3.7 that a person can see what is held about them. It also keeps what the law requires and what a legal claim needs. No operation here does any of this. Which belong in this interface?
15. Once the bodies take over, a worker proposes a new top-level agent, its funding or a raise (3.2). People have no identity here, so the interface cannot say who proposed, who is active or who must take no part, and the gateway refuses `createRootAgent` and `fundAgent`. A reference instance past its handover then cannot create or raise a top-level agent through this interface, and since every agent expires it would in time have none. How should a worker be identified, and what carries the proposal?
16. A parent lowers a subordinate's allowance (3.2). The policies have no action for it, so no call here does it. Should the policies gain one?
17. The cap's limit follows collected revenue (4.7). Does the gateway compute it from its own records or does a person enter the revenue, and is the limit published beside the cap?
18. A stop halts new work and new spending (3.5). May a person create or fund a top-level agent while the system is stopped, as this draft allows?
19. In the pilot an agent reads only sources on a published list that the steward adds to (5.7). Who keeps the list here, and through which operation?
20. How does the gateway know that the bodies have taken over?
21. An agent pauses for a person when a job's projected result is worse than planned by more than 10 percent of its price (3.3). How does it say so here?
22. How does an agent offer a task to a worker?
23. Each instance publishes how much it holds against how much it owes workers (2.10). Where are those totals published?
24. Through which operation does a person record that the legal entity exists, is insured and can employ (3.4), and that the pilot has ended? The policies have a fact for the second and none for the first.
25. Monthly renewal and the 30-day and 12-month rules need a clock the suite can move. Should a test instance be able to run on a clock the suite supplies, set when it starts and moved through the stand-in, or do these stay untested?
26. When the lease lapses the gateway writes a closing entry with the dates that compute stops and the key expires (3.5). What does that entry look like here?
