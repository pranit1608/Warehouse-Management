public class PostalPinClass {
@AuraEnabled
    public static  list<string> getpindetails (string pin){
        pin=Pin;
         //List<Object> mapJsonData = new  List<Object>();
        list<string> strResponse = new list<string>();
        Http http = new Http();
        HttpRequest req = new HttpRequest();
        req.setEndpoint('https://api.postalpincode.in/pincode/'+Pin);
        req.setMethod('GET');
     
        HttpResponse response = http.send(req);
        system.debug('Response Code'+response.getStatusCode());
        if(response.getStatusCode() == 200){
            system.debug('Response  :'+response.getBody());
            strResponse.add(((response.getBody())));
            return strResponse;
        }
     return null;
    }
}