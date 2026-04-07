public with sharing class weatherAppControler {

    @AuraEnabled
    public static string getWeatherDetails(String input){
        String url = 'https://api.openweathermap.org/data/2.5/weather?q=' + input +'&units=metric' + getKey();

        String response = getResponse(url);
        return response;

    }

    public static String getResponse(string strurl){
        Http h = new Http();
        HttpRequest req = new HttpRequest();
        HttpResponse res = new HttpResponse();

        req.setMethod('GET');
        req.setEndpoint(strurl);
        req.setTimeout(120000);
        res= h.send(req);
        String responseBody = res.getBody();
        return responseBody;
    }

    public static string getKey(){
        String key = '449989e7d2d759687d03e27be2dd8055';
        String output = '&appid=' + key;
        return output;
    }
}