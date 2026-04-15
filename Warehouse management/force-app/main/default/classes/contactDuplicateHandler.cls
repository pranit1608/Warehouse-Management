public class contactDuplicateHandler { 
    public static void preventDuplication (List <contact> newcon){
        set <String> phoneNo = new set <string>();
        for (contact con: newcon){
            if (string.isnotblank(con.Phone)){
               phoneNo.add(con.Phone);
                
            }
        }
        
        list <contact> oldcontact = new list <contact> ();
        if (!phoneNo.isempty ()){
            oldcontact=[select Id, Lastname, phone,email from contact where phone =: phoneNo];
        }
        
        set <string> duplicatePhoneBa = new set <string> ();
        
        for (contact con: newcon){
            if (string.isnotblank (con.Phone)){
                string phone= con.Phone;
                for (contact existing : oldcontact){
                    if (existing.Phone == phone){
                        con.adderror('Contact is alreday Existist');
                    }
                }
                
                if (duplicatePhoneBa.contains(phone)){
                    con.adderror('Duplicate Phone No Exist');
                } else {
                    duplicatePhoneBa.add(phone);
                }
            }
        }
    }
                                      

}