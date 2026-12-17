-- 1. Weather & Event-Enriched Menu Demand Analysis
SELECT
    ec.weather_type,
    ec.is_local_event,
    m.menu_name,
    SUM(ol.quantity) AS total_units_sold,
    ROUND(AVG(r.rating), 2) AS avg_rating,
    SUM(COALESCE(r.reaction_count, 0)) AS total_review_reactions
FROM order_line ol
JOIN visit v ON ol.visit_id = v.visit_id
JOIN external_context ec ON v.context_date = ec.context_date
JOIN menu m ON ol.menu_id = m.menu_id
LEFT JOIN review r ON v.visit_id = r.visit_id
GROUP BY ec.weather_type, ec.is_local_event, m.menu_name
ORDER BY ec.weather_type, total_units_sold DESC;

-- 2. Expected Ingredient Consumption vs. Current Stock (Reorder Alert)
SELECT
    i.ingredient_id,
    i.ingredient_name,
    i.current_stock,
    i.safety_stock_qty,
    SUM(ol.quantity * ri.required_qty) AS recent_consumed_qty,
    CASE
        WHEN i.current_stock <= i.safety_stock_qty THEN 'REORDER_REQUIRED'
        ELSE 'OK'
    END AS stock_status
FROM ingredient i
JOIN recipe_item ri ON i.ingredient_id = ri.ingredient_id
JOIN order_line ol ON ri.menu_id = ol.menu_id
GROUP BY i.ingredient_id, i.ingredient_name, i.current_stock, i.safety_stock_qty
ORDER BY stock_status DESC, recent_consumed_qty DESC;
