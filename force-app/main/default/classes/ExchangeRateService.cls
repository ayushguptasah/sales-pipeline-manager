public with sharing class ExchangeRateService {
    public static Decimal getUsdToInr() {
        HttpRequest req = new HttpRequest();
        req.setEndpoint('https://open.er-api.com/v6/latest/USD');
        req.setMethod('GET');
        req.setTimeout(10000);
        HttpResponse res = new Http().send(req);
        if (res.getStatusCode() != 200) {
            throw new CalloutException('Rate API failed: ' + res.getStatusCode());
        }
        Map<String, Object> body = (Map<String, Object>) JSON.deserializeUntyped(res.getBody());
        Map<String, Object> rates = (Map<String, Object>) body.get('rates');
        return (Decimal) rates.get('INR');
    }
}