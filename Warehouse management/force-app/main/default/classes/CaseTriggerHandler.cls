public with sharing class CaseTriggerHandler {

    public static void caseAssigned(List<Case> newCases) {

        if (newCases == null || newCases.isEmpty()) return;

        // REAL queue names from your org
        Set<String> queueNames = new Set<String>{
            'High_Priority_Technical',
            'Billing_Normal',
            'Default_case'
        };

        // Fetch queues
        Map<String, Id> queueMap = new Map<String, Id>();
        for (Group g : [
            SELECT Id, Name
            FROM Group
            WHERE Type = 'Queue'
            AND Name IN :queueNames
        ]) {
            queueMap.put(g.Name, g.Id);
        }

        // Technical types (from your Case Type picklist)
        Set<String> technicalTypes = new Set<String>{
            'Mechanical',
            'Electrical',
            'Electronic',
            'Structural'
        };

        for (Case cs : newCases) {

            // DEFAULT OWNER (mandatory)
            cs.OwnerId = queueMap.containsKey('Default_case')
                ? queueMap.get('Default_case')
                : UserInfo.getUserId();

            //  High Priority + Technical → Technical Queue
            if (
                cs.Priority == 'High' &&
                technicalTypes.contains(cs.Type) &&
                queueMap.containsKey('High_Priority_Technical')
            ) {
                cs.OwnerId = queueMap.get('High_Priority_Technical');
            }

            // Optional: Billing routing
            else if (
                cs.Priority == 'Medium' &&
                cs.Type == 'Billing' &&
                queueMap.containsKey('Billing_Normal')
            ) {
                cs.OwnerId = queueMap.get('Billing_Normal');
            }
        }
    }
}