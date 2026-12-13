#!/bin/bash

# Identificar todos los archivos FASTA del directorio actual

# Crear o vaciar el archivo de resultados
> resumen_secuencias.txt

# Recorrer todos los archivos FASTA encontrados
for archivo in *.fasta
do

   #Mostrar el nombre del archivo que se esta analizado
   echo "Analizado archivo: ${archivo}"

   # Contar el numero de secuencia de ADN
   secuencias=$(grep -c "^>" "${archivo}")

   # Guardar el nombre del archivo y el numero de secuencias
   echo "Nombre del archivo: ${archivo} - Numero de secuencias: ${secuencias}" >> resumen_secuencias.txt

done

# Mostrar mensaje de finalizacion
echo "Analisis finalizado"

