#!/bin/bash

usage() {
    echo "Путь и время: $0 <путь_к_каталогу> <количество_дней>"
    exit 1
}

#проверяю кол-во параметров
if [[ $# -lt 2 ]]; then
    usage
fi

TARGET_DIR="$1"
DAYS="$2"

#проверяю каталог
if [[ ! -d "$TARGET_DIR" ]]; then
    echo "Каталог '$TARGET_DIR' не существует." >&2
    exit 1
fi

#проверяю число ли второй параметр
if [[ ! "$DAYS" =~ ^[0-9]+$ ]]; then
    echo "'$DAYS' не целое число." >&2
    exit 1
fi

echo "Запуск очистки"
echo "Каталог $TARGET_DIR"
echo "Файлы старшe $DAYS дней"

find "$TARGET_DIR" -maxdepth 1 -type f -mtime +"$DAYS" -print -delete

#код возврата команды find
if [[ $? -eq 0 ]]; then
    echo "Очищено"
else
    echo "Ошибка" >&2
    exit 1
fi
