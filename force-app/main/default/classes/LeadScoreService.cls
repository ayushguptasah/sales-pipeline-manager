public with sharing class LeadScoreService {

    public static void calculate(List<Lead> leads) {
        for (Lead l : leads) {
            Integer score = 0;
            if (l.Budget__c != null) {
                if (l.Budget__c >= 100000) score += 40;
                else if (l.Budget__c >= 25000) score += 25;
                else score += 10;
            }
            if (String.isNotBlank(l.Email)) score += 10;
            if (String.isNotBlank(l.Phone)) score += 10;
            if (String.isNotBlank(l.Product_Interest__c)) score += 20;
            if (l.LeadSource == 'Web' || l.LeadSource == 'Partner Referral') score += 20;
            l.Lead_Score__c = score;
            
            if (score >= 70) l.Rating = 'Hot';
            else if (score >= 40) l.Rating = 'Warm';
            else l.Rating = 'Cold';

        }
    }
}