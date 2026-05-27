#include <iostream>
#include <vector>
#include <string>

using namespace std;

int main() {
    int n;
    cout << "Ingrese la cantidad de estudiantes: ";
    cin >> n;
    cin.ignore(); // Limpiar el buffer del teclado

    vector<string> nombres(n);
    vector<double> calificaciones(n);

    // Registrar Calificaciones
    for (int i = 0; i < n; i++) {
        cout << "Ingrese el nombre del estudiante " << i + 1 << ": ";
        getline(cin, nombres[i]);
        cout << "Ingrese la calificacion de " << nombres[i] << ": ";
        cin >> calificaciones[i];
        cin.ignore(); 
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
    cout << "\n------ REPORTE ESTADISTICO ------\n";
    cout << "Promedio general: " << promedio << endl;
    cout << "Alumnos aprobados: " << aprobados << endl;
    cout << "Alumnos reprobados: " << reprobados << endl;
    cout << "---------------------------------\n";

    // Buscar Estudiante (Busqueda Secuencial)
    string nombreBuscar;
    cout << "\nIngrese el nombre del estudiante a buscar: ";
    getline(cin, nombreBuscar);

    bool encontrado = false;
    int indice = -1;

    for (int i = 0; i < n; i++) {
        if (nombres[i] == nombreBuscar) {
            encontrado = true;
            indice = i;
            break; // Romper ciclo al encontrarlo
        }
    }

    // Mostrar Resultados de Búsqueda
    if (encontrado) {
        string estado = (calificaciones[indice] >= 7.0) ? "Aprobado" : "Reprobado";
        cout << "\nEstudiante encontrado:\n";
        cout << "Nombre: " << nombres[indice] << "\n";
        cout << "Nota: " << calificaciones[indice] << "\n";
        cout << "Estado: " << estado << "\n";
    } else {
        cout << "\nEl estudiante [" << nombreBuscar << "] no se encuentra registrado.\n";
    }

    return 0;
}
