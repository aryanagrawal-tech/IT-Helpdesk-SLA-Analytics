USE it_helpdesk_sla;

-- 14. CTE Analysis: Departments Below Company SLA Compliance

WITH department_sla AS (
    SELECT
        department_id,
        COUNT(*) AS total_tickets,
        SUM(CASE WHEN overall_sla = 'Met' THEN 1 ELSE 0 END) AS sla_met,
        SUM(CASE WHEN overall_sla = 'Breached' THEN 1 ELSE 0 END) AS sla_breached,
        ROUND(
            SUM(CASE WHEN overall_sla = 'Met' THEN 1 ELSE 0 END) * 100.0 /
            NULLIF(
                SUM(CASE WHEN overall_sla IN ('Met', 'Breached') THEN 1 ELSE 0 END),
                0
            ),
            2
        ) AS department_compliance
    FROM tickets
    GROUP BY department_id
),
company_sla AS (
    SELECT
        ROUND(
            SUM(CASE WHEN overall_sla = 'Met' THEN 1 ELSE 0 END) * 100.0 /
            NULLIF(
                SUM(CASE WHEN overall_sla IN ('Met', 'Breached') THEN 1 ELSE 0 END),
                0
            ),
            2
        ) AS company_compliance
    FROM tickets
)
SELECT
    d.department_id,
    d.total_tickets,
    d.sla_met,
    d.sla_breached,
    d.department_compliance,
    c.company_compliance
FROM department_sla d
CROSS JOIN company_sla c
WHERE d.department_compliance < c.company_compliance
ORDER BY d.department_compliance ASC;