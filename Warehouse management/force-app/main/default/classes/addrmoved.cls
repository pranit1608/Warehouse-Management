public class addrmoved {
    public string Add{get;set;}
    public string Remove{get;set;}
    public integer removeindex{get;set;}
    
    public list <string> addname{get;set;}
    
    public addrmoved(){
        addname = new list<string>();
        
    }
    
    public void adding(){
        addname.add(Add);
    }
    
    public void removing(){
       for (Integer i = addname.size() - 1; i >= 0; i--) {
    if (addname[i] == Remove) {
        addname.remove(i);
    }
}
       
        
    }
    public void indexere(){
         addname.remove(removeindex);
    }
    
    
}