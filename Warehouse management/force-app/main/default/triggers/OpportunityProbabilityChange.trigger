trigger OpportunityProbabilityChange on Opportunity (before update){
        OpportunityProbabilityChangeHandler.updateValue(Trigger.new, Trigger.oldMap);
    
}