public class tabletag {
  
    public account acc{get;set;}
    
    public tabletag() {
        acc= new Account();
    }
    
    public pagereference mymethod(){
        insert acc;
        pagereference pf=new pagereference('/'+ acc.id);
        return pf;
    }
    
}