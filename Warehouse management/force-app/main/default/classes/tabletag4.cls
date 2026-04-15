public class tabletag4 {
    public Student__c st{get;set;}

    public tabletag4(){
        
        st= new Student__c();      
    }
    
    public pagereference mymethode(){
        insert st;
        pagereference pk= new pagereference('/'+ st.Id);
         return pk;        
    }
}