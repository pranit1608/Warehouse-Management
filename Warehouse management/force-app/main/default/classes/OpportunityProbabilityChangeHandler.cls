public class OpportunityProbabilityChangeHandler {
    private static Boolean isRunning = false;
    
    public static void updateValue (List<Opportunity> newOppList, Map<Id,Opportunity> oldMap){
        if (isRunning) return; 
        isRunning = true;
        
        for (Opportunity opp : newOppList) {
            Opportunity oldOpp = oldMap.get(opp.Id);
            if (opp.StageName != oldOpp.StageName){ 
                // Stage Logic 
                
                    if(opp.StageName == 'Prospecting'){
                        opp.Amount = 10000;
                        opp.Probability= 10;
                        opp.NextStep = 'Initial discussion';
                    } else if (opp.StageName == 'Qualification'){
                        opp.Amount = 15000;
                        opp.Probability = 20 ;
                        opp.NextStep = 'Qualify customer requirement';
                    } else if (opp.StageName == 'Needs Analysis'){
                        opp.Amount = 50000;
                        opp.Probability = 40;
                        opp.NextStep = 'Analyze requirements';
                       
                    } else if (opp.StageName == 'Value Proposition'){
                        opp.Amount = 100000;
                        opp.Probability = 50;
                        opp.NextStep = 'Present Value';
                    } else if (opp.StageName == 'Proposal/Price Quote'){
                        opp.Amount= 200000;
                        opp.Probability = 75;
                        opp.NextStep = 'Schedule Demo';
                    } else if (opp.StageName == 'Negotiation/Review'){
                        opp.Amount= 300000;
                        opp.Probability = 90;
                        opp.NextStep = 'Finalize Deal';
                    } else if (opp.NextStep == 'Closed Won'){
                        opp.Probability = 100;
                        opp.NextStep = 'Delivery of Product' ;
                    } else if(opp.StageName == 'Closed Lost'){
                        opp.Probability = 0;
                        opp.NextStep = 'Deal Lost';
                    }
                	                
            }
 
    }
}
}