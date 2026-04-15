public class contactRollupMapHelper {
    public static void contactmaproolup ( list <contact> newList , Map <id,contact> oldmap){
        set <Id> accIds = new set <Id> ();
        for (contact con : newList){
            if (con.AccountId != null){
            accIds.add(con.AccountId);
                
            }
            if (oldmap != null && oldmap.containskey(con.Id)){
                contact  oldConatact = oldmap.get(con.Id);
                if (oldConatact.AccountId != null){
                    accIds.add(oldConatact.AccountId);
                }
            }
            
        }
        
        if (!accIds.isEmpty()){
            list <contact> relatedcontact = [select Id, AccountId, Salary__c from contact where AccountId =: accIds and Salary__c >= 15000];
            
            map <Id,double> accToTotal = new map <Id, double> ();
            
            for (contact c: relatedcontact){
                double sumtotal = accToTotal.containskey(c.AccountId) ? accToTotal.get(c.AccountId) : 0.0;
                
                sumtotal += (c.Salary__c != null ? double.valueOf(c.Salary__c) : 0.0);
                
                accToTotal.put(c.AccountId, sumtotal);
                
            }
            
            list <account> accToUpdate = new list <account> ();
            for (Id accId : accIds){
                double total= accToTotal.containskey(accId) ? accToTotal.get(accId) : 0.0;
                
                accToUpdate.add(new Account(Id=accId, Total_Amount__c= total));
               
            }
            if (!accToUpdate.isEmpty()){
                update accToUpdate;
            }
        }
        
    }

}