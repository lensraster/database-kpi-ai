#!/usr/bin/env bash
cd '/Users/ivan/Documents/study_2026/Debt/Databases'
echo '================================================================'
echo '  ДОДАТОК 18: Процедура GetStudentsByCourse'
echo '  База даних: UniversityDB | MySQL 8.0 (Docker, порт 3307)'
echo '================================================================'
echo ''
echo 'SQL:'
cat <<'EOSQL'
CALL GetStudentsByCourse(3);
EOSQL
echo ''
echo '----------------------------------------------------------------'
echo 'РЕЗУЛЬТАТ:'
echo '----------------------------------------------------------------'
docker exec university-mysql mysql -uroot -prootpass UniversityDB --table -e "CALL GetStudentsByCourse(3);"

echo ''
echo '----------------------------------------------------------------'
echo 'Термінал залишено відкритим для скріншоту (Додаток 18).'
echo '----------------------------------------------------------------'
exec bash
