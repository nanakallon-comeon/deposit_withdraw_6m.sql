SELECT 
    p.franchise_id AS site_id,
    SUM(CASE WHEN h.acc_action_id = 22 THEN ABS(h.changev) ELSE 0 END) AS total_deposit,
    SUM(CASE WHEN h.acc_action_id = 23 THEN ABS(h.changev) ELSE 0 END) AS total_withdraw
FROM kjbase.acc_hist h
JOIN kjbase.player p ON h.player_id = p.id
WHERE h.time >= NOW() - INTERVAL 6 MONTH
  AND h.acc_action_id IN (22, 23)
  AND h.acc_status_id IN (10, 11)
GROUP BY p.franchise_id
ORDER BY p.franchise_id;
