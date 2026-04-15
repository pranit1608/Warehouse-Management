public class opportunityAutoNoHelper {
    public static void auotnumber (list <opportunity> oppList) {
        set <Id> oppIds = new set <Id> ();
        for (opportunity opp: oppList){
            if (string.isblank(opp.Opportunity_No__c)){
                oppIds.add(opp.Id);
            }
        }
        list <opportunity> todayopps =[select Id , Opportunity_No__c, Name, StageName, Type,CloseDate from opportunity where CreatedDate = today and Opportunity_No__c != null order by CreatedDate DESC Limit 1  ];
    }

}