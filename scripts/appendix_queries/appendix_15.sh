#!/usr/bin/env bash
cd '/Users/ivan/Documents/study_2026/Debt/Databases'
echo '================================================================'
echo '  ДОДАТОК 15: SQL-запит загального навантаження'
echo '  База даних: UniversityDB | MySQL 8.0 (Docker, порт 3307)'
echo '================================================================'
echo ''
echo 'SQL:'
cat <<'EOSQL'
SELECT SUM(hours) AS total_workload FROM Workload;
EOSQL
echo ''
echo '----------------------------------------------------------------'
echo 'РЕЗУЛЬТАТ:'
echo '----------------------------------------------------------------'
docker exec university-mysql mysql -uroot -prootpass UniversityDB --table -e "SELECT SUM(hours) AS total_workload FROM Workload;"

echo ''
echo '----------------------------------------------------------------'
echo 'Термінал залишено відкритим для скріншоту (Додаток 15).'
echo '----------------------------------------------------------------'
exec bash
