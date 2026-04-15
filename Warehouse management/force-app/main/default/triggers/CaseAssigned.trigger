trigger CaseAssigned on Case (before insert) {
    if (Trigger.isBefore && Trigger.isInsert) {
        CaseTriggerHandler.caseAssigned(Trigger.new);
    }

}