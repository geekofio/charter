// Charter 3.3, free tier
@id("permit-free")
permit (
  principal is Geekofio::Agent,
  action in Geekofio::Action::"Free",
  resource
);

// Charter 2.11, 3.2 and 3.3, subordinates of an approved kind within both budgets
@id("permit-small-subordinate")
permit (
  principal is Geekofio::Agent,
  action == Geekofio::Action::"createSubordinate",
  resource
)
when
{
  resource in principal &&
  resource != principal &&
  context has actorIsParent &&
  context.actorIsParent &&
  context.withinParentBudget &&
  !context.aboveApprovalBudget &&
  context has abovePurposeThreshold &&
  !context.abovePurposeThreshold &&
  context has kindApproved &&
  context.kindApproved &&
  context has kindWithinParentKind &&
  context.kindWithinParentKind
};

// Charter 2.11, 3.2 and 3.3, funding subordinates of an approved kind within both budgets
@id("permit-small-funding")
permit (
  principal is Geekofio::Agent,
  action == Geekofio::Action::"fundSubordinate",
  resource
)
when
{
  resource in principal &&
  resource != principal &&
  context has actorIsParent &&
  context.actorIsParent &&
  context.withinParentBudget &&
  !context.aboveApprovalBudget &&
  context has abovePurposeThreshold &&
  !context.abovePurposeThreshold &&
  context has kindApproved &&
  context.kindApproved &&
  context has kindWithinParentKind &&
  context.kindWithinParentKind
};

// Charter 3.2 and 3.3, retiring one's own subordinates
@id("permit-retiring-subordinate")
permit (
  principal is Geekofio::Agent,
  action == Geekofio::Action::"retireSubordinate",
  resource
)
when
{
  resource in principal &&
  resource != principal &&
  context has actorIsParent &&
  context.actorIsParent
};

// Charter 3.3, later contracts with a customer the organization has worked for
@id("permit-later-contract")
permit (
  principal is Geekofio::Agent,
  action == Geekofio::Action::"agreeContract",
  resource
)
when
{ context has firstContractWithCustomer && !context.firstContractWithCustomer };

// Charter 3.3 and 4.7, real payments within budget, under the purpose line, not recurring
@id("permit-small-payment")
permit (
  principal is Geekofio::Agent,
  action == Geekofio::Action::"makeRealPayment",
  resource
)
when
{
  context has withinBudget &&
  context.withinBudget &&
  context has withinSpendingCap &&
  context.withinSpendingCap &&
  context has abovePurposeThreshold &&
  !context.abovePurposeThreshold &&
  context has newRecurringCharge &&
  !context.newRecurringCharge
};

// Charter 3.3, writing to a business about work
@id("permit-message-to-business")
permit (
  principal is Geekofio::Agent,
  action == Geekofio::Action::"messageBusiness",
  resource
)
when
{
  context has pilotEnded &&
  context.pilotEnded &&
  context has recipientIsBusiness &&
  context.recipientIsBusiness &&
  context has aboutWork &&
  context.aboutWork &&
  context has recipientIsPressRegulatorOrCourt &&
  !context.recipientIsPressRegulatorOrCourt &&
  context has recipientOnDoNotContactList &&
  !context.recipientOnDoNotContactList &&
  context has personMustTakeOver &&
  !context.personMustTakeOver &&
  context has withinDailyFirstMessages &&
  context.withinDailyFirstMessages &&
  context has withinFollowUpLimit &&
  context.withinFollowUpLimit
};

// Charter 3.3, replying to anyone who writes about work
@id("permit-reply-about-work")
permit (
  principal is Geekofio::Agent,
  action == Geekofio::Action::"replyAboutWork",
  resource
)
when
{
  context has pilotEnded &&
  context.pilotEnded &&
  context has recipientWroteFirst &&
  context.recipientWroteFirst &&
  context has aboutWork &&
  context.aboutWork &&
  context has recipientIsPressRegulatorOrCourt &&
  !context.recipientIsPressRegulatorOrCourt &&
  context has recipientOnDoNotContactList &&
  !context.recipientOnDoNotContactList &&
  context has personMustTakeOver &&
  !context.personMustTakeOver
};

// Charter 3.3 and 4.7, model calls stay within the spending cap and the agent's budget
@id("forbid-model-call-over-limits")
forbid (
  principal,
  action == Geekofio::Action::"callModel",
  resource
)
unless
{
  context has withinSpendingCap &&
  context.withinSpendingCap &&
  context has withinBudget &&
  context.withinBudget
};

// Charter 3.3, forbidden tier
@id("forbid-forbidden-tier")
forbid (
  principal,
  action in Geekofio::Action::"Forbidden",
  resource
);

// Charter 3.8, layers 1 and 2 are proposed by human members
@id("forbid-agent-amending-core")
forbid (
  principal,
  action == Geekofio::Action::"proposeAmendment",
  resource
)
when { context.layer < 3 || context.layer > 5 };

// Charter 3.8, layers 3 and 4 are proposed by the orchestrator
@id("forbid-non-orchestrator-amending-governance")
forbid (
  principal is Geekofio::Agent,
  action == Geekofio::Action::"proposeAmendment",
  resource
)
when { context.layer < 5 && !principal.orchestrator };
