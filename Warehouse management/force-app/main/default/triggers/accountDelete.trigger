trigger accountDelete on Account (before delete) {
    if (Trigger.isBefore && trigger.isdelete){
        accountDeletehelperMp.preventdelete(trigger.old);
    }

}