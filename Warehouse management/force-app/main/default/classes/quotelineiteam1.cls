public class quotelineiteam1 {
   
    public Id quoteId { get; set; }
    public Id opportunityId { get; set; }
    public Quote_custom__c quoteRecord { get; set; }
    public List<Quote_Line_Item__c> quoteLineItems { get; set; }
    

    public quotelineiteam1() {
        quoteId = ApexPages.currentPage().getParameters().get('id');
        if (quoteId != null) {
            quoteRecord = [SELECT Id, Name, Opportunity_custom__c, Status__c, Expiration_Date__c, Description__c
                           FROM Quote_custom__c WHERE Id = :quoteId LIMIT 1];
            opportunityId = quoteRecord.Opportunity_custom__c;

            quoteLineItems = [SELECT Id, Quantity__c, Line_Item_Description__c, Product_customlookup__c,List_Price__c, Sales_Price__c
                              FROM Quote_Line_Item__c WHERE Quote_custom__c = :quoteId];
        }
    }

    public PageReference save() {
        update quoteRecord;
        update quoteLineItems;
        return new PageReference('/' + opportunityId);
    }

    public PageReference cancel() {
        return new PageReference('/' + opportunityId);
    }
}