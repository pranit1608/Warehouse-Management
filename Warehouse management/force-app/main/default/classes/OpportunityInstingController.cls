public with sharing class OpportunityInstingController {

    @AuraEnabled
    public static void refreshInsights(Id oppId) {
        Opportunity opp = [
            SELECT Id,StageName
            FROM Opportunity
            WHERE Id = :oppId];

            if (opp.StageName == 'Prospecting'){
                opp.StageName = 'Qualification';
            } else if (opp.StageName == 'Qualification'){
                opp.StageName = 'Needs Analysis';
            } else if (opp.StageName == 'Needs Analysis'){
                opp.StageName = 'Value Proposition';
            } else if (opp.StageName == 'Value Proposition'){
                opp.StageName = 'Proposal/Price Quote';
            } else if (opp.StageName == 'Proposal/Price Quote'){
                opp.StageName = 'Negotiation/Review';
            } else if (opp.StageName == 'Negotiation/Review'){
                opp.StageName = 'Closed Won';
            } else {
                 return ;
            }
          
            update opp;
           
   }

}