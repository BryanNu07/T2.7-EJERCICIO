import java.util.Scanner;

public class GestionCalificaciones {
    public static void main(String[] args) {
        Scanner scanner = new Scanner(System.in);

        System.out.print("Ingrese la cantidad de estudiantes: ");
        int n = scanner.nextInt();
        scanner.nextLine(); // Limpiar buffer

        String[] nombres = new String[n];
        double[] calificaciones = new double[n];

        // Registrar Calificaciones
        for (int i = 0; i < n; i++) {
            System.out.print("Ingrese el nombre del estudiante " + (i + 1) + ": ");
            nombres[i] = scanner.nextLine();
            System.out.print("Ingrese la calificacion de " + nombres[i] + ": ");
            calificaciones[i] = scanner.nextDouble();
            scanner.nextLine(); // Limpiar buffer
        }

        // Calcular Estadísticas
        double suma = 0;
        int aprobados = 0;
        int reprobados = 0;

        for (int i = 0; i < n; i++) {
            suma += calificaciones[i];
            if (calificaciones[i] >= 7.0) {
                aprobados++;
            } else {
                reprobados++;
            }
        }

        double promedio = suma / n;

        // Mostrar Reporte
        System.out.println("\n------ REPORTE ESTADISTICO ------");
        System.out.println("Promedio general: " + promedio);
        System.out.println("Alumnos aprobados: " + aprobados);
        System.out.println("Alumnos reprobados: " + reprobados);
        System.out.println("---------------------------------");

        // Buscar Estudiante (Búsqueda Secuencial)
        System.out.print("\nIngrese el nombre del estudiante a buscar: ");
        String nombreBuscar = scanner.nextLine();

        boolean encontrado = false;
        int indice = -1;

        for (int i = 0; i < n; i++) {
            if (nombres[i].equalsIgnoreCase(nombreBuscar)) {
                encontrado = true;
                indice = i;
                break;
            }
        }

        // Mostrar Resultados
        if (encontrado) {
            String estado = (calificaciones[indice] >= 7.0) ? "Aprobado" : "Reprobado";
            System.out.println("\nEstudiante encontrado:");
            System.out.println("Nombre: " + nombres[indice]);
            System.out.println("Nota: " + calificaciones[indice]);
            System.out.println("Estado: " + estado);
        } else {
            System.out.println("\nEl estudiante [" + nombreBuscar + "] no se encuentra registrado.");
        }

        scanner.close();
    }
}
