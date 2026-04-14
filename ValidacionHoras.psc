Proceso ValidacionHoras
    Definir horas Como Real
    
    Escribir "Ingrese las horas trabajadas en el día:"
    Leer horas
    
    Si horas >= 0 Y horas <= 24 Entonces
        Escribir "Horas válidas"
    Sino
        Escribir "Error: Un empleado no puede trabajar más de 24 horas en un día"
    FinSi
FinProceso