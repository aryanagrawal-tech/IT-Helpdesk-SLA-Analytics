USE it_helpdesk_sla;

-- 5. Monthly Ticket Trends
SELECT
    MONTH(created_at) AS month_number,
    MONTHNAME(created_at) AS month_name,
    COUNT(*) AS total_tickets
FROM tickets
GROUP BY
    MONTH(created_at),
    MONTHNAME(created_at)
ORDER BY month_number;