public with sharing class OpportunityTriggerHandler {
    
    public static void validate(List<Opportunity> opps) {
        for (Opportunity o : opps) {
            if (o.StageName == 'Closed Won' && (o.Amount == null || o.Amount <= 0)) {
                o.addError('Amount is required to close an Opportunity as Won.');
            }
            if (o.StageName == 'Closed Lost' && String.isBlank(o.Lost_Reason__c)) {
                o.Lost_Reason__c.addError('Please enter a Lost Reason.');
            }
        }
    }
    
    public static void createFollowUps(List<Opportunity> opps, Map<Id, Opportunity> oldMap) {
        List<Task> tasks = new List<Task>();
        Set<Id> wonIds = new Set<Id>();
        for (Opportunity o : opps) {
            Boolean justWon = o.StageName == 'Closed Won'
                && (oldMap == null || oldMap.get(o.Id).StageName != 'Closed Won');
            if (justWon) {
                wonIds.add(o.Id);
                tasks.add(new Task(
                    Subject = 'Send onboarding kit to customer',
                WhatId = o.Id,
                OwnerId = o.OwnerId,
                ActivityDate = Date.today().addDays(2),
                Priority = 'High'
                    ));
            }
        }
        if (!tasks.isEmpty()) insert tasks;
        if (!wonIds.isEmpty()) {
            System.enqueueJob(new OpportunityRateJob(wonIds));
        }
    }
}