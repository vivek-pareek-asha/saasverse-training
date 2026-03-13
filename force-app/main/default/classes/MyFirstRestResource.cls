@RestResource(urlMapping='/accountdata')
global class MyFirstRestResource {
	
    @HttpGet
    global static List<Account> getAccList(){
        return [SELECT Id, Name, AnnualRevenue, NumberOfEmployees, Rating, Industry FROM Account WHERE Industry != null];
    }
    
}