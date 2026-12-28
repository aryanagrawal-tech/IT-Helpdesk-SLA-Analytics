
USE it_helpdesk_sla;

-- ============================================
-- 1. TICKET DISTRIBUTION BY STATUS
-- ============================================

SELECT
    status,
    COUNT(*) AS total_tickets
FROM tickets
GROUP BY status
ORDER BY total_tickets DESC;


-- ============================================
-- 2. TICKET DISTRIBUTION BY PRIORITY
-- ============================================

SELECT
    priority,
    COUNT(*) AS total_tickets
FROM tickets
GROUP BY priority
ORDER BY CASE priority
    WHEN 'Critical' THEN 1
    WHEN 'High' THEN 2
    WHEN 'Medium' THEN 3
    WHEN 'Low' THEN 4
END;


-- ============================================
-- 3. CATEGORY-WISE TICKET ANALYSIS
-- ============================================

SELECT
    category,
    COUNT(*) AS total_tickets
FROM tickets
GROUP BY category
ORDER BY total_tickets DESC;


-- ============================================
-- 4. DEPARTMENT-WISE TICKET ANALYSIS
-- ============================================

SELECT
    department_id,
    COUNT(*) AS total_tickets
FROM tickets
GROUP BY department_id
ORDER BY total_tickets DESC;


-- ============================================
-- 5. MONTHLY TICKET TRENDS
-- ============================================

SELECT
    MONTH(created_at) AS month_number,
    MONTHNAME(created_at) AS month_name,
    COUNT(*) AS total_tickets
FROM tickets
GROUP BY MONTH(created_at), MONTHNAME(created_at)
ORDER BY month_number;
