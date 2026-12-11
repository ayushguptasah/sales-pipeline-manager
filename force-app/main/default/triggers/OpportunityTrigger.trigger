trigger OpportunityTrigger on Opportunity (before insert, before update, after insert, after update) {
    if (Trigger.isBefore) {
        OpportunityTriggerHandler.validate(Trigger.new);
    }
    if (Trigger.isAfter) {
        OpportunityTriggerHandler.createFollowUps(Trigger.new, Trigger.oldMap);
    }
}