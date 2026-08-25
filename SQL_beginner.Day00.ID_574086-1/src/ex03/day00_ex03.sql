SELECT DISTINCT person_id
FROM person_visits
WHERE (visit_date BETWEEN '2022-01-6' AND '2022-01-9') OR pizzeria_id = 2
ORDER BY person_id DESC;