# Write your MySQL query statement below
SELECT stu.student_id, stu.student_name,sub.subject_name,count(exe.student_id) as attended_exams
FROM Students stu
CROSS JOIN Subjects sub
LEFT JOIN Examinations exe 
ON(stu.student_id=exe.student_id AND sub.subject_name=exe.subject_name)
GROUP BY
    stu.student_id,
    stu.student_name,
    sub.subject_name 
    ORDER BY student_id ASC;

