-- Write your query below
SELECT name, COALESCE(travelled_distance,0) as travelled_distance FROM users u LEFT JOIN 
(SELECT DISTINCT(user_id), SUM(distance) OVER (PARTITION BY user_id) travelled_distance
FROM rides) r ON u.id = r.user_id
ORDER BY travelled_distance DESC, name ASC;