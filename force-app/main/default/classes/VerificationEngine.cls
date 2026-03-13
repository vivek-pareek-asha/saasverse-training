public with sharing class VerificationEngine {

    public static Map<String,Object> verify(String accountName){
        

        Map<String,Object> response = new Map<String,Object>();
		
        
		
        if(accountName.containsIgnoreCase('Test')){
            response.put('verificationStatus','Not Verified');
            response.put('customerScore',30);
            response.put('riskLevel','High');
        }
        else{
            response.put('verificationStatus','Verified');
            response.put('customerScore',82);
            response.put('riskLevel','Low');
        }

        response.put('checkedOn',System.now());
        
        System.debug('API Respose' + response);

        return response;
    }
}