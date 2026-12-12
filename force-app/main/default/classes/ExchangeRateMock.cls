@isTest
global class ExchangeRateMock implements HttpCalloutMock {
    global HttpResponse respond(HttpRequest req) {
        HttpResponse res = new HttpResponse();
        res.setHeader('Content-Type', 'application/json');
        res.setBody('{"result":"success","rates":{"INR":80.0}}');
        res.setStatusCode(200);
        return res;
    }
}