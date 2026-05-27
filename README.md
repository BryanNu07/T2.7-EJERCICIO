# Sistema de Gestión y Análisis de Calificaciones 📊

Este repositorio contiene la solución e implementación de la **Práctica de Laboratorio T2.7**. El sistema es una aplicación automatizada de escritorio desarrollada para procesar, analizar y gestionar las calificaciones del examen final de un grupo de estudiantes, incluyendo métricas estadísticas y un módulo de consulta mediante búsqueda lineal.

---

##  Descripción del Proyecto (Análisis)

El sistema está diseñado para gestionar las calificaciones de un grupo de $N$ estudiantes utilizando arreglos unidimensionales indexados en memoria: `nombres` (para las identificaciones de los alumnos) y `calificaciones` (para sus respectivas notas). 

El procesamiento de datos se ejecuta en varias etapas esenciales:
1. **Registro:** Captura dinámica y emparejada de datos por teclado.
2. **Procesamiento Estadístico:** Un ciclo secuencial acumula las notas para calcular el promedio general del curso. Simultáneamente, evalúa mediante estructuras condicionales si cada nota es mayor o igual a 7 (Aprobado) o menor a 7 (Reprobado), incrementando contadores específicos.
3. **Búsqueda Secuencial:** Un módulo de consulta lineal compara un nombre ingresado (`nombreBuscar`) con el arreglo de registros. Al hallar una coincidencia exacta, extrae la posición para desplegar la nota y el estado del estudiante. Si recorre el arreglo sin éxito, arroja un mensaje controlado de error.

---

##  Estructura del Repositorio

Para mantener el proyecto limpio y organizado bajo estándares de desarrollo, los archivos se distribuyen de la siguiente manera:

```text
gestion-calificaciones/
│
├── cpp/
│   └── main.cpp                  # Código fuente implementado en C++
│
├── java/
│   └── GestionCalificaciones.java # Código fuente implementado en Java
│
├── psc/
│   └── gestion_calificaciones.psc # Archivo de pseudocódigo nativo para PSeInt
│
├── docs/
│   └── diagrama_flujo.png        # Diagrama de flujo exportado de la lógica
│
└── README.md                     # Documentación general (este archivo)