USE it_helpdesk_sla;

-- 16. Window Function: Agent Ranking by Completed Tickets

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