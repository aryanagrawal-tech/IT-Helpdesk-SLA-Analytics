USE it_helpdesk_sla;

-- 8. Department-wise SLA Performance
SELECT
    department_id,
    COUNT(*) AS total_tickets,
    SUM(CASE WHEN overall_sla = 'Met' THEN 1 ELSE 0 END) AS sla_met,
    SUM(CASE WHEN overall_sla = 'Breached' THEN 1 ELSE 0 END) AS sla_breached,
    SUM(CASE WHEN overall_sla = 'Pending' THEN 1 ELSE 0 END) AS sla_pending,
    ROUND(
        SUM(CASE WHEN overall_sla = 'Met' THEN 1 ELSE 0 END) * 100.0 /
        NULLIF(SUM(CASE WHEN overall_sla IN ('Met', 'Breached') THEN 1 ELSE 0 END), 0),
        2
    ) AS sla_compliance_pct
FROM tickets
GROUP BY department_id
ORDER BY sla_compliance_pct ASC;