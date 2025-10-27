#!/bin/bash

# Перевірка наявності рівно двох параметрів
if [ "$#" -ne 2 ]; then
    echo "Помилка: Скрипт вимагає рівно два числові параметри."
    echo "Приклад використання: $0 10 5"
    exit 1
fi

# Присвоєння змінниx
PARAM1=$1
PARAM2=$2
SCRIPT_NAME=$0

if [ "$PARAM1" -gt "$PARAM2" ]; then
    echo "Перший параметр ($PARAM1) більше другого ($PARAM2)."
    echo "Список псевдонімів (alias):"
    alias
else
    echo "Перший параметр ($PARAM1) не більше другого ($PARAM2)."
    SCRIPT_SIZE=$(stat -c%s "$SCRIPT_NAME")
    echo "Розмір файлу скрипта:"
    echo "Розмір '$SCRIPT_NAME': $SCRIPT_SIZE байт."
fi
