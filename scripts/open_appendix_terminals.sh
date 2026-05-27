#!/usr/bin/env bash
set -euo pipefail

BASE="/Users/ivan/Documents/study_2026/Debt/Databases"
QUERIES_DIR="${BASE}/scripts/appendix_queries"
CONTAINER="university-mysql"
MYSQL="docker exec ${CONTAINER} mysql -uroot -prootpass UniversityDB --table"

mkdir -p "${QUERIES_DIR}"

write_query_script() {
  local file="$1"
  local appendix="$2"
  local title="$3"
  local sql="$4"
  local extra="${5:-}"

  cat > "${file}" <<SCRIPT
#!/usr/bin/env bash
cd '${BASE}'
echo '================================================================'
echo '  ДОДАТОК ${appendix}: ${title}'
echo '  База даних: UniversityDB | MySQL 8.0 (Docker, порт 3307)'
echo '================================================================'
echo ''
echo 'SQL:'
cat <<'EOSQL'
${sql}
EOSQL
echo ''
echo '----------------------------------------------------------------'
echo 'РЕЗУЛЬТАТ:'
echo '----------------------------------------------------------------'
${MYSQL} -e "${sql//\"/\\\"}"
${extra}
echo ''
echo '----------------------------------------------------------------'
echo 'Термінал залишено відкритим для скріншоту (Додаток ${appendix}).'
echo '----------------------------------------------------------------'
exec bash
SCRIPT
  chmod +x "${file}"
}

write_query_script "${QUERIES_DIR}/appendix_02.sh" "2" \
  "SQL-запит отримання студентів факультету" \
  "SELECT s.surname, s.name, g.group_name FROM Students s JOIN GroupsTable g ON s.group_id = g.group_id;"

write_query_script "${QUERIES_DIR}/appendix_04.sh" "4" \
  "SQL-запит обчислення навантаження викладачів" \
  "SELECT teacher_id, SUM(hours) AS total_hours FROM Workload GROUP BY teacher_id;"

write_query_script "${QUERIES_DIR}/appendix_06.sh" "6" "SQL-запит пошуку відмінників" \
  "SELECT * FROM Students WHERE scholarship > 2500;"

write_query_script "${QUERIES_DIR}/appendix_08.sh" "8" "SQL-запит дипломних робіт" \
  "SELECT topic FROM DiplomaWorks;"

write_query_script "${QUERIES_DIR}/appendix_10.sh" "10" "SQL-запит отримання керівників дипломних робіт" \
  "SELECT surname, name FROM Teachers;"

write_query_script "${QUERIES_DIR}/appendix_12.sh" "12" "SQL-запит викладачів факультету" \
  "SELECT surname, category FROM Teachers;"

write_query_script "${QUERIES_DIR}/appendix_14.sh" "14" "SQL-запит детального навантаження" \
  "SELECT * FROM Workload;"

write_query_script "${QUERIES_DIR}/appendix_15.sh" "15" "SQL-запит загального навантаження" \
  "SELECT SUM(hours) AS total_workload FROM Workload;"

write_query_script "${QUERIES_DIR}/appendix_18.sh" "18" "Процедура GetStudentsByCourse" \
  "CALL GetStudentsByCourse(3);"

write_query_script "${QUERIES_DIR}/appendix_20.sh" "20" "Функція GetInstructorTotalWorkload" \
  "SELECT GetInstructorTotalWorkload(1, '2024-2025') AS total_workload;"

write_query_script "${QUERIES_DIR}/appendix_22.sh" "22" "SQL-запит навантаження кафедри" \
  "SELECT * FROM Teachers;"

write_query_script "${QUERIES_DIR}/appendix_23.sh" "23" "Тригер prevent_assistant_lectures" \
  "SHOW CREATE TRIGGER prevent_assistant_lectures;"

write_query_script "${QUERIES_DIR}/appendix_24.sh" "24" "Таблиця Grades_Audit" \
  "DESCRIBE Grades_Audit;" \
  "echo ''; echo 'Приклад записів аудиту:'; ${MYSQL} -e 'SELECT * FROM Grades_Audit;'"

write_query_script "${QUERIES_DIR}/appendix_25.sh" "25" "Тригер log_grade_update" \
  "SHOW CREATE TRIGGER log_grade_update;"

for script in "${QUERIES_DIR}"/appendix_*.sh; do
  # Запуск у фоні, щоб osascript не чекав exec bash у кожному вікні
  osascript -e "tell application \"Terminal\" to do script \"bash '${script}'\"" &
  sleep 0.4
done
wait

echo "Відкрито 14 терміналів із запитами з додатків."
