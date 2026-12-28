USE it_helpdesk_sla;

-- 12. First Response Time Analysis by Priority
SELECT
    priority,
    COUNT(*) AS total_tickets,
    COUNT(first_response_hours) AS responded_tickets,
    ROUND(AVG(first_response_hours), 2) AS avg_response_hours,
    ROUND(MIN(first_response_hours), 2) AS min_response_hours,
    ROUND(MAX(first_response_hours), 2) AS max_response_hours
FROM tickets
GROUP BY priority
ORDER BY avg_response_hours DESC;