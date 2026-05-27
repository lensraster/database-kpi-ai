#!/usr/bin/env bash
cd '/Users/ivan/Documents/study_2026/Debt/Databases'
echo '================================================================'
echo '  ДОДАТОК 2: SQL-запит отримання студентів факультету'
echo '  База даних: UniversityDB | MySQL 8.0 (Docker, порт 3307)'
echo '================================================================'
echo ''
echo 'SQL:'
cat <<'EOSQL'
SELECT s.surname, s.name, g.group_name FROM Students s JOIN GroupsTable g ON s.group_id = g.group_id;
EOSQL
echo ''
echo '----------------------------------------------------------------'
echo 'РЕЗУЛЬТАТ:'
echo '----------------------------------------------------------------'
docker exec university-mysql mysql -uroot -prootpass UniversityDB --table -e "SELECT s.surname, s.name, g.group_name FROM Students s JOIN GroupsTable g ON s.group_id = g.group_id;"

echo ''
echo '----------------------------------------------------------------'
echo 'Термінал залишено відкритим для скріншоту (Додаток 2).'
echo '----------------------------------------------------------------'
exec bash
