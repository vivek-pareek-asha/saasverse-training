@RestResource(urlMapping='/getaccountdata')
global class MySecondRestResource {
	
    @HttpPost
    global static List<Account> getRecords(){
        return [SELECT Id, Name FROM Account];
    }
    
}