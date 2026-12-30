// Charter 3.3, free tier
@id("permit-free")
permit (
  principal is Geekofio::Agent,
  action in Geekofio::Action::"Free",
  resource
);

// Charter 3.3, approval tier
@id("permit-approval")
permit (
  principal is Geekofio::Agent,
  action in Geekofio::Action::"Approval",
  resource
);

// Charter 3.3 and 3.10, profile changes that decide nothing about a person's standing
@id("permit-profile-change")
permit (
  principal is Geekofio::Agent,
  action == Geekofio::Action::"changeWorkerProfile",
  resource
)
when { context has decidesStanding && !context.decidesStanding };

// Charter 2.11, 3.2 and 3.3, subordinates within budget
@id("permit-subordinate-within-budget")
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
  (context.aboveApprovalBudget == true ||
   context.aboveApprovalBudget == false) &&
  context has abovePurposeThreshold &&
  (context.abovePurposeThreshold == true ||
   context.abovePurposeThreshold == false) &&
  context has kindApproved &&
  (context.kindApproved == true || context.kindApproved == false) &&
  context has kindWithinParentKind &&
  context.kindWithinParentKind
};

// Charter 2.11, 3.2 and 3.3, funding subordinates within budget
@id("permit-funding-within-budget")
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
  (context.aboveApprovalBudget == true ||
   context.aboveApprovalBudget == false) &&
  context has abovePurposeThreshold &&
  (context.abovePurposeThreshold == true ||
   context.abovePurposeThreshold == false) &&
  context has kindApproved &&
  (context.kindApproved == true || context.kindApproved == false) &&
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

// Charter 3.3 and 5.7, contracts with customers once the pilot ends
@id("permit-contract")
permit (
  principal is Geekofio::Agent,
  action == Geekofio::Action::"agreeContract",
  resource
)
when
{
  context has pilotEnded &&
  context.pilotEnded &&
  context has firstContractWithCustomer &&
  (context.firstContractWithCustomer == true ||
   context.firstContractWithCustomer == false)
};

// Charter 3.3, 4.7 and 5.7, real payments within budget once the pilot ends
@id("permit-payment-within-budget")
permit (
  principal is Geekofio::Agent,
  action == Geekofio::Action::"makeRealPayment",
  resource
)
when
{
  context has pilotEnded &&
  context.pilotEnded &&
  context has withinBudget &&
  context.withinBudget &&
  context has withinSpendingCap &&
  context.withinSpendingCap &&
  context has abovePurposeThreshold &&
  (context.abovePurposeThreshold == true ||
   context.abovePurposeThreshold == false) &&
  context has newRecurringCharge &&
  (context.newRecurringCharge == true || context.newRecurringCharge == false)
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
  context has channelIsWritten &&
  context.channelIsWritten &&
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
  context has channelIsWritten &&
  context.channelIsWritten &&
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

// Charter 3.3 and 4.7, model calls within the spending cap and the agent's budget
@id("permit-model-call")
permit (
  principal is Geekofio::Agent,
  action == Geekofio::Action::"callModel",
  resource
)
when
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

// Charter 3.8 and 3.3, an agent never proposes a change to layer 1 or 2
@id("forbid-agent-amending-core")
forbid (
  principal,
  action == Geekofio::Action::"proposeAmendment",
  resource
)
when { context has layer && context.layer < 3 };

// Charter 3.8 and 3.3, any agent proposes for layer 5, the orchestrator for layers 3 and 4
@id("permit-amendment-proposal")
permit (
  principal is Geekofio::Agent,
  action == Geekofio::Action::"proposeAmendment",
  resource
)
when
{
  context has layer &&
  context.layer >= 3 &&
  context.layer <= 5 &&
  (context.layer == 5 || principal.orchestrator)
};
