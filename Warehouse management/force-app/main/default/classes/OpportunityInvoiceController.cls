public class OpportunityInvoiceController {
    public Opportunity opportunity { get; private set; }
    public List<OpportunityLineItem> opportunityLineItems { get; private set; }
    public Account account { get; private set; }
    public Contact contact { get; private set; }
    
    // Company Information
    public String companyName { get; set; }
    public String companyStreetAddress { get; set; }
    public String companyCityStateZip { get; set; }
    public String companyPhone { get; set; }
    public String companyFax { get; set; }
    public String companyWebsite { get; set; }
    
    // Invoice Information
    public String invoiceDate { get; set; }
    public String invoiceNumber { get; set; }
    public String dueDate { get; set; }
    public String totalAmount { get; set; }
    
    public OpportunityInvoiceController(ApexPages.StandardController stdController) {
        try {
            this.opportunity = (Opportunity)stdController.getRecord();
            
            // Get full opportunity data with line items
            this.opportunity = [
                SELECT Id, Name, Amount, CloseDate, AccountId,
                       (SELECT Id, Product2.Name, UnitPrice, Quantity, TotalPrice 
                        FROM OpportunityLineItems)
                FROM Opportunity 
                WHERE Id = :this.opportunity.Id
            ];
            
            // Get account information
            if(this.opportunity.AccountId != null) {
                this.account = [
                    SELECT Id, Name, BillingStreet, BillingCity, 
                           BillingState, BillingPostalCode, Phone
                    FROM Account 
                    WHERE Id = :this.opportunity.AccountId
                    LIMIT 1
                ];
            } else {
                this.account = new Account();
            }
            
            // Get primary contact
            if(this.opportunity.AccountId != null) {
                List<Contact> contacts = [
                    SELECT Id, Name, Phone, Email
                    FROM Contact 
                    WHERE AccountId = :this.opportunity.AccountId 
                    ORDER BY CreatedDate DESC 
                    LIMIT 1
                ];
                this.contact = contacts.isEmpty() ? new Contact() : contacts[0];
            } else {
                this.contact = new Contact();
            }
            
            // Set company information (consider using Custom Settings)
            companyName = 'Your Company Name';
            companyStreetAddress = '123 Business Ave';
            companyCityStateZip = 'Your City, ST 12345';
            companyPhone = '(555) 123-4567';
            companyFax = '(555) 123-4568';
            companyWebsite = 'www.yourcompany.com';
            
            // Set invoice information
            invoiceDate = System.today().format();
            invoiceNumber = 'INV-' + this.opportunity.Name.left(10).replaceAll('[^a-zA-Z0-9]', '');
            dueDate = System.today().addDays(30).format();
            totalAmount = this.opportunity.Amount != null ? 
                String.valueOf(this.opportunity.Amount.setScale(2)) : '0.00';
            
        } catch(Exception e) {
            System.debug('Error in Invoice Controller: ' + e.getMessage());
            // Handle error appropriately
            ApexPages.addMessage(new ApexPages.Message(
                ApexPages.Severity.ERROR, 
                'Error generating invoice: ' + e.getMessage()
            ));
        }
    }
    
    // Convenience properties for the Visualforce page
    public String getAccountName() { 
        return account != null ? account.Name : ''; 
    }
    public String getAccountBillingStreet() { 
        return account != null ? account.BillingStreet : ''; 
    }
    public String getAccountBillingCity() { 
        return account != null ? account.BillingCity : ''; 
    }
    public String getAccountBillingState() { 
        return account != null ? account.BillingState : ''; 
    }
    public String getAccountBillingPostalCode() { 
        return account != null ? account.BillingPostalCode : ''; 
    }
    public String getAccountPhone() { 
        return account != null ? account.Phone : ''; 
    }
    public String getAccountId() { 
        return account != null ? account.Id : ''; 
    }
    public String getContactName() { 
        return contact != null ? contact.Name : ''; 
    }
    public String getContactPhone() { 
        return contact != null ? contact.Phone : ''; 
    }
    public String getContactEmail() { 
        return contact != null ? contact.Email : ''; 
    }
}