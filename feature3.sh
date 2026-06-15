#!/bin/bash

mkdir -p ./processing ./out

while true; do
    # Controlla se ci sono file nella cartella ./processing
    FILES=$(ls ./processing 2>/dev/null)

    if [ -n "$FILES" ]; then
        for FILE in ./processing/*; do
            # Sposta ogni file in ./out
            mv "$FILE" ./out/
            echo "Spostato in out: $(basename $FILE)"
        done
    else
        echo "Nessun file in ./processing - $(date +"%H:%M:%S")"
    fi

    sleep 30
done
