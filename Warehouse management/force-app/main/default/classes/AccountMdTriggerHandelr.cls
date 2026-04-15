public class AccountMdTriggerHandelr {
    private static final String DESCRIPTION = System.Label.Account_Insert_Message;
    
    public static void updateAccountDescription(List<Account> newAccount){
        Account_Trigger_Setting__mdt setting = Account_Trigger_Setting__mdt.getInstance('Enable_Account_Insert');
        
        // When Flag is true
        if (setting.Is_Active__c){
            for (Account acc : newAccount){
            acc.Description = DESCRIPTION;
            System.debug('Description '+acc.Description);
          }
        }
        else{//When Flag is false
        System.debug('Enable Metadata Account Insert MDT Setting is checked as False');
      }
    }
}