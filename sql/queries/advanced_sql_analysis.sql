
-- ============================================
-- 13. CTE: DEPARTMENTS BELOW COMPANY SLA AVERAGE
-- ============================================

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


-- ============================================
-- 14. SUBQUERY: AGENTS ABOVE AVERAGE RESOLUTION TIME
-- ============================================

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


-- ============================================
-- 15. WINDOW FUNCTION: AGENT RANKING
-- ============================================

WITH agent_performance AS (
    SELECT
        agent_id,
        COUNT(*) AS total_tickets,
        SUM(
            CASE
                WHEN status IN ('Resolved', 'Closed') THEN 1
                ELSE 0
            END
        ) AS completed_tickets
    FROM tickets
    GROUP BY agent_id
)
SELECT
    agent_id,
    total_tickets,
    completed_tickets,
    RANK() OVER (
        ORDER BY completed_tickets DESC
    ) AS agent_rank
FROM agent_performance
ORDER BY agent_rank;


-- ============================================
-- 16. JOIN: TICKET DETAILS WITH AGENT DETAILS
-- Requires the correctly imported agents table.
-- ============================================

SELECT
    t.ticket_id,
    t.agent_id,
    a.agent_name,
    a.support_team,
    a.region,
    t.category,
    t.priority,
    t.status,
    t.resolution_hours,
    t.overall_sla
FROM tickets t
INNER JOIN agents a
    ON t.agent_id = a.agent_id
ORDER BY t.created_at DESC;


-- ============================================
-- 17. JOIN: AGENT PERFORMANCE BY REGION
-- ============================================

SELECT
    a.region,
    a.support_team,
    COUNT(t.ticket_id) AS total_tickets,
    SUM(
        CASE
            WHEN t.status IN ('Resolved', 'Closed') THEN 1
            ELSE 0
        END
    ) AS completed_tickets,
    ROUND(AVG(t.resolution_hours), 2) AS avg_resolution_hours,
    ROUND(
        SUM(CASE WHEN t.overall_sla = 'Met' THEN 1 ELSE 0 END) * 100.0 /
        NULLIF(
            SUM(CASE WHEN t.overall_sla IN ('Met', 'Breached') THEN 1 ELSE 0 END),
            0
        ),
        2
    ) AS sla_compliance_pct
FROM tickets t
INNER JOIN agents a
    ON t.agent_id = a.agent_id
GROUP BY a.region, a.support_team
ORDER BY sla_compliance_pct DESC;
