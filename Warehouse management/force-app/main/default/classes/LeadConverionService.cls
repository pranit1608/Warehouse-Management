public class LeadConverionService {

    @InvocableMethod
    public static void covertLead(list<Id> leadIds){
        list<Database.LeadConvert> request = new list <Database.LeadConvert>();
        for (Id leadId : leadIds){
            Database.LeadConvert lc = new Database.LeadConvert();
            lc.setLeadId(leadId);
            lc.convertedStatus = 'Closed - Converted';
            lc.setDoNotCreateOpportunity(false);
            request.add(lc);
            
        }
        Database.convertLead(request , false);
    }
}