USE it_helpdesk_sla;

-- 15. Subquery Analysis: Agents Above Average Resolution Time

SELECT
    agent_id,
    COUNT(resolution_hours) AS resolved_tickets,
    ROUND(AVG(resolution_hours), 2) AS avg_resolution_hours
FROM tickets
GROUP BY agent_id
HAVING AVG(resolution_hours) > (
    SELECT AVG(resolution_hours)
    FROM tickets
)
ORDER BY avg_resolution_hours DESC;