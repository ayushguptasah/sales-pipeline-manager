trigger LeadTrigger on Lead (before insert, before update) {
    LeadScoreService.calculate(Trigger.new);
}