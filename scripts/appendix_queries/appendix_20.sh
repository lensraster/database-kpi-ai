#!/usr/bin/env bash
cd '/Users/ivan/Documents/study_2026/Debt/Databases'
echo '================================================================'
echo '  ДОДАТОК 20: Функція GetInstructorTotalWorkload'
echo '  База даних: UniversityDB | MySQL 8.0 (Docker, порт 3307)'
echo '================================================================'
echo ''
echo 'SQL:'
cat <<'EOSQL'
SELECT GetInstructorTotalWorkload(1, '2024-2025') AS total_workload;
EOSQL
echo ''
echo '----------------------------------------------------------------'
echo 'РЕЗУЛЬТАТ:'
echo '----------------------------------------------------------------'
docker exec university-mysql mysql -uroot -prootpass UniversityDB --table -e "SELECT GetInstructorTotalWorkload(1, '2024-2025') AS total_workload;"

echo ''
echo '----------------------------------------------------------------'
echo 'Термінал залишено відкритим для скріншоту (Додаток 20).'
echo '----------------------------------------------------------------'
exec bash
