public with sharing class PipelineController {
    public class StageSummary {
        @AuraEnabled public String stage;
        @AuraEnabled public Integer count;
        @AuraEnabled public Decimal total;
    }
    @AuraEnabled(cacheable=true)
    public static List<StageSummary> getPipeline() {
        List<StageSummary> result = new List<StageSummary>();
        for (AggregateResult ar : [
SELECT StageName s, COUNT(Id) c, SUM(Amount) t
FROM Opportunity
WHERE IsClosed = false
GROUP BY StageName
]) {
            StageSummary row = new StageSummary();
            row.stage = (String) ar.get('s');
            row.count = (Integer) ar.get('c');
            row.total = (Decimal) ar.get('t');
            result.add(row);
        }
        return result;
    }
}