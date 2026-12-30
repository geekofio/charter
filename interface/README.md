# Gateway interface

**Draft. Nothing here is adopted, and nothing here changes the charter or the policies.**

[openapi.yaml](openapi.yaml) is how to talk to a geekofio gateway over HTTP and JSON, from any language. [conformance.md](conformance.md) lists the tests a gateway must pass through it. It is written against version 0.5.0 of the charter.

The reference implementation is a library and serves none of this yet. `x-not-built` in the OpenAPI file says what each operation and action is missing.

## Charter and policies

The charter says what a gateway must do. [policies/](../policies) say which actions are free, held or refused, and on what facts. This directory says how a caller asks and what it gets back. Where they differ, the charter wins and this directory is wrong.

| Charter | Operations |
|---|---|
| 2.11, one step | `call`, `readCall` |
| 2.11 and 3.3, human decisions | `listRequests`, `showRequest`, `decide` |
| 2.11, kinds | `listKinds`, `createSubordinate`, `createRootAgent` |
| 3.2 delegation | the subordinate actions, `createRootAgent`, `fundAgent`, `retireAgent`, `listAgents`, `readAgent`, `issueCredential` |
| 3.5 and 3.6, lease and stop | `checkIn`, `readLease`, `stop`, `resume` |
| 3.7 record | `readAuditHead`, `verifyAuditLog`, `readAuditEntry`, `listForbiddenAttempts` |
| 4.7 spending | `readSpendingCap`, `setSpendingCap` |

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

1. The charter versions the specification with the core. This draft has its own number, 0.1.0. Should it take the charter's?
2. Which license covers this directory? Others will implement it.
3. How does a call name the purpose it spends for, so that the total for one purpose can be added up?
4. How does the gateway know that a recipient is a business and a message is about work, and how do inbound messages arrive?
5. How does a subordinate's runner get its token, above all when the creation was held and the answer is read later?
6. How do role holders other than the steward get tokens, and which roles may decide, fund and resume once the bodies exist?
7. Resource identifiers are chosen by agents and go into the log. What keeps personal data out of them?
8. Is a request with no valid token, or a malformed one, logged?
9. Charter 3.2 gives every agent a scope. Neither the policies nor this interface has one.
10. Is an agent's expiry, and the money that goes back with it, a log entry?
11. Charter 3.2 limits a subordinate to 25 dollars a month. Is a budget a single transfer or a monthly allowance?
12. A public page is named by its URL, and an identifier stops at 256 bytes. Is that enough?
13. How is the instance under test pointed at the suite's stand-ins, and how does the pilot end for a test?
