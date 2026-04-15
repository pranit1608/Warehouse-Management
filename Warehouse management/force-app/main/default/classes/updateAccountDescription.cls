public class updateAccountDescription {
    @InvocableMethod
    public static void updateDescription(List <Id> accountIds){
        list <Account> accList = [select Id, Description from account where Id IN: accountIds];
        for (Account acc : accList){
            acc.Description = 'This is a Customer account';
        }
        update accList;
    }

}