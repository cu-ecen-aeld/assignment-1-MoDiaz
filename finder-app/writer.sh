#!/bin/bash

# Verifica que se hayan proporcionado exactamente 2 argumentos
if [ $# -ne 2 ]; then
    echo "Error: Se requieren dos argumentos: <ruta del archivo> <texto a escribir>"
    exit 1
fi

writefile="$1"
writestr="$2"

# Extrae el directorio del archivo
dirpath=$(dirname "$writefile")

# Crea el directorio si no existe
mkdir -p "$dirpath"
if [ $? -ne 0 ]; then
    echo "Error: No se pudo crear el directorio '$dirpath'"
    exit 1
fi

# Escribe el contenido en el archivo (sobrescribe si existe)
echo "$writestr" > "$writefile"
if [ $? -ne 0 ]; then
    echo "Error: No se pudo crear el archivo '$writefile'"
    exit 1
fi
