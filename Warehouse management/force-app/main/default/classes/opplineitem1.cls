public class opplineitem1 {
    public Id opportunityId { get; set; }
    public List<Opportunity_Line_Item_custom__c> lineItems { get; set; }
    public String Name {get;set;}

    public opplineitem1() {
        opportunityId = ApexPages.currentPage().getParameters().get('id');
        lineItems = new List<Opportunity_Line_Item_custom__c>();
        
    }

    public void addRow() {
        Opportunity_Line_Item_custom__c oli = new Opportunity_Line_Item_custom__c();
        oli.Name =Name ; // if removeed this so id is print in relateed list 
        oli.Opportunity_custom_lookup__c = opportunityId;
       lineItems.add(oli);
        
        
    }

    public PageReference save() {
        insert lineItems;
        return new PageReference('/' + opportunityId); 
    }

    public PageReference cancel() {
        return new PageReference('/' + opportunityId); 
    }
}