#!/usr/bin/env bash
# Usage: run_appendix_terminal.sh <appendix_num> <title> <sql_or_command>
set -euo pipefail

APPENDIX="$1"
TITLE="$2"
SQL="$3"

CONTAINER="${MYSQL_CONTAINER:-university-mysql}"
MYSQL_CMD=(docker exec "$CONTAINER" mysql -uroot -prootpass UniversityDB --table)

clear
echo "================================================================"
echo "  ДОДАТОК ${APPENDIX}: ${TITLE}"
echo "  База даних: UniversityDB | MySQL 8.0 (Docker)"
echo "================================================================"
echo ""
echo "SQL:"
echo "${SQL}"
echo ""
echo "----------------------------------------------------------------"
echo "РЕЗУЛЬТАТ:"
echo "----------------------------------------------------------------"

if [[ "${SQL}" == SHOW* ]] || [[ "${SQL}" == DESCRIBE* ]] || [[ "${SQL}" == CALL* ]]; then
  "${MYSQL_CMD[@]}" -e "${SQL}"
else
  "${MYSQL_CMD[@]}" -e "${SQL}"
fi

echo ""
echo "----------------------------------------------------------------"
echo "Термінал залишено відкритим для скріншоту (Додаток ${APPENDIX})."
echo "----------------------------------------------------------------"

# Keep shell open for screenshots
while true; do sleep 3600; done
