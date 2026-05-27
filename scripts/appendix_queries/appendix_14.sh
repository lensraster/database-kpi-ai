#!/usr/bin/env bash
cd '/Users/ivan/Documents/study_2026/Debt/Databases'
echo '================================================================'
echo '  ДОДАТОК 14: SQL-запит детального навантаження'
echo '  База даних: UniversityDB | MySQL 8.0 (Docker, порт 3307)'
echo '================================================================'
echo ''
echo 'SQL:'
cat <<'EOSQL'
SELECT * FROM Workload;
EOSQL
echo ''
echo '----------------------------------------------------------------'
echo 'РЕЗУЛЬТАТ:'
echo '----------------------------------------------------------------'
docker exec university-mysql mysql -uroot -prootpass UniversityDB --table -e "SELECT * FROM Workload;"

echo ''
echo '----------------------------------------------------------------'
echo 'Термінал залишено відкритим для скріншоту (Додаток 14).'
echo '----------------------------------------------------------------'
exec bash
