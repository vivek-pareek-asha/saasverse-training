@RestResource(urlMapping='/verifyCustomer')
global with sharing class MockVerificationAPI {

    @HttpPost
    global static void verifyCustomer(){

        RestRequest req = RestContext.request;
        RestResponse res = RestContext.response;

        Map<String,Object> requestData =
        (Map<String,Object>)JSON.deserializeUntyped(req.requestBody.toString());
		
        String accountName = (String)requestData.get('accountName');

        Map<String,Object> response =
        VerificationEngine.verify(accountName);

        res.responseBody = Blob.valueOf(JSON.serialize(response));
    }
}