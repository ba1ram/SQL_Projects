INSERT INTO person_order(id, person_id, menu_id, order_date)
SELECT
    generate_series(
        (SELECT COALESCE(MAX(id), 0) FROM person_order) + 1,
        (SELECT COALESCE(MAX(id), 0) FROM person) + (SELECT COALESCE(MAX(id),0) FROM person_order),
        1
    ),
    generate_series(
            (SELECT COALESCE(MIN(id),0) FROM person), (SELECT COALESCE(MAX(id),0) FROM person)
    ),
    (SELECT id FROM menu WHERE pizza_name = 'greek pizza'),
    '2022-02-25';