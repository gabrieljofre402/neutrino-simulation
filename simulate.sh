#!/bin/bash

# Configuración
NUM_FILES=1000

# Inicializar variables para el tiempo
start_time=0
end_time=0

# Crear archivos
for i in $(seq 1 $NUM_FILES); do
    # Formatear el número con 4 dígitos (ej: 0001.txt)
    filename=$(printf "%04d.txt" $i)
    
    # Obtener fecha actual y marca de tiempo en segundos
    current_date=$(date)
    current_time_sec=$(date +%s)
    
    # Generar número aleatorio entre 0 y 10
    random_events=$((RANDOM % 11))
    
    # Escribir en el archivo
    echo "$current_date $random_events" > $filename
    
    # Guardar la marca de tiempo del primer y último evento
    if [ $i -eq 1 ]; then
        start_time=$current_time_sec
    fi
    if [ $i -eq $NUM_FILES ]; then
        end_time=$current_time_sec
    fi
done

# Calcular el tiempo total y promedio entre eventos
total_time=$((end_time - start_time))
average_time=$(echo "scale=2; $total_time / ($NUM_FILES - 1)" | bc)  # bc para decimales

# Crear archivo performance.txt
echo "Tiempo total de simulación: $total_time segundos" > performance.txt
echo "Número de eventos: $NUM_FILES" >> performance.txt
echo "Tiempo promedio entre eventos: $average_time segundos" >> performance.txt

# Combinar todos los archivos de eventos en results.txt
cat [0-9][0-9][0-9][0-9].txt > results.txt

echo "Simulación completada. Se generaron $NUM_FILES archivos."
