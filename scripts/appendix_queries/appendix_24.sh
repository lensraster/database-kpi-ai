#!/usr/bin/env bash
cd '/Users/ivan/Documents/study_2026/Debt/Databases'
echo '================================================================'
echo '  ДОДАТОК 24: Таблиця Grades_Audit'
echo '  База даних: UniversityDB | MySQL 8.0 (Docker, порт 3307)'
echo '================================================================'
echo ''
echo 'SQL:'
cat <<'EOSQL'
DESCRIBE Grades_Audit;
EOSQL
echo ''
echo '----------------------------------------------------------------'
echo 'РЕЗУЛЬТАТ:'
echo '----------------------------------------------------------------'
docker exec university-mysql mysql -uroot -prootpass UniversityDB --table -e "DESCRIBE Grades_Audit;"
echo ''; echo 'Приклад записів аудиту:'; docker exec university-mysql mysql -uroot -prootpass UniversityDB --table -e 'SELECT * FROM Grades_Audit;'
echo ''
echo '----------------------------------------------------------------'
echo 'Термінал залишено відкритим для скріншоту (Додаток 24).'
echo '----------------------------------------------------------------'
exec bash
