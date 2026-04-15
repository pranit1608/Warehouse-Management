trigger contactTriggerrollup on Contact (before insert, after insert, after update, after delete , after undelete) {
    if(trigger.isafter && trigger.isinsert ){
    contactRollupHelper.contactRollup(trigger.new);
    }
    if (trigger.isafter && trigger.isupdate){
        contactRollupMapHelper.contactmaproolup(Trigger.new, trigger.oldmap);
    }
    if (trigger.isbefore && trigger.isinsert){
        contactDuplicateHandler.preventDuplication(trigger.new);
    }
}