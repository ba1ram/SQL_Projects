WITH fromFirstEx AS (
    SELECT menu.id
    FROM menu
    WHERE menu.id NOT IN (SELECT menu_id FROM person_order)
    ORDER BY menu.id
)

SELECT menu.pizza_name, menu.price, pizzeria.name AS pizzeria_name
FROM fromFirstEx
JOIN menu ON menu.id = fromFirstEx.id
JOIN pizzeria ON menu.pizzeria_id = pizzeria.id
ORDER BY  menu.pizza_name,  menu.price