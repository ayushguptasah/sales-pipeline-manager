public with sharing class OpportunityRateJob implements Queueable, Database.AllowsCallouts {
    private Set<Id> oppIds;
    public OpportunityRateJob(Set<Id> oppIds) {
        this.oppIds = oppIds;
    }
    public void execute(QueueableContext ctx) {
        Decimal rate = ExchangeRateService.getUsdToInr();
        List<Opportunity> toUpdate = new List<Opportunity>();
        for (Opportunity o : [SELECT Id, Amount FROM Opportunity WHERE Id IN :oppIds]) {
            if (o.Amount != null) {
                toUpdate.add(new Opportunity(
                    Id = o.Id,
                USD_INR_Rate__c = rate,
                Amount_INR__c = o.Amount * rate
                    ));
            }
        }
        update toUpdate;
    }
}