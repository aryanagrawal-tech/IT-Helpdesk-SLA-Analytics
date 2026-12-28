USE it_helpdesk_sla;

-- 10. Customer Satisfaction Analysis
SELECT
    category,
    priority,
    COUNT(satisfaction_rating) AS rated_tickets,
    ROUND(AVG(satisfaction_rating), 2) AS avg_satisfaction,
    MIN(satisfaction_rating) AS min_rating,
    MAX(satisfaction_rating) AS max_rating
FROM tickets
GROUP BY category, priority
ORDER BY avg_satisfaction ASC;