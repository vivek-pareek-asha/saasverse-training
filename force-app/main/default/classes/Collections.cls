public class Collections{
    
    public static void listMethods(){
		
        List<String> strlist = new List<String>{'Apple', 'Banana', 'Grape'};
            System.debug(strlist);
        	strlist.add('Orange');
            System.debug(strlist);
			strlist.remove(1);
            System.debug(strlist);
    }
}