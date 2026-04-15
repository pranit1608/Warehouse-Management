public class accconopp {
    public account acc{get;set;}
    public contact con{get;set;}
    public Opportunity opp{get;set;}
        
    
     public accconopp() {
        acc= new Account();
         con= new contact();
         opp= new Opportunity();
    }
    
    public void mymethod3(){
        insert acc;
       
        insert opp;
    }
    

}