#!/bin/sh

LIMIT=${LIMIT:-80}

DF_OUTPUT=$(df -h /)
USED_LINE=$(echo "$DF_OUTPUT" | sed -n '2p')
USED_PERCENT=$(echo "$USED_LINE" | tr -s ' ' | cut -d ' ' -f 5)
USED=$(echo "$USED_PERCENT" | tr -d '%')

echo "Использование диска: ${USED}%"

if [ "$USED" -ge "$LIMIT" ]; then
  echo "ВНИМАНИЕ: использование диска превышает ${LIMIT}%"
else
  echo "Всё в порядке: использование диска ниже ${LIMIT}%"
fi

sleep 60


