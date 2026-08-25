SELECT menu.pizza_name, pizzeria.name, menu.price
FROM menu
JOIN pizzeria ON pizzeria.id = menu.pizzeria_id
WHERE pizza_name = 'mushroom pizza' OR  pizza_name = 'pepperoni pizza'
ORDER BY menu.pizza_name, pizzeria.name