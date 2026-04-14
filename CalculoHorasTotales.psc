Proceso CalculoHorasTotales
    Definir numTareas, i, opcion, continuar, otraConsulta Como Entero
    Definir horas, totalProyecto, sumaTarea Como Real
    
    totalProyecto <- 0
    
    Escribir "Ingrese el número de tareas:"
    Leer numTareas
    
    Dimension horasTarea[numTareas]
    
    Para i <- 1 Hasta numTareas Hacer
        
        sumaTarea <- 0
        
        Escribir "---- TAREA ", i, " ----"
        
        Repetir
            
            Repetir
                Escribir "Ingrese horas trabajadas (0 - 24):"
                Leer horas
                
                Si horas < 0 O horas > 24 Entonces
                    Escribir "Error: debe ingresar un valor entre 0 y 24"
                FinSi
                
            Hasta Que horas >= 0 Y horas <= 24
            
            sumaTarea <- sumaTarea + horas
            
            Escribir "¿Desea agregar otro registro a esta tarea?"
            Escribir "1. Si"
            Escribir "2. No"
            Leer continuar
            
        Hasta Que continuar = 2
        
        horasTarea[i] <- sumaTarea
        totalProyecto <- totalProyecto + sumaTarea
        
    FinPara
    
    
    // MENÚ DE CONSULTAS
    Repetir
        
        Escribir "-----------------------------"
        Escribir "1. Ver horas por tarea"
        Escribir "2. Ver total del proyecto"
        Escribir "Seleccione una opción:"
        Leer opcion
        
        Segun opcion Hacer
            
            1:
                Para i <- 1 Hasta numTareas Hacer
                    Escribir "Tarea ", i, ": ", horasTarea[i], " horas acumuladas"
                FinPara
                
            2:
                Escribir "Total de horas del proyecto: ", totalProyecto
                
            De Otro Modo:
                Escribir "Opción inválida"
                
        FinSegun
        
        Escribir "-----------------------------"
        Escribir "¿Desea realizar otra consulta?"
        Escribir "1. Si"
        Escribir "2. No"
        Leer otraConsulta
        
    Hasta Que otraConsulta = 2
	
FinProceso