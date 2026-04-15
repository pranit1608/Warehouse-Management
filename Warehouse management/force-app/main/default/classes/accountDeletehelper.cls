public class accountDeletehelper {

    public static void preventdelete (list<account> accdelete){
        set <Id> accIds = new set <Id>();
        for(account acc:accdelete){
            accIds.add(acc.Id);
        }

    
    list <account> acclist =[select Id from account where Id in :accIds];
        
        list <opportunity> opplist =[select Id, AccountId from opportunity where AccountId in :accIds];
        
        set <Id> blockedIds = new set <Id>();
        
        for (account aa:acclist){
            list <opportunity> tempopplist = new list <opportunity>();
            for(opportunity oo: opplist){
                if (oo.AccountId ==aa.id){
                    tempopplist.add(oo);
                }
            }
            if (tempopplist.size() > 1){
                blockedIds.add(aa.Id);
            }
        }
        
        for (account aa: accdelete){
            if (blockedIds.contains(aa.Id)){
                aa.addError('You cannot delete this Account because it has more than 1 opp.');
            }
            
        }
    }
}