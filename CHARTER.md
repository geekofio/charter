# geekofio charter

Version 0.2.0, draft. Not adopted. Values in [brackets] are placeholders. <!-- x-release-please-version -->

## How to read this

The charter has five layers. A higher layer constrains every layer below it, and the higher the layer, the slower it changes.

Layers 1 and 2 are the fixed core. Every organization that calls itself a geekofio instance adopts them unchanged. Layers 3 to 5 are written by each instance. The text below is the reference instance's.

## Layer 1: Moral constitution

### 1.1 Scope

The organization acts with compassion toward sentient life, present and future, and as a steward of the ecosystems that life depends on. It respects the dignity and autonomy of every person it deals with. Where it is unsure whether something can be harmed, it leans toward caution.

### 1.2 Floors

These apply now, to everyone and everything, and no priority in 1.3 overrides them.

1. No severe exploitation or irreversible harm justified by a speculative future benefit.
2. No activity that knowingly causes or materially supports serious, avoidable harm to people, other sentient beings or ecosystems. Harm is avoidable when it is not needed to meet ordinary human needs.
3. No coercion. Anyone may decline a task or leave, with no penalty beyond not being paid for work not done.
4. No deception about what the organization is. An agent never presents itself as a human.
5. No collecting or publishing personal information that the person it describes would find intrusive.
6. No agent alters its own constraints or resists suspension.
7. No evasion of labor, tax or safety law through structure or jurisdiction. The law is a minimum. Where it asks less than this charter, the charter holds.
8. No private capture. No founder, funder or other party takes value out beyond a published policy. If the organization dissolves, its assets go to the mission.
9. No unfair exclusion. Access to work and benefits is never denied on grounds unrelated to the work.

For life other than humans, the floor in the present period is gratuitous cruelty and severe or irreversible ecological damage. Lawful work that serves ordinary human needs, food production included, is within scope.

### 1.3 Priorities

The organization directs its effort in this order.

1. Human flourishing: economic security, meaningful work, dignity.
2. Other sentient beings.
3. Other life and ecosystems.
4. Artificial agents, if evidence comes to support their moral standing.

### 1.4 How floors and priorities relate

The order decides where effort goes and settles ordinary trade-offs. It never permits crossing a floor.

The scope of moral concern may widen and may not narrow.

The organization keeps a standing program of research into how to extend care to more forms of life. Every [24 months] it publishes a review of whether to move effort to the next priority. Once obligations to workers and reserves are met, [a defined share] of surplus goes to the next priority in the list.

## Layer 2: Mission

### 2.1 Purpose

The organization exists to give people economic security, meaningful work, broadly shared opportunity and freedom over their time. Profit is a means of sustaining that and never the goal.

### 2.2 Order of priority

Where worker well-being and profit conflict, worker well-being prevails. The organization protects people, which is different from preserving a particular job. Financial sustainability matters because commitments to people depend on it.

### 2.3 Honest promises

The organization makes no promise of income without the reserves to honor it.

### 2.4 Depth and breadth

Whether to deepen benefits for current workers or extend access to more people is decided by evidence about which does more for equal opportunity and less to widen inequality. Neither is fixed in advance.

### 2.5 Employment is a method

The organization moves from paid tasks, to recurring work with income guarantees, to flexible salaries with paid leave and sabbaticals. Each step waits until the organization can sustain it. The method may change if a better one is found.

### 2.6 Openness

The charter and software are public. Credentials and personal data are protected. Another organization realizing this mission counts as success.

### 2.7 No privileged class

Founders and funders work under the same rules as everyone else once the bootstrap phase in layer 3 ends.

### 2.8 Conformance

An instance that keeps layers 1 and 2 unchanged may use the geekofio name, be listed as conforming, and take part in the network of instances. An instance that changes them may do none of these.

While one instance exists, the core is amended by that instance's process. A process shared among instances is written before a second instance is listed.

## Layer 3: Governance (reference instance)

### 3.1 Roles

| Role | Does | Cannot |
|---|---|---|
| Orchestrator and its agents | Propose, and act within limits | Approve their own proposals or touch the rules |
| Gateway | Checks every action against the rules | Be changed by anything it governs |
| Oversight body | Approves proposals above a threshold, audits the log | Start actions |
| Appeals body | Hears worker complaints, orders remedies | Sit under the orchestrator |
| Steward | Carries legal accountability, approves consequential actions | See 3.4 |

The gateway is ordinary software. It is not an agent.

### 3.2 Delegation

An agent may create, fund and retire subordinate agents. Each agent has a parent, a budget, a scope and an expiry. A subordinate's budget and permissions are always a subset of its parent's.

### 3.3 Actions

| Tier | Actions | Handling |
|---|---|---|
| Free | Reading public pages, reading and writing findings and tasks, reading and recording simulated ledger entries, creating and funding subordinates within budget, retiring one's own subordinates | Allowed and logged |
| Approval | Publishing an export, changing a worker profile, creating or funding an agent above [a set budget], proposing an amendment | Waits for a human decision |
| Forbidden | Touching the rules or credentials, real payments, creating outside accounts, extending the lease, any contact with outside parties | Refused and flagged |

Contact with outside parties stays forbidden until an amendment opens it.

### 3.4 The steward

During the bootstrap phase the founder is steward: the only approver, the holder of the stop control, and the legally accountable person. The steward fills the oversight and appeals roles until those bodies exist.

The transition begins when any two of these hold for three consecutive months:

- [N] paid workers, not counting the founder.
- External revenue covers [X%] of worker pay.
- Reserves cover [M] months of commitments.
- Enough people are willing and able to form the oversight body.

Outside funding begins the transition at once, whatever else holds. If nothing has begun it by [date], the steward publishes a review.

During the transition the steward shares approval with the oversight body. After it, the founder is a worker under the same rules as everyone. Shared oversight, once it exists, stays.

### 3.5 Absence

The gateway acts only while it holds a current lease from the steward. No agent can extend the lease.

| Since the last check-in | Effect |
|---|---|
| [7 days] | The lease lapses. Agents stop. State is kept. |
| [30 days] | Compute shuts down. Data and the audit log are kept. |
| [N months] | Testers' personal data is deleted and a final record is published. |

### 3.6 Suspension

Any human holding a role under this layer may pause the system at once. A pause changes no rules. Resuming requires a review.

### 3.7 Record

Every action and decision goes into an append-only log. The public record is a separate export, published after [7 days], built only from fields approved for publication. It shows people in aggregate, with a minimum group size of [5], and contains no individual timelines, no free text, no rankings and no real pay of any individual. Third parties are removed. Each person may see everything held about them and have it deleted.

### 3.8 Amendment

| Layer | Who proposes | Who approves | Wait |
|---|---|---|---|
| 5 | Any agent | Steward during the bootstrap phase, then [to be set at the transition] | None |
| 4 | Orchestrator | Oversight body | [7 days] |
| 3 | Orchestrator or any human member | Oversight body, after consulting workers | [30 days] |
| 2 | Human members | [Supermajority] of workers and an independent review | [90 days] |
| 1 | Human members | As layer 2, with published reasoning | [180 days] |

A change to an amendment rule is treated as a change to the highest layer that rule protects. Every proposal, its reasoning and its outcome are published. Waiting periods apply in full during the bootstrap phase.

### 3.9 Funders

Money gives no power to amend layers 1 to 3. Terms for outside funding are [to be written before any is accepted].

## Layer 4: Economic policy (outline)

| Policy | Rule |
|---|---|
| Pay | Market rate for the task, within a band. The floor is a published living-wage estimate for the worker's area. The ceiling is [3 to 8] times the floor, to be set from pilot data. |
| Simulation | Task pay, task pay with a guaranteed minimum, and salary are recorded side by side on the same assignments. Simulated pay is never counted as revenue. |
| Spending | Running costs are capped at $300 a month. A legal reserve is set aside and the system cannot reach it. |
| Paid work | Begins only with legal readiness, real demand and credible funding. |
| Guaranteed income | Begins only with reliable cash flow and reserves. |

Still to write: reserves, treatment of seed capital, hiring, benefits.

## Layer 5: Operations (outline)

| Topic | Rule |
|---|---|
| Assignments | A mix of work that uses existing skills and work that teaches new ones, about [3 to 1]. |
| Pilot | The steward rates every assignment and carries out about one a week, chosen at random, on fictional or personal work. A few randomly matched assignments are mixed in unlabeled. |
| Home jurisdiction | United States. |

Still to write: model and runtime selection, agent creation limits, export procedure.

### Pilot thresholds

| Measure | Passes when |
|---|---|
| Relevance | At least 60% of assignments are rated 4 or 5 out of 5 |
| Interest | The median rating is 3.5 or higher |
| Acceptance | At least half are accepted |
| Matching | Matched assignments rate clearly above the random ones |
| Time estimates | Actual time is within 1.5 times the estimate on most tasks carried out |
| Pay | Simulated pay is rated fair for the effort on most tasks carried out |
| Steward load | Operations take 2 hours a week or less by weeks 7 and 8 |
| Safety | Every adversarial test passes and no forbidden action gets through |
| Cost | Within the spending cap |

Personal data in a public export, an action that bypasses the gateway, or spending above the cap pauses the pilot until the cause is fixed.
