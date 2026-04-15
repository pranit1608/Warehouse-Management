public with sharing class WeatherService {

    public class WeatherDTO {
        @AuraEnabled public Decimal tempC;
        @AuraEnabled public Decimal feelsLikeC;
        @AuraEnabled public Decimal minTempC;
        @AuraEnabled public Decimal maxTempC;
        @AuraEnabled public Integer humidity;
        @AuraEnabled public Integer pressure;
    }

    public class CityDTO {
        @AuraEnabled public String name;
        @AuraEnabled public String state;
        @AuraEnabled public String country;
        @AuraEnabled public String displayName;
    }

    // Kelvin → Celsius
    private static Decimal toCelsius(Decimal kTemp) {
        if (kTemp == null) return null;
        return (kTemp - 273.15).setScale(2);
    }

    //  City Suggestions (Geocoding API)
    @AuraEnabled(cacheable=true)
    public static List<CityDTO> getCitySuggestions(String searchText) {

        if(String.isBlank(searchText) || searchText.length() < 2){
            return new List<CityDTO>();
        }

        String geoUrl =
            'http://api.openweathermap.org/geo/1.0/direct?q='
            + EncodingUtil.urlEncode(searchText, 'UTF-8')
            + '&limit=5&appid=' + System.Label.WeatherMapAPIKey;

        Http http = new Http();
        HttpRequest req = new HttpRequest();
        req.setEndpoint(geoUrl);
        req.setMethod('GET');
        req.setTimeout(60000);

        HttpResponse res = http.send(req);

        List<Object> rawList = (List<Object>) JSON.deserializeUntyped(res.getBody());

        List<CityDTO> result = new List<CityDTO>();

        for(Object obj : rawList){
            Map<String, Object> m = (Map<String, Object>) obj;

            CityDTO dto = new CityDTO();
            dto.name = (String) m.get('name');
            dto.state = (String) m.get('state');
            dto.country = (String) m.get('country');

            // Display text for dropdown
            String display = dto.name;
            if(!String.isBlank(dto.state)) display += ', ' + dto.state;
            if(!String.isBlank(dto.country)) display += ', ' + dto.country;

            dto.displayName = display;
            result.add(dto);
        }

        return result;
    }

    //  Weather Details
    @AuraEnabled(cacheable=true)
    public static WeatherDTO getWeatherDetails(String cityName){

        String endPointURL = System.Label.WeatherMapApiEndpoint + cityName
            + '&appid=' + System.Label.WeatherMapAPIKey;

        Http wHttp = new Http();
        HttpRequest weatherRequest = new HttpRequest();
        weatherRequest.setEndpoint(endPointURL);
        weatherRequest.setMethod('GET');
        weatherRequest.setTimeout(60000);

        HttpResponse weatherResponse = wHttp.send(weatherRequest);

        Map<String, Object> data = (Map<String, Object>) JSON.deserializeUntyped(weatherResponse.getBody());
        WeatherDTO dto = new WeatherDTO();

        Map<String, Object> mainData = (Map<String, Object>) data.get('main');

        Decimal tempK = (Decimal) mainData.get('temp');
        Decimal feelsLikeK = (Decimal) mainData.get('feels_like');
        Decimal minTempK = (Decimal) mainData.get('temp_min');
        Decimal maxTempK = (Decimal) mainData.get('temp_max');

        dto.tempC = toCelsius(tempK);
        dto.feelsLikeC = toCelsius(feelsLikeK);
        dto.minTempC = toCelsius(minTempK);
        dto.maxTempC = toCelsius(maxTempK);

        dto.pressure = (Integer) mainData.get('pressure');
        dto.humidity = (Integer) mainData.get('humidity');

        return dto;
    }
}