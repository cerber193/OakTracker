#!bin/bash
TRASHLOAD=80
DATE=$( date +"%Y-%m-%d_%H-%M")
USAGE=$(df -h / | awk 'NR == 2 {print $5}' | sed 's/%//')
echo "[$DATE] Проверка свободного места на диске..."
if [ $USAGE -gt $TRASHLOAD ]; then #GT == > ; LT == <
  echo "[Warning] you have $USAGE"
else
  echo "Всё в порядке. Занято: $USAGE%"
fi