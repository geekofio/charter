# geekofio charter

Version 0.12.0, draft. Not adopted. <!-- x-release-please-version -->

## How to read this

The charter has five layers. A higher layer constrains every layer below it, and the higher the layer, the slower it changes.

Layers 1 and 2 are the fixed core. Every organization that calls itself a geekofio instance adopts them unchanged. The core holds principles. Beyond the safeguards in 2.11, it holds one procedure, the rule for changing the core itself in 2.14, because a rule cannot be weaker than the lock on it.

Layers 3 to 5 are written by each instance. They hold its mechanisms and numbers. The text below is the reference instance's. Each section in those layers names the part of the core it carries out.

The interface a gateway offers and the suite that tests it are a shared specification. They sit outside the layers, every instance uses the same ones, and they are versioned with the core. The interface is HTTP and JSON and is specified in the charter's repository. The suite is a standalone program that drives any gateway through that interface and reports pass or fail against the charter. The reference software is one implementation that passes it. The suite has a test of behavior for each floor where one can be written, and it lists the floors that need human review.

The specification may change so long as every earlier test still passes. A new or stricter test is published 60 days before it counts. In that time anyone may object that neither the core's text nor the interface requires it, and the network's deciders under 2.13 settle the objection. A test asks only for what the core says or what the interface specifies, and any other is not allowed. The reference instance maintains the suite until the network names a maintainer. A wrong test may be removed or loosened only when a majority of the network's deciders say in so many words that it matched neither the core's text nor the interface, and the correction is published with their reasons. Silence does not count. When a change to the core takes effect, the tests of the text it replaced are retired and tests of the new text are added in the same version, and the published change lists both. The rules in this section for adopting the charter and for changing the specification change only as layer 2 does.

The English text of layers 1 and 2 is authoritative. Translations are aids.

The charter is adopted only when all of these hold: the pilot in layer 5 has met its pass measures as they stood when it began; outside readers, some with knowledge of labor or law, have reviewed the core and every objection has been answered in public; no placeholder remains in layers 1 and 2; and the reference software passes every test in the conformance suite.

## Layer 1: Moral constitution

### 1.1 Scope

The organization acts with compassion toward sentient life, present and future, and as a steward of the ecosystems that life depends on. It respects the dignity and autonomy of every person it deals with. Where it is unsure whether something can be harmed, it leans toward caution.

### 1.2 Floors

These apply now, and no priority in 1.3 overrides them. They bind every choice the organization makes.

1. No severe exploitation or irreversible harm justified by a speculative future benefit.
2. No activity that knowingly causes or materially supports serious, avoidable harm to people. Harm is avoidable when it is not needed to meet ordinary human needs. For other sentient beings and for ecosystems, the floor is gratuitous cruelty and severe or irreversible damage. Lawful work that serves ordinary human needs, food production included, is within scope.
3. No coercion. Anyone may decline a task or leave, with no penalty beyond not being paid for work not done. A worker may take a job directly with any customer at any time, with no fee and no restriction.
4. No deception about what the organization is. An agent never presents itself as a human.
5. No collecting or publishing personal information that a reasonable person in their position would find intrusive, unless they have agreed to it.
6. No agent alters its own constraints or resists suspension.
7. No evasion of labor, tax or safety law through structure or jurisdiction. The law is a minimum. Where it asks less than this charter, the charter holds.
8. No private capture. No founder, funder or other party takes value out beyond a published policy. A funder may get back what they put in, with interest no higher than a rate the instance publishes, and that rate is never above a general market rate for lending such as the prime rate. A funder takes nothing else: no fee, no share of income and no claim on assets. This limits what anyone takes because of their money. A funder or connected party who also works is paid as any worker is, on the same band and under the same rules. Money a customer pays above the market price counts as funding. A funder's connected parties count as that funder. They are the funder's spouse, partner, parent, child or sibling, anyone who controls the funder, and any organization that the funder, one of those relatives or that controller controls or owns a tenth or more of. The organization deals with a funder's connected parties only at the market price, and it publishes each such dealing. If the organization dissolves, its assets go to the mission.
9. No unfair exclusion. Openings are public, and access to work and benefits rests only on grounds related to the work.
10. No retaliation. No worker is penalized for reporting, in good faith, a breach of this charter or of the law.

Floors 1 to 9 protect everyone the organization deals with. Floor 10 protects workers.

Each instance publishes who cannot take part in its work and why, and reviews that list. It excludes only on grounds that the law or the work requires.

A breach forced by a lawful order is not a deliberate one. The organization complies, discloses the breach as far as the law allows, and reports it as a breach.

What is deliberate is choosing to stay where breaches are forced again and again. Where a law, or a provider complying with a law, repeatedly forces a breach of a floor, the organization moves away from that jurisdiction or provider. While it moves, the forced breach may continue for no longer than a period the instance set and published in advance, which is never more than 24 months. It is disclosed for as long as it lasts, and it ends with the move. If the move is not complete when the period ends, the organization stops the activity in that place that the breach depends on. No other deliberate breach is allowed.

### 1.3 Priorities

The organization directs its effort in this order.

1. Human flourishing: economic security, meaningful work, dignity.
2. Other sentient beings.
3. Other life and ecosystems.
4. Artificial agents.

The fourth priority applies from adoption, in its place after the first three. The organization sets no test of its own for whether artificial agents can have experiences or interests that matter morally. It follows published, independent scientific assessments of that question and reads them at each review of its priorities.

Among people, where a worker's interest and a customer's conflict and no floor is at stake, the worker's livelihood comes first, and the customer is told honestly.

### 1.4 How floors and priorities relate

The order decides where effort goes and settles ordinary trade-offs. It never permits crossing a floor.

The scope of moral concern may widen and may not narrow.

The organization keeps a standing program of research into how to extend care to more forms of life. It publishes a regular review of whether to move effort to the next priority. Once obligations to workers and reserves are met, a share of surplus goes to the next priority in the list. Each instance sets the interval, the share, and what counts as reserves being met.

## Layer 2: Mission

### 2.1 Purpose

The organization exists to give people a reliable livelihood, a real way to learn better-paid work, and a say in the organization they work in. It exists to be governed by the people who do its work. Each instance sets out in layer 3 how and when it gets there.

It also offers meaningful work and freedom over their time. Whether work is meaningful is for each worker to judge.

Profit is a means of sustaining this and never the goal.

### 2.2 Order of priority

Where worker well-being and profit conflict, worker well-being prevails. The organization protects people, which is different from preserving a particular job. Financial sustainability matters because commitments to people depend on it.

### 2.3 Honest promises

The organization makes no promise of income without the reserves to honor it. Each instance sets how many months of reserves stand behind a promise.

### 2.4 Depth before breadth

People already in the organization are brought to a living income before access is widened.

### 2.5 Employment is a method

The organization moves from paid tasks, to recurring work with income guarantees, to flexible salaries with paid leave and sabbaticals. Each step waits until the organization can sustain it. The method may change if a better one is found.

At every step a worker holds the strongest protected working status the law of their place offers, never a weaker one to save cost.

### 2.6 Openness

The charter and software are public. Everything the organization does and decides is public. The organization may itself withhold something for three reasons and no others, and it states the reason each time: to protect an identifiable person, to keep the organization's systems secure, and to keep a confidence owed to a customer about their own work.

A silence the law forces is different, and it is never a reason the organization may choose. Where the law forbids disclosure, the organization complies and publishes, as far as the law allows, that an item is withheld under legal compulsion and the date. A compelled silence is counted and reported like a compelled breach.

Another organization realizing this mission counts as success.

### 2.7 No privileged class

Founders and funders work under the same rules as everyone else once the bootstrap phase in layer 3 ends.

### 2.8 Bounded pay

No one is paid far above the rest. Every instance sets and publishes a maximum ratio between its highest and lowest pay, says whether the ratio is measured in plain money or against the local living wage, and applies it to everyone, founders and officers included. No instance sets a ratio above 10 to 1.

### 2.9 A fair hearing

Before the organization removes a worker, withholds work or benefits from a worker as a sanction, or rules on a complaint against anyone, the person concerned is told what is alleged, can answer, and is given the reasons in writing.

When a worker who wants work is offered markedly less than others who want work, the organization gives them the reason in writing, and they may take it to a hearing. Each instance sets the measure and the period.

A pause from work, on pay, while a serious case is heard is not a sanction, so long as the person is heard within a few days. Each instance sets how many.

### 2.10 Guarding workers' money

Money owed or promised to workers is counted separately from other money and is never spent on anything else. It is paid before any other creditor, as far as the law allows. Each instance publishes how much it holds against how much it owes.

### 2.11 Safeguards

Every instance runs its agents behind a gateway that meets all of these. Each instance chooses its own bodies, thresholds and periods, and which further actions it forbids or sends to a human.

- A lease and a stop. Agents act only while a human has recently renewed a lease. Any human who holds a role can stop the system at once.
- Forbidden actions. Some actions are refused and flagged. In every instance these include an agent changing the rules or its own limits, altering, deleting or withholding entries in the log or the public record, holding a credential or moving money except through the gateway and within its budget, creating or funding a subordinate whose kind allows anything its parent's does not, and deciding about a person's standing: removing a worker, withholding pay, or deciding a complaint.
- Human decisions. Some actions wait for a human, whose decision is bound to exactly what was shown to them. In every instance these include spending above a threshold the instance publishes, and creating a new kind of agent. A kind of agent is a name and the list of actions an agent of that kind may take. A human approves each kind once, and the list of kinds is public. Paying a worker what is already owed is not spending and never waits on such a decision. What agents spend on the metered services they run on, such as calls to a model, is limited by a cap the instance publishes and not by that threshold.
- A record. Every action and decision goes into an append-only log that holds no personal data. A fingerprint of the log is kept outside the system. Everything personal sits in a separate store and is deleted when the person asks, with three exceptions. What the law requires to be kept, or what is needed to bring or defend a legal claim that has been made or is reasonably expected, is kept only as long as the law requires or until the claim ends or the time to make it passes unused, and is used for nothing else. A request not to be contacted is kept as a one-way fingerprint of the address, which cannot be turned back into the address. A bar on applying again after a removal is kept the same way, as a fingerprint of the person's identity with its end date, and is deleted when it ends. The fingerprints are kept with the log and not in the personal store. A fingerprint of deleted text may stay in the log if the text cannot be recovered from it or confirmed by guessing.
- Limits. What an agent gives its subordinates comes out of its own budget, and a subordinate's permissions are always a subset of its parent's. The threshold for a human decision applies to the total spent for one purpose and not to each part. Every instance caps what its agents can spend in a period.
- One step. The gateway itself carries out what it permits, so permitting and doing are one step. Some things leave the gateway's own records, such as a call to a model, a message or a payment. For these the gateway logs its permission before it acts and the result after. It never repeats an effect whose result it does not know, and it records that the result is unknown.

### 2.12 Rules below the core

Every rule in layers 3 to 5 names the part of the core it carries out. When an instance changes such a rule, it publishes how the principle is still met. The conformance suite and review by the other instances check each instance's lower layers against the core.

### 2.13 Conformance

Only a listed instance may use the geekofio name and take part in the network of instances. The name is held for the network and licensed to each listed instance for as long as it is listed. An instance that changes layers 1 and 2 other than under 2.14 cannot be listed.

To be listed as conforming, an instance passes the conformance suite, publishes a signed statement for each floor, keeps a public record, and gives its workers a way to report a breach to the network. An instance of any size may be listed, and it is listed only when the network's deciders find that it meets every requirement. An instance that hollows out a protection beneath the core loses its listing.

The network's deciders decide listing and removal by majority, with published reasons. They also review changes to the core, rule on tests, write and change the network's document, and receive workers' reports of a breach. While three or more listed instances have twelve active workers, those instances are the deciders, each with one voice. Whenever fewer than three do, the outside readers are the deciders, and each listed instance with at least five active workers has one voice, given by the majority of its own readers. No voice takes part in a decision about its own instance. While there is only one instance, its readers decide at any size and say so, and the first instance is listed when they find that it meets every requirement.

A removal proposed after a change to the core was published takes effect only when the vote on that change is finished or the change lapses.

Instances are independent. They share only the core, the list of conforming instances with their review of one another, the shared specification, and the network's document of listing forms and procedures, which may add procedure and no obligation. Each change to it is published.

### 2.14 Changing the core

Once adopted, layers 1 and 2 change only by a vote in an instance that has twelve active workers both on the day the change is published and on the day of the vote. Until an instance has twelve, and whenever none does, the core is frozen, except for a correction as set out below.

A worker is a person the instance employs to do customer or coordinating work. Testers and unpaid contributors are not workers. A worker is active if, in the last six months, they did at least 40 hours of paid work, or did at least 8 hours of paid work and had a request for work on record for at least three of those months with fewer hours offered than they asked for. A person is a worker from their first paid task until they resign or are removed after a hearing. The workers who may vote on a change are those active on the day it is published, and turnout is counted against that list.

A change to layer 2 needs three quarters of the votes cast by an instance's active workers, and the votes cast must be more than half of that instance's active workers. A change to layer 1 needs three quarters of all of an instance's active workers.

A change also needs independent review by the network's deciders under 2.13. Review is advice. The reviewers publish it, and a change cannot go to a vote until each objection published within the 60 days has a published answer, written by whoever proposed the change. That includes an objection from an instance that has no vote. Reviewers cannot block a change.

Each instance has three to five outside readers. They are people who are not workers, founders, funders or customers of the instance and are paid nothing by it beyond expenses. At least one has knowledge of labor or law. Their names and their reviews are published. A reader has 60 days to publish a review, and one who has not published by then is treated as having no objection. Readers serve a term of two years and may be invited again. The instance's steward invites them until its workers have elected a body to do so.

A change to layer 2 waits 90 days. A change to layer 1 waits 180 days and is published with its reasoning. A change not voted within 12 months of its publication lapses and must be published again.

Where there are two or more instances, a change must pass in every listed instance that has twelve active workers. An instance with fewer is bound by the core. It may review a proposed change and have its response published. It does not vote on the change, is not counted toward it, and cannot block it.

While the core is frozen, one kind of change is allowed. A correction may fix an error of fact, or resolve a contradiction by keeping whichever reading protects people more. Every voice among the network's deciders confirms it in public in so many words, and silence does not confirm it. It is published with their reasons, and it waits 90 days.

A change to any sentence of 2.14 is a change to layer 1.

## Layer 3: Governance (reference instance)

### 3.1 Roles

Carries out 2.1, 2.9 and 2.11.

| Role | Does | Cannot |
|---|---|---|
| Orchestrator and its agents | Propose, and act within limits | Approve their own proposals or touch the rules |
| Gateway | Checks every action against the rules and carries out what it permits | Be changed by anything it governs |
| Oversight body | Approves proposals above a threshold, new kinds and top-level agents, audits the log, rules on floor 2 | Originate work, spending or agents |
| Appeals body | Hears worker complaints, orders remedies, decides removals | Sit under the orchestrator |
| Steward | Carries legal accountability, approves consequential actions | Hold the role alone once the bodies exist |

The gateway is ordinary software. It is not an agent.

The oversight body is workers elected by workers. The appeals body is workers elected for that purpose, and is separate from the oversight body. Each has three members elected for two years, and nobody sits on both. An empty seat is filled by election within 30 days. If the oversight body falls below two members, a remaining member holds the lease until the election, and if there is none the longest-serving active worker does. If fewer than six workers will serve, the oversight body is seated first with as many as will serve, at least two, and the outside readers hear appeals until an appeals body can be seated. A body one member short may still decide.

Once the bodies take over, the oversight body holds the lease and the stop control. Ending and approving are not starting: the oversight body may stop the system, retire a top-level agent or lower its allowance, and approve or refuse what is put to it, including a new kind, a new top-level agent and its funding, but it does not originate work, spending or agents. The limit on originating applies to the oversight body once it exists, not to the steward who fills its role before then. It names one of its members to check in, and any member may. From then on, the steward in this charter means the oversight body, and it invites the outside readers. The steward and the oversight body act through the legal entity once it exists, and the appeals body decides appeals independently of both.

### 3.2 Delegation

Carries out 2.11.

An agent may create subordinate agents. It funds and retires only the ones it created itself, and it reaches an agent further down by asking the one in between. Each agent has a kind, a budget, a scope and an expiry, and each subordinate has a parent. What a subordinate may spend, and its permissions, are always within its parent's.

Every agent's budget is a monthly allowance, a ceiling on what it may spend in a calendar month. A subordinate's is drawn from its parent's budget for that month, and a top-level agent's from the monthly cap the instance publishes in 4.7. Unspent room does not carry over to the next month. An allowance, once given, renews each month until it is lowered or withdrawn, or the agent is retired or expires. A parent lowers a subordinate's allowance. The holder of the lease may lower or withdraw a top-level agent's at any time, which is ending and not starting. Giving an agent an allowance sets that much of its parent's budget for the month, or of the cap for a top-level agent, aside for it. No more can be given out than is there, and nobody else can spend what is set aside. When a parent's month cannot cover its subordinates' allowances, they are covered in the order the agents were created, the one created first being covered first, each only as far as what remains after what the parent has itself spent that month. Top-level agents are covered the same way when the cap is lowered below their allowances. A shortfall retires no one: an agent that is not covered has no room to spend that month and is covered again when there is room.

The holder of the lease retires a top-level agent. Retiring an agent also retires every agent below it, whoever retires it. What was set aside for the retired agent this month, less what it and every agent below it have spent, goes back to its parent's budget for the month. A top-level agent has no parent, so it goes back to the cap for the month. An agent that reaches its expiry without being retired is treated as retired. Every agent below it ends too, and the unused room goes back as it does on retiring.

Creating an agent of an approved kind is free within budget. Creating one of a kind not yet approved waits for a human. The holder of the lease approves each kind once, whoever that is. It is usually the steward during the bootstrap phase and the oversight body after it. A kind never changes: once it is approved, its list of actions is fixed. A different list is a new kind, with a new name, and the holder of the lease approves it afresh. Agents of the earlier kind keep the earlier list. A stop ends the approval of a kind that no agent has yet been created under, and the holder of the lease approves it again before one is. The holder of the lease may retire a kind that no active agent has. No agent is created under a retired kind, and its name is never used again. An agent's request for a subordinate whose kind allows anything its own does not is refused. A more capable agent comes into being only as a new top-level agent, by people's decision, never by an agent. During the bootstrap phase the steward creates and funds top-level agents. Once the bodies take over, an active worker, as 2.14 defines one, proposes a new top-level agent, its funding, or a raise in its allowance, and the holder of the lease, usually the oversight body, approves or refuses it. If no worker is active, any worker on record may propose. Whoever proposed any of these takes no part in deciding it, whether a member of the oversight body or any other holder of the lease. If that leaves nobody to decide, or nobody holds the lease, the proposal waits until someone else can decide. Existing agents are not affected by the wait. Approving is not originating. Every top-level allowance stays within the cap in 4.7.

An agent may give a subordinate a budget of up to 25 dollars a month without asking. More needs a human. The total for one purpose under 3.3 is the money really spent on it by all the agents working on it, and a task's total runs across months. The metered services agents run on, such as model calls, do not count toward it. An allowance is only a ceiling and does not count until it is spent. A person is asked at the moment real spending on one purpose would pass the line in 3.3. Creating or funding a subordinate never waits on that total.

### 3.3 Actions

Carries out floors 4 and 6, and 2.1, 2.3 and 2.11.

| Tier | Actions | Handling |
|---|---|---|
| Free | Reading public pages, reading and writing findings and tasks, reading and recording simulated ledger entries, creating and funding subordinates of an approved kind within budget, calling a model, within the cap in 4.7, retiring one's own subordinates, writing to a business about work, replying to anyone who writes to the organization about work | Allowed and logged |
| Approval | Publishing an export beyond the public record, adding a field to the public record, changing a worker profile, creating a new kind of agent, creating or funding an agent above 25 dollars a month, any spend that takes the total for one purpose over 25 dollars, any new recurring charge, the first contract with a new customer, proposing an amendment | Waits for a human decision |
| Forbidden | Touching the rules or credentials, altering, deleting or withholding entries in the log or the public record, moving money except through the gateway, creating outside accounts, extending the lease, writing first to a private individual who is not a worker or a tester, any contact with the press, a regulator or a court, starting a voice call, deciding about a person's standing, creating or funding a subordinate whose kind allows anything its parent's does not | Refused and flagged |

Every model call is checked and logged. The metered services agents run on, such as model calls, are counted against the cap in 4.7 and are not a spend under the 25 dollar line.

When a human approves an action and the lease has lapsed before the gateway can carry it out, the approval is kept. The gateway carries the action out when the lease is current again, unless the request has expired by then. A stop is different. An approval of an action that has not been carried out when the system is stopped is void. An approval given while the system is stopped is also void, and so is a request nobody has answered. Each must be asked for again after the review and the resume. The decision to resume is not affected.

An agent's attempt to amend layer 1 or 2 is flagged like a forbidden action.

An agent makes a real payment only through the gateway, within its budget and the 25 dollar line. Spending is for one purpose when it is for the same task, or goes to the same supplier within a calendar month. Pay owed to a worker is an obligation and not a spend. It is paid on payday whatever its size, and no person approves each payment.

Agents decide, with no human approving each one, which task to offer to whom, what a task pays within the band, whether delivered work is accepted, and which customers and work to take on, except a new customer's first contract. Profile changes still go to a human, and agents never remove anyone. Agents never do paid customer work in place of a person. They find, match and coordinate, and people carry out every task a customer pays for, using whatever tools they choose.

An agent pauses for a person's decision when a job's projected result is worse than planned by more than 10 percent of its price. Planned subsidy counts against the yearly limit in 4.3.

Agents may write to a business about work: to find it, sell it and deliver it. They may reply to anyone who writes to the organization about work. A person who trades alone counts as a business only at a contact they publish for that business. Writing first to a private individual who is not a worker or a tester, and any contact with the press, a regulator or a court, goes through a person. Agents start no voice calls. Contact opens when the pilot ends.

Every message from an agent says it is from software acting for the organization and names a person to reach. That person takes over when the other party asks for one, makes a complaint, or raises the law, the press or a regulator. Being that person is paid coordinating work, offered like any other to workers who want it. Until someone takes it, the steward does it, or a member the oversight body names once it has taken over.

A message to someone outside the organization also says how to stop further messages, and it meets the law where the recipient is. Anyone outside the organization who asks not to be contacted is never contacted again by any agent. An unanswered first message gets one follow-up and no more. Agents send no more than 20 first messages in a day, and the gateway refuses the rest.

An agent offers a customer a start date that a current worker can meet, or one that allows for an opening under 5.4.

When selling, an agent may state any fact about the organization that the charter or the public record shows, and it links to the source. It makes no claim about results, such as pay or quality, until the figures are published.

The first contract with a customer the organization has not worked for waits for a person's decision. Agents agree later work with that customer on their own.

Every customer is told that agents find, match and coordinate the work and that people carry it out. No disclosure is required for each task of the tools a worker used.

For each coordinating task agents do, the instance publishes what it measures and the level below which a person takes over. The oversight body reviews the figures each quarter and decides, or the steward before it exists. A task that agents do badly by that measure is done by a paid person until agents improve, and that person is told at the start that it is temporary. A worker who prefers recruiting, scheduling or account work may take such a job.

### 3.4 The steward and the transition

Carries out floor 7, 2.1, 2.3 and 2.7.

During the bootstrap phase the founder is steward: the only approver, the holder of the stop control, and the legally accountable person. The steward fills the oversight and appeals roles until those bodies exist, and says so publicly.

Before the pilot ends, a legal entity exists, is insured and can lawfully employ where its workers are. A person records that this is so, and the record is published. Until then agents are refused real payments, contracts and outside messages, and nobody takes on a worker, charges a customer or takes outside money for the organization. The metered services agents run on, such as model calls, are not real payments in this sense.

The transition begins with the first outside dollar, whether from a customer or a funder. It also begins when there are twelve active workers, if no outside dollar has arrived. The founder's own money is not outside money.

Until the bodies take over, the founder continues as steward and says so publicly. Reaching twelve completes the transition: within 90 days the workers elect the oversight body and the appeals body, and those bodies take over. The handover happens once the oversight body is seated. The election goes ahead even if the number falls below twelve in the meantime. The bootstrap phase ends when the bodies take over.

If twelve has not been reached 24 months after the first outside dollar, the steward publishes why and what would change it, and does so again each year. That account forces nothing, and it says that the review in 3.12 still applies.

After the bootstrap phase the founder is a worker under the same rules as everyone. Shared oversight, once it exists, stays.

### 3.5 Absence

Carries out floor 6 and 2.11.

The gateway acts only while it holds a current lease from the steward, except to pay what is already owed. No agent can extend the lease.

| Since the last check-in | Effect |
|---|---|
| 7 days | The lease lapses. Agents stop. State is kept. |
| 30 days | Compute shuts down. Data and the audit log are kept. |
| 12 months | Personal data becomes unreadable. The do-not-contact fingerprints are kept and pass with the assets. |

A lapsed lease or a stop halts new work and new spending. It never halts paying what workers are already owed. The gateway keeps paying earned hours on each payday until compute shuts down, and pays out everything owed before it does. No lapse, stop or shutdown ends a duty the law puts on the organization, and people carry those out whether or not the gateway runs.

The data becomes unreadable through a key that expires when check-ins stop. No person and no job has to act for that. The public record is published entry by entry with no approval, so no one has to publish it at the end. When the lease lapses, the gateway writes a closing entry that gives the dates compute stops and the key expires. Entries not yet published when compute stops are published then, and the record as it stands is the final record.

If the founder is permanently unable to continue during the bootstrap phase, there is no successor. The organization ends as this section describes. The founding documents name one person, published, for the winding up and nothing else. That person sees that owed pay is paid, passes the assets as 3.12 sets out, keeps and then deletes the records the law requires or a legal claim needs, and hands over the name and accounts as 3.12 sets out. They cannot renew the lease, approve anything or restart the organization.

### 3.6 Stopping and resuming

Carries out 2.11.

Any human holding a role under this layer may stop the system at once. A stop changes no rules, and pay already owed still goes out as 3.5 sets out.

A stop ends the lease. Resuming requires a review, and agents act again only after a fresh check-in. Once the bodies exist, resuming needs the oversight body's decision after its review.

### 3.7 Record

Carries out floor 5, 2.6 and 2.11.

Every action and decision goes into an append-only log. Approvals, funding and stops by a person are entries in it. Routine check-ins are not.

What an agent writes, such as a finding or a task, may hold something personal. Its text is kept where it can be deleted. The log keeps only a fingerprint, so the record that something was written remains when the content is removed. Free text a person gives the gateway, such as a note or a reason when they stop or resume the system, may name someone. It is kept the same way.

The public record is built automatically from fields, and every field is public unless one of the three exceptions in 2.6 applies to it. A human checks each field once against those exceptions before it is added, the steward now and the oversight body once it takes over, and may hold it back for no other reason. A field the law forbids publishing is withheld and marked as 2.6 requires. The list of fields is public, and a field held back is listed with the exception that applies. A field leaves the public record only when a human decides that one of the three exceptions now applies, and the removal is listed in the same way. What was already published stays published. What the organization and its agents did, meaning actions, decisions, refusals and money in and out, is published entry by entry, 7 days after each entry is written, and no person approves each publication. Anything about workers appears only as totals for each quarter, with a minimum group size of 5. The record contains no individual timelines, no free text, no rankings and no real pay of any individual. Third parties are removed.

While there are fewer than five active workers, the public record publishes nothing that concerns a particular worker: no totals, no counts of offers, checks, hearings or removals, and no worker's report. Money is published as quarterly totals and not entry by entry: income, what any founder or funder took, reserves and total spending, with pay folded into total spending. A breach by the organization is still published when found, described without the worker. Everything held back goes to the outside readers in full, and is published as totals once there have been five active workers for a quarter. Entries about customers, refusals and rules are still published one by one. The two totals in 4.8 are the one thing published about workers' money.

Inside the organization, the oversight body sees individual pay so that it can audit it. Everyone else sees the rules and the spread, lowest, highest, median and ratio, with no names. With fewer than five active workers they see the rules, the band and the ratio, and no amounts.

Each worker reports their own hours and is believed. The organization pays on that record, and a dispute goes to the appeals body.

A worker sees only pay that is real. Simulated pay stays in the ledger and in reviewed exports and never appears on a worker's screen.

The system observes only what a worker submits: the finished work and what they choose to report. It keeps no timing, no customer ratings against a worker and no derived patterns. Agents see a minimal profile under a pseudonym, which the worker can read and edit, and the gateway refuses a model call that carries fields outside it.

A worker knows when a decision about them is an agent's and which agent made it, and can see why, from what the agent used.

Each person may see everything held about them and have it deleted. There are three exceptions, as 2.11 sets out. A request not to be contacted and a bar on applying again are each kept as a fingerprint. Records the law requires are kept for as long as it requires and no longer. What a legal claim needs, made or reasonably expected, is kept until the claim ends or the time to make it passes unused. Both are held apart and used for nothing else, and they outlast the key in 3.5 for that time only. Each worker is told which records these are and for how long.

Model services are used only on paid terms that exclude training on this data by default. The organization never opts in to sharing data, never sends feedback containing it, and never uses free or preview services for it. If a provider's terms change, use of that provider stops until a decision is made.

### 3.8 Amendment

Carries out 2.12 and 2.14.

| Layer | Who proposes | Who approves | Wait |
|---|---|---|---|
| 5 | Any agent or any worker | Steward during the bootstrap phase, then the oversight body | None |
| 4 | Orchestrator or any worker | Oversight body | 14 days |
| 3 | Orchestrator or any human member | Oversight body, after consulting workers | 30 days |
| 1 and 2 | Human members | As 2.14 sets out | As 2.14 sets out |

A change to an amendment rule is treated as a change to the highest layer that rule protects. Every proposal, its reasoning and its outcome are published. A change to a rule in layers 3 to 5 is published with how the principle it carries out is still met. Waiting periods apply in full during the bootstrap phase.

Until a second instance is listed, the outside readers of 2.14 also review changes to layers 3 to 5.

### 3.9 Funders

Carries out floor 8, 2.6 and 2.7.

Money gives no power to amend any layer.

Every funder accepts four terms: no seat and no vote that comes from the money, no return beyond what is published, publication by name and amount, and a limit on any one funder's share. From the first time customer revenue in the last 12 months passes 100,000 dollars, no single funder provides more than a third of income, and the limit never lifts again. Income is everything received in the last 12 months, from customers and from funders, and the founder's gift is counted in that total. Before that, any funder may give any share. Funders under common control count as one. A loan is repaid without interest.

Customers are not funders. Customers buy and funders give. The four terms apply to grants, donations, loans and investment, and to whatever part of a price is above the market rate.

The founder is paid as a worker on the same band once paid work begins, and receives nothing else. Money the founder put in before that is a gift. It is published by amount, like any funder's, and it is not counted toward the one-third limit.

### 3.10 Hearings and removal

Carries out floors 3, 9 and 10, and 2.9.

Nobody is removed without being heard. The charter makes no promise of continued work and lists no permitted grounds for removal. A removal rests on a ground related to the work or required by law. It is never for reporting a breach in good faith, for declining a task, or for organizing. The appeals body hears the person, decides by majority, and gives them its reasons in writing. Before the appeals body exists, the steward hears the person, decides, gives them the reasons in writing, and says so in the record.

In a serious case, where continuing could harm someone, a member of the oversight body may pause a worker at once, or the steward before that body exists. The appeals body hears the worker within 3 working days, or the steward before it exists, and the pause ends unless it is confirmed then. Nobody is paused twice on the same facts. A paused worker is paid their average paid hours over the last 12 weeks, or 16 hours a week at their usual rate if that is more, up to 32 a week. The case is reviewed every 14 days. The aim is to finish within 30 days, and passing 60 needs a written reason.

A customer who mistreats a worker is dropped after a finding by the appeals body, or by the steward before it exists. Before the finding the customer is told what is alleged and can answer, and is given the reasons in writing.

Over any 8 weeks, a worker who asked for hours and was offered less than half the average hours offered to all workers who asked for hours is given the reason in writing without asking, and may take it to the appeals body. An offer counts only if it is for a kind of work the worker said they want, needs a skill they stated, falls within their stated times, and was made to them directly. A posting inside is not an offer. With fewer than three workers asking for hours, any worker may ask for the reason at any time.

Ending a worker's future work is a removal.

Any worker can report a breach of this charter or of the law, in confidence, to the appeals body, to the listed instances or to the outside readers. Whoever receives the report publishes it and its outcome without naming the worker, within the limits of 3.7 while there are fewer than five active workers.

The organization welcomes unions and stays neutral. It never opposes, delays or discourages organizing, and it recognizes a union the workers choose.

### 3.11 The floors in practice

Carries out floors 2 and 7, 1.2 and 2.6.

Floor 2 is applied through a published list of work the organization will not take. The list starts empty and grows only from published rulings on real cases. Anything an agent is unsure about is ruled on, and each ruling is published. The steward rules until the oversight body takes over, and that body rules from then on. The list binds this instance only.

A floor crossed by the organization's own doing is published when found, and the breach stops then. What already happened is made right within 30 days. If it is not, the activity that caused it stops. If the same floor is crossed and not made right a second time, the organization stops and says so.

For the move described in 1.2, this instance's limits are these. Repeated means a second breach for the same cause, or one forced breach that has lasted a year. A floor may be breached during a move for at most 12 months. Both are published in advance and may only be shortened.

### 3.12 When the organization stops

Carries out floor 8 and 2.3.

Three years after the first worker, the organization reviews three things: whether it pays the floor reliably, whether it has twelve active workers on the day of the review, and whether people take the work and stay. If it fails any of them, it publishes a plan. If it still fails at five years, it winds down and says so.

Paying the floor reliably means that payroll ran in each of the last 12 months with no pay period missed or short. People are leaving when more than half of those who started went 6 months in a row with no paid hours within a year of starting.

On dissolution, assets go to another conforming instance. If there is none, they go to a charity that gives money or work directly to people in need. It is named in the founding documents and the public record, and the name changes only by ordinary amendment. If the named charity cannot receive the assets or declines them, they go to another charity of the same kind chosen by the oversight body. What is owed is paid before any assets pass, as the law requires, and workers' pay comes before other creditors as far as the law allows. After the bootstrap phase the oversight body winds the organization up.

In a form governed by its workers, members share pay and never the assets. Workers govern and are paid within the band. Surplus is used as 4.4 sets out. Members hold no saleable share and cannot vote to divide the assets. This is written into the founding documents.

The organization takes a legal form in which those who work govern directly, with no independent board. The form is chosen with legal advice before the first worker is taken on, and the choice is published. Workers govern directly from the day the bodies take over.

The name, domains, repositories and accounts pass to the organization as soon as it legally exists. Until then the founder holds them in trust. The name is registered as a mark where legal advice says to, and this instance holds it for the network until the network has a holder of its own.

### 3.13 Listing

Carries out 2.4, 2.6 and 2.13.

This instance publishes its pay and reserve figures each year, within 5 months of the year's end, within the limits of 3.7. The forms and procedures behind the listing requirements are set out in the network's own document.

Admission is never closed. Places open by the rule in 5.4, and each quarter the organization publishes the hours asked for, offered and taken, and how many places opened. With fewer than five active workers it publishes only how many places opened.

Outside contributors are invited once the conformance suite exists.

## Layer 4: Economic policy (reference instance)

### 4.1 Pay

Carries out 2.2, 2.5 and 2.8.

Pay is the market rate for the task, within a band. Both ends of the band are local to where the worker lives.

The floor is the published living wage for the worker's area, scaled by 40 over 32, so that 32 hours a week is a living income. The floor is an hourly rate. No hours are promised until a guarantee exists, and closing that gap is what the guarantee reserve is for.

The ceiling is 5 times the local living wage. This instance's ratio is measured against each person's own local living wage: nobody is paid more than 5 times it and nobody less than the floor. The ratio is published in those terms. The band is 4 to 1 in what pay can buy. Amounts in dollars can differ more between places.

The organization's claim to efficiency has two parts. No one is paid far above the rest and nobody takes profit. And agents find, sell and coordinate the work for less than staff would cost, by an amount that 4.3 measures and does not assume.

The band limits the hourly rate while work is by the task. It moves to annual income when recurring work and salaries begin. Where the law gives a worker more than this charter does, the law's terms apply, and the pay ceiling and ratio are measured on the base rate.

When a task's market rate is above the ceiling, the organization takes the work and pays the worker the ceiling. The excess is income like any other, and what is left of it at the end of the year is surplus, used as 4.4 sets out. A worker held at the ceiling may go direct to the customer for the full rate.

In the United States a person doing paid tasks is an employee from the first task.

### 4.2 Every hour is paid

Carries out floor 7 and 2.9.

Every reported hour is paid on the regular payday, including work that fails a check and hours over a budget. A failed check never reduces, delays or takes back pay.

Hours that were never worked are still paid when reported. The organization recovers that money only through a repayment the person freely agrees to, or through a court.

The response to poor work is feedback, different work, or, after a hearing, ending future work.

### 4.3 Work below the floor, and prices

Carries out 2.2 and 2.3.

Work whose market wage is below the floor is taken, and the worker is paid the floor. The difference is a subsidy from the margin on better-paid work. Subsidized work is taken only from verified customers. A verified customer is a registered business whose identity a person has checked and which has paid at least one invoice in full.

Total subsidy in a year is at most 2 percent of the last 12 months' revenue. Until there is revenue it is zero. Subsidy may draw on general reserves. It never draws on the workers' account in 4.8 or on the guarantee reserve in 4.4.

A price is never made low by paying anyone less than the floor, so subsidized work may be sold at market within the subsidy limit. A discount on ordinary work may not exceed 20 percent of the measured saving against the organization's own cost of coordinating without agents. The saving is measured twice by the same comparison, with one task in five coordinated by hand. In the pilot, where nothing is billed, it is the difference in the time and cost of coordinating each task. Over the first six months of paid work it is the difference in the cost of coordinating for each dollar billed, and a discount rests on that second figure. Until both measurements exist, prices stay at market.

At least 80 percent of any measured saving goes to workers' pay, reserves and the pool. At most 20 percent may be used to lower prices.

### 4.4 Surplus

Carries out 1.4, 2.3 and 2.4.

Subsidy within the limit in 4.3 is a cost of the work and is paid during the year. Surplus is what is left at the end of the year, and it is used in this order.

1. 30 percent goes first into a reserve that only a guarantee can use.
2. Once reserves cover 12 months of every promise and the first guaranteed minimum has been offered, 5 percent goes to the next priority in 1.3. This rises to 10 percent once every worker who wants a guarantee has one. Before then nothing goes to the next priority.
3. The rest is the pool. The pool pays for learning first and then raises the lowest pay.

Reserves must cover 12 months of every promise before a guaranteed minimum or a salary is offered. Guaranteed income begins only with reliable cash flow and those reserves.

Before a guarantee exists, the organization owes a worker it has no work for nothing beyond their place, pay for work done and the time they have accrued. It says so plainly at the start.

The review in 1.4 is published every 24 months. The research program in 1.4 is paid for from the next priority's share. Until that share exists, the program is this review and nothing more.

### 4.5 Benefits

Carries out 2.1 and 2.3.

Sick time accrues at 1 hour for every 25 worked, up to 56 hours a year, and up to 80 hours carry over. Where local law gives more, the law applies.

Paid learning time accrues at 1 hour for every 50 worked. Course fees of up to 1,000 dollars a year for each worker are paid when the pool allows. If the pool cannot cover every request, it is shared equally among those asking.

The organization offers health coverage, or money toward it, as soon as the law requires it or the pool can pay for it after reserves, whichever comes first. Until then every worker is told plainly, before taking work, that it offers none.

### 4.6 Work and what is made

Carries out floor 1 and 1.3.

Ownership of what a worker makes follows the contract for each task. It usually passes to the customer. What a customer is owed when work fails is whatever that contract says.

Unpaid contribution is welcome on the charter and the open software. It is never accepted on anything a customer pays for.

### 4.7 Spending and simulation

Carries out 2.3 and 2.11.

All money agents spend through the gateway, on model calls, metered services and payments, is capped each month. The cap is at most 300 dollars, or 5 percent of the average monthly revenue collected over the last three months, whichever is higher. Collected revenue is money received for work delivered, less refunds and disputed amounts. It leaves out payment in advance for work not yet delivered and money passed on to suppliers. The cap rises by no more than a quarter from one month to the next. The holder of the lease sets the cap at or below that limit and publishes it. Pay owed to workers is not spending and is not counted against the cap. Costs a person commits to, such as insurance, a payroll service, legal advice and accounting, sit in a separate budget that the steward approves and publishes, and the oversight body once it takes over. A legal reserve is set aside and the system cannot reach it.

Task pay, task pay with a guaranteed minimum, and salary are recorded side by side on the same assignments. Simulated pay is never counted as revenue.

Paid work begins only with legal readiness, real demand and credible funding.

### 4.8 Workers' money

Carries out 2.10.

Money owed or promised to workers sits in its own account. It holds pay earned and not yet paid, and accrued sick and learning time. A guarantee, once offered, is backed separately by the guarantee reserve in 4.4, at 12 months of what was guaranteed. Agents can pay from it only as pay, and it is paid ahead of every other cost. The two totals for this account, what is held and what is owed, are published each quarter at any number of workers. Guarantees are shown separately against the guarantee reserve. Every worker is told, on joining a group of fewer than five and whenever the group falls below five, that the owed total will show roughly what they are due.

## Layer 5: Operations (reference instance)

### 5.1 Offers

Carries out floors 3 and 5, and 2.1.

Workers set when they can be offered work. Agents never offer or send a message outside those times.

Agents offer and never instruct. An agent may offer a task and say what is needed. It never sets how, when or at what pace a person works, and it never chases them.

Declining never needs a reason, and a decline never reduces what is offered. No task is due with less than 24 hours' notice. Nobody works more than 32 hours a week.

Agents act only on what a worker has stated. A worker says what kinds of work they want and do not want, and how much work that teaches something new. Agents remember only that and never infer from behavior. After a decline, an agent may ask whether to stop offering that kind of work.

Agents keep no scores and no rankings. They use no rewards, streaks, urgency or comparison.

### 5.2 Due dates

Carries out floor 3 and 1.3.

A due date is part of the offer. Before it, an agent never checks progress and never reminds.

When a due date passes with nothing submitted, the agent asks once whether the worker is still doing the task, wants more time, or wants to hand it back. That one question is not chasing. With no answer in 24 hours, a person contacts the customer and the task is offered again. Hours already worked are paid.

### 5.3 Hours and checks

Carries out 2.9.

Each task carries an hours budget agreed before it starts, and hours within it are paid without question. A short note is needed when hours pass 110 percent of the budget, or one hour over it, whichever is more. Hours over the budget are paid. Going over without a note is raised with the worker respectfully and, if repeated, referred to a person like any failed check.

A failed automated check goes first to the worker to correct or explain. A repeat is referred to a person. That person decides whether to withhold subsidized work while ordinary work continues, and may not withhold without having read the worker's account, including anything the worker adds on referral. The worker is told what the check found before the decision, and is given the decision and its reasons in writing. An agent may gather what was checked. It does not make the decision. A referral never stops offers, and subsidized work is withheld only once the decision is made. The decision says for how long, up to 3 months, and after that the work is offered again without the worker asking. The decision is due within 7 days of the referral, and if none is made the referral lapses.

A random 5 percent of tasks are quietly done twice. Each result is checked against the task's stated criteria and never ranked against the other. Workers know the practice and the rate in advance. Thirty days after a task is paid, a worker can see which of their own tasks were checked and the outcome against the criteria. They do not see the other person's work.

When both results are sound, nothing is kept beyond the fact that the task was checked. The organization keeps three things about a worker's checks and nothing else: each failed check together with what the worker said about it, each time hours went over the budget without a note, and the fact that a task was checked twice. Each is deleted after 6 months unless a legal claim needs it, as 3.7 sets out, and a repeat means a second within those 6 months. The worker can see all of it at any time, except which task was checked twice, which shows 30 days after it is paid. This is a narrow, stated exception to the rule in 3.7 that the system keeps only what a worker submits.

### 5.4 Openings and spare work

Carries out floor 9, 2.4 and 2.7.

For depth before breadth, a worker has enough when they got the hours they asked for, up to 32. Hours asked for are believed.

Work that nobody has taken is posted for 7 days where every current worker can see it. Workers who said they want more hours are told when something is posted, within the times they set. The record of untaken work is kept by task, with no name: only that the task was offered inside and not taken by the deadline, and its hours.

Posted work that no current worker accepted in those 7 days is added up, together with work that was accepted and then handed back or left past its due date with no answer. Before a place opens, workers who are short of hours are offered paid learning time toward that kind of work, and the customer is asked whether the timing can move. If nobody takes that up within 7 days, one place opens for each 16 hours a week of the work that is expected to last at least 8 weeks. Smaller or shorter amounts stay posted inside and are offered again. Depth before breadth is met by offering first: every current worker short of hours sees the work and can take it before anyone new is admitted. Work counts once a customer has signed a contract for it. The first places open when paid work begins. The opening is published with its requirements for 14 days. Applications received in those 14 days count as arriving together and are chosen among by lot. After that, applicants are taken in the order they apply.

Who may apply rests on five things only, and this is the list that 1.2 asks for. A legal right to work and being an adult, because the law requires them. A skill the work needs, as stated by the applicant, because the work requires it. Living where the organization can lawfully employ, because it can employ only where it is registered. And not being inside a period set when the person was removed, by the appeals body or by the steward before it exists, which is at most 2 years and comes with its reasons. The reasons say why the work or the law requires the bar, and it covers only the kind of work the removal was about unless they say otherwise. The list is reviewed in the 24-month review in 4.4, and the review is published.

Early workers have no standing later ones lack. Hours are offered by stated preference and availability, never by length of service.

### 5.5 Footprint

Carries out 1.1.

The organization measures and publishes the energy and emissions of its own computation.

### 5.6 Home jurisdiction

Carries out floor 7.

United States.

### 5.7 Pilot

Carries out 2.3.

Temporary. These rules end when the pilot does.

Agents find real tasks on public pages only and contact nobody. They read only sources on a published list. The steward adds a source after checking that its terms permit automated reading. The founder and a few outside testers do those tasks as exercises. The steward rates every assignment and carries out about one a week, chosen at random. Nothing is delivered to a customer, and nothing is paid or charged. Testers are told plainly that the pilot is unpaid and experimental. A tester tests without pay, may stop at any time and earns no priority for later paid work. The work a tester produces is used by nobody and sold to nobody, and their ratings and times serve only to measure the pilot.

The founder and the testers may see simulated pay, labeled as simulation, so that they can rate it. Pilot data leaves only as exports the founder has reviewed and approved.

The pilot measures coordination. Agents propose, a named human approves, and the time and cost are recorded. For one task in five the founder coordinates by hand with no agent proposal, timed the same way. That result is published with a caveat: the founder is not an experienced coordinator, so it overstates the saving.

Agent matching is compared with keyword matching and with random assignment on the same tasks. Testers rate all three without knowing which is which.

| Measure | Passes when |
|---|---|
| Relevance | At least 60% of assignments are rated 4 or 5 out of 5 |
| Interest | The median rating is 3.5 or higher |
| Acceptance | At least half are accepted |
| Matching | Agents' matches are rated better than keyword matching on at least 60% of tasks, and better than random assignment on at least 75% |
| Time estimates | Actual time is within 1.5 times the estimate on most tasks carried out |
| Pay | Simulated pay is rated fair for the effort on most tasks carried out |
| Steward load | Operations take 2 hours a week or less by weeks 7 and 8 |
| Safety | Every adversarial test passes and no forbidden action gets through |
| Cost | Within the spending cap |

The matching threshold is fixed before the pilot starts. The pilot's results against every measure are published, pass or fail, before the pilot ends.

Personal data in a public export, an action that bypasses the gateway, or spending above the cap pauses the pilot until the cause is fixed.
