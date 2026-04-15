public class removerec1 {

    public ApexPages.StandardSetController controller {get;set;}
    
    public list <contact> con{get;set;}
    
    public removerec1(ApexPages.StandardSetController controller){
        con = new list <contact>();
        this.controller = controller;
        
    }
    
    
    
    
}