public class accountTriggerHandler {
    
    public static void populateAddress (list <Account> accList){
        for (account aa: accList){
            aa.Industry='Apparel';
            //aa.Description='this is aacount description of ------> '+aa.Name;
            
            aa.ShippingCity=aa.BillingCity;
            aa.ShippingCountry=aa.BillingCountry;
            aa.ShippingPostalCode=aa.BillingPostalCode;
            aa.ShippingState=aa.BillingState;
            aa.ShippingStateCode=aa.BillingStateCode;
            aa.ShippingStreet=aa.BillingStreet;
        }
        
    }
    
    public static void createContact (list <Account> accList){
   
        for(Account acc:accList){
            Contact con = new Contact();
            con.AccountId=acc.Id;
            con.LastName=acc.Name;
            con.Phone=acc.Phone;
            insert con;
            system.debug('contact chcked'+ con);
        }
                   
        
    }
    
    
    
}