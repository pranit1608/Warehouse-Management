trigger accountTrigger on Account (before insert, after insert, before delete) {
    if (trigger.isBefore){
        if (trigger.isinsert){
           accountTriggerHandler.populateAddress(trigger.new); //it is new list of account
        }
    }
    
    if (trigger.isAfter){
        if (trigger.isinsert){
            accountTriggerHandler.createContact(trigger.new); 
            //accountTriggerHandler.populateAddress(trigger.new);
        }
    }
    
    if (Trigger.isBefore && trigger.isdelete){
        accountDeletehelperMp.preventdelete(trigger.old);
    
    }
}