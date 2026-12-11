@isTest
private class SalesCloudTests {
    @isTest
    static void leadScoreIsCalculated() {
        Lead l = new Lead(LastName = 'Test', Company = 'Acme', Email = 'a@acme.com',
        Phone = '9999999999', Budget__c = 150000, Product_Interest__c = 'Analytics',
        LeadSource = 'Web');
        insert l;
        l = [SELECT Lead_Score__c FROM Lead WHERE Id = :l.Id];
        System.assertEquals(100, l.Lead_Score__c);
    }
    @isTest
    static void closedWonWithoutAmountFails() {
        Opportunity o = new Opportunity(Name = 'Deal', StageName = 'Prospecting',
        CloseDate = Date.today().addDays(10));
        insert o;
        o.StageName = 'Closed Won';
        Test.startTest();
        Database.SaveResult sr = Database.update(o, false);
        Test.stopTest();
        System.assert(!sr.isSuccess());
    }
    @isTest
    static void closedWonCreatesTask() {
        Opportunity o = new Opportunity(Name = 'Deal', StageName = 'Prospecting',
        CloseDate = Date.today().addDays(10), Amount = 5000);
        insert o;
        o.StageName = 'Closed Won';
        update o;
        System.assertEquals(1, [SELECT COUNT() FROM Task WHERE WhatId = :o.Id]);
    }
    @isTest
    static void pipelineReturnsOpenStages() {
        insert new Opportunity(Name = 'Open', StageName = 'Prospecting',
        CloseDate = Date.today().addDays(10), Amount = 1000);
        List<PipelineController.StageSummary> res = PipelineController.getPipeline();
        System.assertEquals(1, res.size());
        System.assertEquals(1000, res[0].total);
    }
}