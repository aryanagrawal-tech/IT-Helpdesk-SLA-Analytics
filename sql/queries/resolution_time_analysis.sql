USE it_helpdesk_sla;

-- 9. Ticket Resolution Time Analysis by Category
SELECT
    category,
    COUNT(*) AS total_tickets,
    COUNT(resolution_hours) AS resolved_tickets,
    ROUND(AVG(resolution_hours), 2) AS avg_resolution_hours,
    ROUND(MIN(resolution_hours), 2) AS min_resolution_hours,
    ROUND(MAX(resolution_hours), 2) AS max_resolution_hours
FROM tickets
GROUP BY category
ORDER BY avg_resolution_hours DESC;