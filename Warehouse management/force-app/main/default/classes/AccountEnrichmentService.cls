public class AccountEnrichmentService {

    @InvocableMethod 
    public static void enrochmentAccount(List<Id> accountIds){
        list <Account> accList=[select Id , Name, Industry__c from account where Id IN:accountIds];
        for (Account acc: accList){
            if (acc.Industry__c == null){
                acc.Industry__c = 'IT Service';
            }
            acc.Name = acc.Name + ' ' + acc.Industry__c;
        }
        update accList;
        
    }
}