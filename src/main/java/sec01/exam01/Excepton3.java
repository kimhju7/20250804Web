package sec01.exam01;

public class Excepton3 {
	
	public static void method() throws ClassNotFoundException {
		Class.forName("asdfadfasdF");
	}
	
	public static void main(String[] args) {
		try {
			method();
		} catch (ClassNotFoundException e) {
			// TODO Auto-generated catch block
			e.printStackTrace();
		}

	}

}
