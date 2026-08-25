WITH 
    manVisits AS(
    SELECT pizzeria.name, COUNT(*) AS man_count
    FROM person_visits
    JOIN person ON person.id = person_visits.person_id
    JOIN pizzeria ON pizzeria.id = pizzeria_id
    WHERE person.gender = 'male'
    GROUP BY pizzeria.name
    ),
    
    womanVisits AS(
    SELECT pizzeria.name, COUNT(*) AS woman_count
    FROM person_visits
    JOIN person ON person.id = person_visits.person_id
    JOIN pizzeria ON pizzeria.id = pizzeria_id
    WHERE person.gender = 'female'
    GROUP BY pizzeria.name
    )

SELECT manVisits.name AS pizzeria_name
FROM manVisits
FULL JOIN womanVisits ON manVisits.name = womanVisits.name
WHERE COALESCE(man_count, 0) <> COALESCE(woman_count, 0)
ORDER BY pizzeria_name