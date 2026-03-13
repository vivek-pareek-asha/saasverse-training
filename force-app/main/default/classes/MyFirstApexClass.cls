public class MyFirstApexClass {
    
    public static void myMethod(){
        system.debug('Hello World');
    }
    
    public static void sum(){
        system.debug(8+9);
		final Integer num1 = 89;
        system.debug(num1);
		String str = 'Hello World';
		Blob b = Blob.valueOf(str);
        system.debug(b);
    }
    public static void dateMethod(){
        Date d = Date.newInstance(2011, 5, 23);
        system.debug(d);
        Date newd = d.addDays(5);
        system.debug(newd);
    }

}