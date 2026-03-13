public with sharing class CustomerVerificationService {

    @AuraEnabled
    public static Map<String,Object> verifyAccount(Id accountId){

        Account acc = [
            SELECT Id, Name, Customer_Email__c
            FROM Account
            WHERE Id = :accountId
            LIMIT 1
        ];

        Map<String,Object> responseData =
        VerificationEngine.verify(acc.Name);

        Integer score =
        Integer.valueOf(responseData.get('customerScore').toString());

        acc.Verification_Status__c =
        (String)responseData.get('verificationStatus');

        acc.Customer_Score__c = score;
        acc.Risk_Level__c =
        (String)responseData.get('riskLevel');

        acc.Last_Verified_Date__c = System.now();
        acc.Priority_Customer__c = (score > 80);

        update acc;

        return responseData;
        //checking
    }
}