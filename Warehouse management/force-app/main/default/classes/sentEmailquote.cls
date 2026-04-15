public class sentEmailquote {

    public string toAddress{get;set;}
    public string ccAddress{get;set;}
    public string subject{get;set;}
    public string body{get;set;}
    
    public id quoteId {get;set;}
    
    
    public sentEmailquote (){
        
        quoteId = ApexPages.currentPage().getParameters().get('id');
        system.debug('Id '+quoteId);
        Quote_custom__c qq = [select Id, name, Account__r.name, ContactId__r.Email, ContactId__r.Name from Quote_custom__c where Id =:quoteId limit 1 ];
 
        toAddress = qq.ContactId__r.Email;
        ccAddress = '';
        subject = 'quote for ' + qq.Account__r.name;
        
        body = 'Dear ' + qq.ContactId__r.Name + ',<br> </br>' + 'Please fine below the qoute details: <br/>'+
            'Quote Name: ' + qq.Name + '<br/>' +
            'Account Name" ' + qq.Account__r.name + '<br> <br/>' +
            'Regards, <br/> Pranit Patil';
 
    }
    
    public PageReference sendemail(){
        
        Messaging.SingleEmailMessage mail = new Messaging.SingleEmailMessage ();
        mail.setToAddresses(new String[]{ toAddress }) ;
        
        if (String.isNotBlank(ccAddress)) {
            mail.setCcAddresses(new String[] { ccAddress });
        }
        
        mail.setSubject(subject);
        mail.setHtmlBody(body);
        
        
        Messaging.sendEmail(new Messaging.SingleEmailMessage[] { mail });
        
        ApexPages.addMessage(new ApexPages.Message(ApexPages.Severity.CONFIRM, 'Email sent!'));
        
        return new PageReference('/' + quoteId);         
    }
    
    
}