trigger AccountTriggerMD on Account (before insert) {
    if (Trigger.isBefore && Trigger.isInsert){
        AccountMdTriggerHandelr.updateAccountDescription(Trigger.new);
    }

}