
-- ============================================
-- 6. SLA COMPLIANCE BY PRIORITY
-- ============================================

SELECT
    priority,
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
GROUP BY priority
ORDER BY CASE priority
    WHEN 'Critical' THEN 1
    WHEN 'High' THEN 2
    WHEN 'Medium' THEN 3
    WHEN 'Low' THEN 4
END;


-- ============================================
-- 7. AGENT PERFORMANCE ANALYSIS
-- ============================================

SELECT
    agent_id,
    COUNT(*) AS total_tickets,
    SUM(CASE WHEN status IN ('Resolved', 'Closed') THEN 1 ELSE 0 END)
        AS completed_tickets,
    SUM(CASE WHEN status IN ('Open', 'In Progress') THEN 1 ELSE 0 END)
        AS pending_tickets,
    ROUND(AVG(resolution_hours), 2) AS avg_resolution_hours
FROM tickets
GROUP BY agent_id
ORDER BY total_tickets DESC;


-- ============================================
-- 8. DEPARTMENT-WISE SLA PERFORMANCE
-- ============================================

SELECT
    department_id,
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
GROUP BY department_id
ORDER BY sla_compliance_pct ASC;


-- ============================================
-- 9. RESOLUTION TIME BY CATEGORY
-- ============================================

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


-- ============================================
-- 10. CUSTOMER SATISFACTION ANALYSIS
-- ============================================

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


-- ============================================
-- 11. FIRST RESPONSE TIME BY PRIORITY
-- ============================================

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


-- ============================================
-- 12. MONTHLY SLA COMPLIANCE TREND
-- ============================================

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
