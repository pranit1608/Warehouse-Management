public class accountDeletehelperMp  {

    public static void preventdelete (list<account> accdelete){
        set <Id> aacIds = new set <Id> ();
        for (account acc: accdelete){
            aacIds.add(acc.Id);
        }
       list <opportunity> opplist = [select Id, AccountId, CloseDate from opportunity where AccountId =:aacIds];
        map <Id,integer> ml = new map <Id,integer>();
        for (opportunity opp: opplist){
            if (!ml.containskey(opp.accountId)){
                ml.put(opp.accountId, 1);
            } else {
                ml.put(opp.accountId , ml.get(opp.accountId) + 1);
            }
        }
        for (account acc:accdelete){
            if(ml.containskey(acc.Id) && ml.get(acc.Id) > 1){
                acc.addError('we can not delete account due to more than 1 opportunity');
            }
        }
        if(opplist.size()>0){
            System.debug('Account ');
        } 
}
}