USE it_helpdesk_sla;

-- 13. Monthly SLA Compliance Trend
SELECT
    MONTH(created_at) AS month_number,
    MONTHNAME(created_at) AS month_name,
    COUNT(*) AS total_tickets,
    SUM(CASE WHEN overall_sla = 'Met' THEN 1 ELSE 0 END) AS sla_met,
    SUM(CASE WHEN overall_sla = 'Breached' THEN 1 ELSE 0 END) AS sla_breached,
    SUM(CASE WHEN overall_sla = 'Pending' THEN 1 ELSE 0 END) AS sla_pending,
    ROUND(
        SUM(CASE WHEN overall_sla = 'Met' THEN 1 ELSE 0 END) * 100.0 /
        NULLIF(
            SUM(CASE WHEN overall_sla IN ('Met', 'Breached') THEN 1 ELSE 0 END),
            0
        ),
        2
    ) AS sla_compliance_pct
FROM tickets
GROUP BY MONTH(created_at), MONTHNAME(created_at)
ORDER BY month_number;