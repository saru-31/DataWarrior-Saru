-- Write your query below
WITH high_score as 
    (SELECT student_id , exam_id , score, 
    ROW_NUMBER() OVER (PARTITION BY student_id 
                        ORDER BY score DESC , exam_id ASC) as max_score
        FROM exam_results)
SELECT student_id, exam_id, score
FROM high_score
WHERE max_score = 1

 