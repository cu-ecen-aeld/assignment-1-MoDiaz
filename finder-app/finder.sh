#!/bin/bash

# Verifica que se hayan proporcionado exactamente 2 argumentos
if [ $# -ne 2 ]; then
    echo "Error: Se requieren dos argumentos: <directorio> <cadena de búsqueda>"
    exit 1
fi

filesdir="$1"
searchstr="$2"

# Verifica que el primer argumento sea un directorio válido
if [ ! -d "$filesdir" ]; then
    echo "Error: '$filesdir' no es un directorio válido"
    exit 1
fi

# Cuenta el número total de archivos en el directorio y subdirectorios
num_files=$(find "$filesdir" -type f | wc -l)

# Cuenta el número total de líneas que contienen la cadena de búsqueda
num_matches=$(grep -r "$searchstr" "$filesdir" 2>/dev/null | wc -l)

# Imprime el resultado
echo "The number of files are $num_files and the number of matching lines are $num_matches"
