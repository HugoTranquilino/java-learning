/*
- Dentro de este pequeño ejercició, se muestra el clasico ¡Hola Mundo!
- Posteriormente agregue el uso de la clase Scanner
	- Scanner simplifica la captura de datos del usuario
	# Los metodos comunes de Scanner son:
		- nextLine(): Lee una línea completa de texto.
		- nextInt(): Lee un número entero.
		- nextDouble(): Lee un número de punto flotante.
		- nextBoolean(): Lee un valor booleano.
		- next(): Lee la siguiente palabra (token) separada por espacios en blanco por defecto.
*/
package movie.play;

import java.util.Scanner;

public class Main {
	public static void main(String[] args){
		System.out.println("Bienvenido a Movie Play");

		Scanner scanner = new Scanner(System.in);

		System.out.println("¿Cuál es tú nombre?");
		String nombre = scanner.nextLine();

		System.out.println(nombre + " cuántos años tienes?");
		int edad = scanner.nextInt();

		System.out.println(nombre + " puedes ver contenido +" + edad);

		scanner.close();

	}
}
