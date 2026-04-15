public class accwrapper {
    public List<wrapclss> wl { get; set; }
    public List<Account> acc { get; set; }
    public List<contactWrap> contactList { get; set; }
    public List<Contact> selectedContacts { get; set; }

    public accwrapper() {
        wl = new List<wrapclss>();
        acc = new List<Account>();
        contactList = new List<contactWrap>();
        selectedContacts = new List<Contact>();

        for (Account ae : [SELECT Id, Name, Phone, Industry, Type FROM Account]) {
            wl.add(new wrapclss(ae));
        }
    }

    public class wrapclss {
        public Boolean bo { get; set; }
        public Account aa { get; set; }

        public wrapclss(Account b) {
            aa = b;
            bo = false;
        }
    }

    public class contactWrap {
        public Boolean selected { get; set; }
        public Contact con { get; set; }

        public contactWrap(Contact c) {
            con = c;
            selected = false;
        }
    }

    public void selectedvalue() {
        acc.clear();
        contactList.clear();

        for (wrapclss ww : wl) {
            if (ww.bo == true) {
                acc.add(ww.aa);
            }
        }

        if (!acc.isEmpty()) {
            List<Id> accountIds = new List<Id>();
            for (Account a : acc) {
                accountIds.add(a.Id);
            }

           List<Contact> cons = [SELECT Id, Name, Email, Phone, AccountId FROM Contact WHERE AccountId IN :accountIds];

            for (Contact c : cons) {
                contactList.add(new contactWrap(c));
            }
        }
    }

   
    public PageReference sendEmails() {
        selectedContacts.clear();

        for (contactWrap cw : contactList) {
            if (cw.selected == true && cw.con.Email != null) {
                selectedContacts.add(cw.con);
            }
        }

        List<Messaging.SingleEmailMessage> mails = new List<Messaging.SingleEmailMessage>();

        for (Contact c : selectedContacts) {
            Messaging.SingleEmailMessage mail = new Messaging.SingleEmailMessage();
            mail.setToAddresses(new String[] { c.Email });
            mail.setSubject('Hello from Salesforce');
            mail.setPlainTextBody('This is a test email from Visualforce page.');
            mails.add(mail);
        }

        if (!mails.isEmpty()) {
            Messaging.sendEmail(mails);
        }

        ApexPages.addMessage(new ApexPages.Message(ApexPages.Severity.CONFIRM, 'Emails sent successfully!'));
        return null;
    }
}