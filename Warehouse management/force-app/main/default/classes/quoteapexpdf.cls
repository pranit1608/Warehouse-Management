public class quoteapexpdf {

    public Quote_custom__c quote{get;set;}
    
    
    
    public quoteapexpdf (){
        Id quoteId = ApexPages.currentPage().getParameters().get('id');
        
        quote = [select Id, Name, Account__r.name, Quote_Number__c, Opportunity_custom__r.name,Status__c, Tax__c, Grand_Total__c, Discount__c, Ship_To__c, Additional_To__c, Ship_To_Name__c, Email__c, Phone__c  from Quote_custom__c where Id=: quoteId];
        
        
    }
}