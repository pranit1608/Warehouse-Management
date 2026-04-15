public with sharing class LeadManagementController {

    public class CreateRequest {
        @AuraEnabled public String accountName;
        @AuraEnabled public String accountPhone;
        @AuraEnabled public String accountWebsite;

        @AuraEnabled public String contactFirstName;
        @AuraEnabled public String contactLastName;
        @AuraEnabled public String contactEmail;
        @AuraEnabled public String contactPhone;

        @AuraEnabled public String oppName;
        @AuraEnabled public String oppStage;
        @AuraEnabled public Date   oppCloseDate;
        @AuraEnabled public Decimal oppAmount;
        @AuraEnabled public String oppLeadSource;
    }

    public class CreateResponse {
        @AuraEnabled public Id accountId;
        @AuraEnabled public Id contactId;
        @AuraEnabled public Id opportunityId;
        @AuraEnabled public Boolean success;
        @AuraEnabled public String message;
        @AuraEnabled public String error;
    }

    @AuraEnabled
    public static CreateResponse createAccConOpp(CreateRequest req) {
        CreateResponse res = new CreateResponse();
        res.success = false;

        try {
            if (req == null) {
                throw new AuraHandledException('Request is required.');
            }
            if (String.isBlank(req.accountName)) {
                throw new AuraHandledException('Account Name is required.');
            }
            if (String.isBlank(req.contactLastName)) {
                throw new AuraHandledException('Contact Last Name is required.');
            }
            if (String.isBlank(req.oppName)) {
                throw new AuraHandledException('Opportunity Name is required.');
            }

            Account acc = new Account(
                Name    = req.accountName,
                Phone   = req.accountPhone,
                Website = req.accountWebsite
            );
            insert acc;

            Contact con = new Contact(
                FirstName = req.contactFirstName,
                LastName  = req.contactLastName,
                Email     = req.contactEmail,
                Phone     = req.contactPhone,
                AccountId = acc.Id
            );
            insert con;

            Opportunity opp = new Opportunity(
                Name       = req.oppName,
                StageName  = String.isBlank(req.oppStage) ? 'Prospecting' : req.oppStage,
                CloseDate  = req.oppCloseDate == null ? Date.today().addDays(7) : req.oppCloseDate,
                Amount     = req.oppAmount,
                AccountId  = acc.Id,
                LeadSource = String.isBlank(req.oppLeadSource) ? null : req.oppLeadSource
            );
            insert opp;

            res.accountId = acc.Id;
            res.contactId = con.Id;
            res.opportunityId = opp.Id;
            res.success = true;
            res.message = 'Account, Contact and Opportunity created successfully.';
        } catch (Exception ex) {
            res.success = false;
            res.error = ex.getMessage();
        }
        return res;
    }
}