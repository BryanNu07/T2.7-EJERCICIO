Algoritmo GestionCalificaciones
    Definir n, i, aprobados, reprobados Como Entero
    Definir nombres, nombreBuscar, estado Como Cadena
    Definir calificaciones, suma, promedio Como Real
    Definir encontrado Como Logico
    
    Escribir "Ingrese la cantidad de estudiantes:"
    Leer n
    
    Dimension nombres[n]
    Dimension calificaciones[n]
    
    // Registro de datos
    Para i <- 0 Hasta n-1 Con Paso 1 Hacer
        Escribir "Ingrese el nombre del estudiante ", i+1, ":"
        Leer nombres[i]
        Escribir "Ingrese la calificacion de ", nombres[i], ":"
        Leer calificaciones[i]
    FinPara
    
    // Procesamiento estadístico
    suma <- 0
    aprobados <- 0
    reprobados <- 0
    
    Para i <- 0 Hasta n-1 Con Paso 1 Hacer
        suma <- suma + calificaciones[i]
        Si calificaciones[i] >= 7 Entonces
            aprobados <- aprobados + 1
        Sino
            reprobados <- reprobados + 1
        FinSi
    FinPara
    
    promedio <- suma / n
    
    // Mostrar Reporte
    Escribir "------ REPORTE ESTADÍSTICO ------"
    Escribir "Promedio general del grupo: ", promedio
    Escribir "Alumnos aprobados: ", aprobados
    Escribir "Alumnos reprobados: ", reprobados
    Escribir "---------------------------------"
    
    // Búsqueda Secuencial
    Escribir "Ingrese el nombre del estudiante a buscar:"
    Leer nombreBuscar
    
    encontrado <- Falso
    posicion <- -1
    
    Para i <- 0 Hasta n-1 Con Paso 1 Hacer
        Si nombres[i] = nombreBuscar Entonces
            encontrado <- Verdadero
            posicion <- i
            i <- n // Para romper el ciclo
        FinSi
    FinPara
    
    // Mostrar resultado de búsqueda
    Si encontrado = Verdadero Entonces
        Si calificaciones[posicion] >= 7 Entonces
            estado <- "Aprobado"
        Sino
            estado <- "Reprobado"
        FinSi
        Escribir "Estudiante encontrado:"
        Escribir "Nombre: ", nombres[posicion]
        Escribir "Calificación: ", calificaciones[posicion]
        Escribir "Estado: ", estado
    Sino
        Escribir "El estudiante [", nombreBuscar, "] no se encuentra registrado."
    FinSi
    
FinAlgoritmo
