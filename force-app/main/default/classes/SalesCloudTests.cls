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
        Test.setMock(HttpCalloutMock.class, new ExchangeRateMock());
        Opportunity o = new Opportunity(Name = 'Big Deal', StageName = 'Prospecting',
        CloseDate = Date.today().addDays(5), Amount = 5000);
        insert o;
        o.StageName = 'Closed Won';
        Test.startTest();
        update o;
        Test.stopTest();
        List<Task> tasks = [SELECT Id, Subject FROM Task WHERE WhatId = :o.Id];
        System.assertEquals(1, tasks.size());
        System.assertEquals('Send onboarding kit to customer', tasks[0].Subject);
    }
    @isTest
    static void pipelineReturnsOpenStages() {
        insert new Opportunity(Name = 'Open', StageName = 'Prospecting',
        CloseDate = Date.today().addDays(10), Amount = 1000);
        List<PipelineController.StageSummary> res = PipelineController.getPipeline();
        System.assertEquals(1, res.size());
        System.assertEquals(1000, res[0].total);
    }
    @isTest
    static void closedWonSavesInrAmount() {
        Test.setMock(HttpCalloutMock.class, new ExchangeRateMock());
        Opportunity o = new Opportunity(Name = 'Deal', StageName = 'Prospecting',
        CloseDate = Date.today().addDays(10), Amount = 100);
        insert o;
        o.StageName = 'Closed Won';
        Test.startTest();
        update o;
        Test.stopTest();
        o = [SELECT USD_INR_Rate__c, Amount_INR__c FROM Opportunity WHERE Id = :o.Id];
        System.assertEquals(80.0, o.USD_INR_Rate__c);
        System.assertEquals(8000, o.Amount_INR__c);
    }
}