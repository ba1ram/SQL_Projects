SELECT 
    COALESCE(person.name, '-') AS person_name,
    visit_date,
    COALESCE(pizzeria.name, '-') AS pizzeria_name
FROM (SELECT * FROM person_visits WHERE person_visits.visit_date BETWEEN '2022-01-01' AND '2022-01-03') AS selectedDate
FULL JOIN person ON person.id = selectedDate.person_id
FULL JOIN pizzeria ON pizzeria.id = selectedDate.pizzeria_id
ORDER BY person_name, visit_date, pizzeria_name