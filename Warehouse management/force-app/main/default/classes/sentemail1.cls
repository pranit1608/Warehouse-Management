public class sentemail1 {
    public Id oppId { get; set; }
    public Opportunity_custom__c opp{get;set;}
    public Contact contact{get;set;}

    public sentemail1() {
        oppId=ApexPages.currentPage().getParameters().get('id');
        System.debug('Opp ID '+oppId);
    }

    public PageReference sendEmail() {
        system.debug('Before Query '+oppId);
        Opportunity_custom__c  opp = [SELECT Id, Name,Contact__c,Contact__r.Email, Contact__r.Name FROM Opportunity_custom__c WHERE Id = :oppId ];
        System.debug('Opp '+opp);
       
        if (opp.Contact__r !=null && opp.Contact__r.Email !=null) {
          
            Messaging.SingleEmailMessage mail = new Messaging.SingleEmailMessage();
            mail.setToAddresses(new String[] { opp.Contact__r.Email });
            mail.setSubject('This is test Mail from Pranit!');
            mail.setPlainTextBody(' Hii' + opp.Contact__r.Name + ',\\This is a test email sent from the Opportunity button to you .');
            Messaging.sendEmail(new Messaging.SingleEmailMessage[] { mail });
            
            Apexpages.addMessage(new Apexpages.Message(ApexPages.Severity.CONFIRM, 'Email is sent to ' + opp.Contact__r.Email));
            System.debug('MAil Sent'+ opp.Contact__r.Email);
        } else {
            ApexPages.addMessage(new ApexPages.Message(ApexPages.Severity.ERROR, 'No contact found for this Opportunity.'));
            System.debug('MAil Not Sent');
        }
       
        return null;
    }
}