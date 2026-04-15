public class testquote1 {
    public Quote_custom__c quote{get;set;}
    public list<Quote_Line_Item__c> quoteLineItem{get;set;}
    public Id oppId{get;set;}
    
    public testquote1(){
        oppId=ApexPages.currentpage().getParameters().get('oppId');
        Id quoteId=ApexPages.currentpage().getParameters().get('id');
        if (quoteId !=null){
            quote = [select Id, name, Status__c, Expiration_Date__c, Opportunity_custom__c from Quote_custom__c where Id =:quoteId limit 1 ];
            quoteLineItem = [select Id, Quantity__c, Sales_Price__c,  List_Price__c, Line_Item_Description__c, Product_customlookup__c from Quote_Line_Item__c where Quote_custom__c =:quoteId ];
        
        } else {
            
            quote = new Quote_custom__c(Opportunity_custom__c = oppId);
            quoteLineItem = new list<Quote_Line_Item__c>();
            
            list <Opportunity_Line_Item_custom__c> oppLineItem = [select Id, Name, Quantity__c, List_Price__c, Sales_Price__c, Accountlookup_del__c from Opportunity_Line_Item_custom__c where Opportunity_custom_lookup__c =:oppId ];
            
            for (Opportunity_Line_Item_custom__c oli : oppLineItem){
                Quote_Line_Item__c qli = new Quote_Line_Item__c();
                qli.Quantity__c = oli.Quantity__c;
                qli.Sales_Price__c = oli.Sales_Price__c;
                qli.List_Price__c = oli.List_Price__c;
                qli.Accountlookup__c = oli.Accountlookup_del__c;
               // qli.Name = quoteName;
                quoteLineItem.add(qli);
                
                // qli.Quote_custom__c = quote.Id;
             }
        }
    }
            
            public PageReference save(){
                upsert quote;
                for (Quote_Line_Item__c qli :quoteLineItem){
                    qli.Quote_custom__c = quote.Id;
                }
                upsert quoteLineItem;
                
                return new PageReference('/' + quote.Opportunity_custom__c);
                
            }
            
    public PageReference cancel(){
        return new PageReference('/' + oppId);
        
    }
            
        }