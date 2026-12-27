
USE it_helpdesk_sla;

-- 1. Ticket distribution by status
SELECT status, COUNT(*) AS total_tickets
FROM tickets
GROUP BY status
ORDER BY total_tickets DESC;

-- 2. Ticket distribution by priority
SELECT priority, COUNT(*) AS total_tickets
FROM tickets
GROUP BY priority
ORDER BY CASE priority
    WHEN 'Critical' THEN 1
    WHEN 'High' THEN 2
    WHEN 'Medium' THEN 3
    WHEN 'Low' THEN 4
END;

-- 3. Category-wise ticket analysis
SELECT category, COUNT(*) AS total_tickets
FROM tickets
GROUP BY category
ORDER BY total_tickets DESC;

-- 4. Department-wise ticket analysis
SELECT department_id, COUNT(*) AS total_tickets
FROM tickets
GROUP BY department_id
ORDER BY total_tickets DESC;
