public with sharing class LeadTriggerHandler {
    public static void handleAfterUpdate(List<Lead> newList, Map<Id, Lead> oldMap) {
        if (newList == null || newList.isEmpty()) {
            return;
        }

        List<Task> tasksToInsert = new List<Task>();

        for (Lead ld : newList) {
            Lead oldLd = oldMap != null ? oldMap.get(ld.Id) : null;

            if (ld.IsConverted == true && (oldLd == null || oldLd.IsConverted == false)) {
                if (ld.ConvertedOpportunityId != null) { // taks is created when only opp is created
                    Task t = new Task();
                    t.OwnerId = ld.OwnerId; // Task owner = Lead owner

                    t.WhatId = ld.ConvertedOpportunityId; // Link task to Opportunity
                    if (ld.ConvertedContactId != null) { // Link task to Contact
                        t.WhoId = ld.ConvertedContactId; //WhoId → related Contact Added only if Contact exist
                    }

                    t.Subject = 'Follow Up with new Opportunity';
                    t.Status = 'Not Started';
                    t.Priority = 'High';

                    tasksToInsert.add(t);
                }
            }
        }

        if (!tasksToInsert.isEmpty()) {
            Database.SaveResult[] results = Database.insert(tasksToInsert, false, AccessLevel.USER_MODE); // false if one task filed other insert usermode is for user permissions

            for (Integer i = 0; i < results.size(); i++) {
                if (!results[i].isSuccess()) { // Loops through insert results and Checks if any task failed
                }
            }
        }
    }
}