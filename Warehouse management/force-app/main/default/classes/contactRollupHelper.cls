public class contactRollupHelper {
    public static void contactRollup (list <contact> newList){
        set <Id> accIds = new set <Id> ();
       for (contact c: newList){
            if (c.AccountId != null){
              
                accIds.add(c.AccountId);
           
            }  
        }
        
       
        
               if (!accIds.isEmpty ()){
            list <contact> relatedcontact = [select Id, AccountId, Salary__c from contact where AccountId=: accIds And Salary__c >=15000];
           
            //Rollup to Contact 
            list <Account> accounttoupdate = new list <account>() ;
            for (Id accId : accIds){
                Decimal totalsalary=0;
                for (contact c:relatedcontact){
                    if (c.AccountId == accId){
                        totalsalary += c.Salary__c;
                    }
                }
                
                accounttoupdate.add(new account (Id=accId , Total_Amount__c= totalsalary));
            
        }
                   if (!accounttoupdate.isEmpty()){
                       update accounttoupdate;
                   }
    }

}
}