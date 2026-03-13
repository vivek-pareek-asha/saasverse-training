public with sharing class CustomerVerificationOrgBService {

    @AuraEnabled
    public static Map<String,Object> verifyFromOrgB(Id accountId){

        Account acc = [
            SELECT Id, Name, Customer_Email__c
            FROM Account
            WHERE Id = :accountId
        ];

        /*Map<String,Object> requestData = new Map<String,Object>{
            'email' => acc.Customer_Email__c
        };*/
            Map<String,Object> requestData = new Map<String,Object>{
                'email' => acc.Customer_Email__c,
                'accountName' => acc.Name
            };

        HttpRequest req = new HttpRequest();

        req.setEndpoint('callout:OrgBAuth/services/apexrest/verifyCustomer');
        req.setMethod('POST');
        req.setHeader('Content-Type','application/json');
        req.setBody(JSON.serialize(requestData));

        Http http = new Http();
        HttpResponse res = http.send(req);

        System.debug('STATUS: ' + res.getStatusCode());
        System.debug('BODY: ' + res.getBody());

        Map<String,Object> responseData =
        (Map<String,Object>)JSON.deserializeUntyped(res.getBody());

        acc.Verification_Status__c =
        (String)responseData.get('verificationStatus');

        acc.Customer_Score__c =
        (Integer)responseData.get('customerScore');

        acc.Risk_Level__c =
        (String)responseData.get('riskLevel');

        acc.Last_Verified_Date__c = System.now();

        update acc;

        return responseData;
    }
}