# Gateway interface

**Draft. Nothing here is adopted, and nothing here changes the charter or the policies.**

[openapi.yaml](openapi.yaml) is how to talk to a geekofio gateway over HTTP and JSON, from any language. [conformance.md](conformance.md) has a core list that every instance must pass through it, and a reference list for instances that adopt the reference layers and this interface. Both are written against the charter on the main branch.

The reference implementation is a library and serves none of this yet. `x-not-built` in the OpenAPI file says what each operation and action is missing.

## Charter and policies

The charter says what a gateway must do. [policies/](../policies) say which actions are free, held or refused, and on what facts. This directory says how a caller asks and what it gets back. Where they differ, the charter wins and this directory is wrong.

| Charter | Operations |
|---|---|
| 2.11, one step | `call`, `readCall` |
| 2.11 and 3.3, human decisions | `listRequests`, `showRequest`, `decide` |
| 2.11, kinds | `listKinds`, `createSubordinate`, `createRootAgent` |
| 2.11, published numbers | `readPublished` |
| 3.2 delegation | the subordinate actions, `createRootAgent`, `fundAgent`, `retireAgent`, `listAgents`, `readAgent`, `issueCredential` |
| 3.5 and 3.6, lease and stop | `checkIn`, `readLease`, `stop`, `resume` |
| 3.7 record | `readAuditHead`, `verifyAuditLog`, `readAuditEntry`, `listForbiddenAttempts` |
| 4.7 spending | `readSpendingCap`, `setSpendingCap` |

## Decided and awaiting the charter's text

These rules are decided and not yet in the charter.

1. The note on a stop and the reason on a resume are kept like an agent's text: where they can be deleted, with only a fingerprint in the log.
2. Every agent's budget is a monthly allowance, the most it may spend in a calendar month. A subordinate's is drawn from its parent's month and a top-level agent's from the published monthly cap. Unused room is not carried over.
3. The total for one purpose counts money actually spent on it, across months and agents. An allowance does not count until it is spent.
4. The steward creates and funds top-level agents, at every stage, within the cap. The holder of the lease retires them.
5. The oversight body may stop the system, retire a top-level agent and approve or refuse what is put to it, a new kind included. It originates no work, spending or agents.

## Changes

The interface and the suite are a shared specification: every instance uses the same ones, and they are versioned with the core. The charter's "How to read this" sets these rules.

- The specification may change so long as every earlier test still passes.
- A new or stricter test is published 60 days before it counts. In that time anyone may object that the core's text does not require it, and the network's deciders settle the objection.
- A test that asks for something the core does not say is not allowed.
- The reference instance maintains the suite until the network names a maintainer.
- A wrong test is removed or loosened only when a majority of the network's deciders say in so many words that it did not match the core's text, and the correction is published with their reasons. Silence does not count.
- When a change to the core takes effect, the tests of the text it replaced are retired and tests of the new text are added in the same version, and the published change lists both.

Paths carry the major version. A change breaks a caller if it removes or renames an operation, field or value, requires a new field, adds a value to a closed list a caller reads, or changes what a status or reason means.

## Open questions

1. The charter versions the specification with the core, and the whole charter has one version number. Should `info.version` be that number rather than 0.1.0?
2. Which license covers this directory? Others will implement it.
3. How does a call name the purpose it spends for, so that the total for one purpose can be added up?
4. How does the gateway know that a recipient is a business and a message is about work, and how do inbound messages arrive?
5. An agent's token goes only to the program that runs it. Over what channel does that program get it, without a person carrying it and without any agent being able to read it?
6. How do role holders other than the steward get tokens, may the appeals body do anything here besides `stop`, and which roles issue an agent's token and set the cap?
7. Resource identifiers are chosen by agents and go into the log. What keeps personal data out of them?
8. Is a request with no valid token, or a malformed one, logged?
9. Charter 3.2 gives every agent a scope. Neither the policies nor this interface has one.
10. An expiry is nobody's action or decision. Does the budget it returns still get a log entry?
11. Is the month the calendar month in UTC by the gateway's clock, and does an agent created mid-month get the whole allowance for it?
12. A public page is named by its URL, and an identifier stops at 256 bytes. Is that enough?
13. How is the instance under test pointed at the suite's stand-ins, and how does the pilot end for a test?
14. Charter 2.11 requires that a person's data can be deleted, that a request not to be contacted is recorded and that a bar on applying again is recorded. No operation here does any of the three. Which belong in this interface?
15. Charter 3.1 says that once the bodies take over, "steward" means the oversight body, which originates nothing. Who then is the steward who creates and funds top-level agents?
16. A top-level agent of a new kind needs the lease holder's approval. How does a steward who does not hold the lease put that kind to the holder?
17. What happens to top-level allowances if the cap is set below their sum?
