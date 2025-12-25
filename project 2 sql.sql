select course_name, category_name from categories join courses on categories.category_id = courses.category_id;
select cat.category_name, count(c.course_id) as total_courses from courses c join categories cat on c.category_id = cat.category_id group by cat.category_name;
select concat(first_name, ' ' ,last_name), email from user;
SELECT * FROM modules WHERE course_id = 1 ORDER BY module_order;
select * from content where module_id = 2;
select avg(score) as average_score from assessment_submission where assessment_id = 1;
select enrolled_at, concat(u.first_name, ' ',u.last_name), course_name from enrollments e join user u on e.user_id = u.user_id join courses c on e.course_id = c.course_id;
select concat(u.first_name, ' ',u.last_name) as instructor_names, email from user u where u.role = 'instructor';
select count(*) as total_submission, assessment_id from assessment_submission group by assessment_id;
select max(score) as top_score, assessment_id from assessment_submission group by assessment_id;
 SELECT * FROM courses WHERE created_at > '2023-04-01';
 SELECT u.user_id, CONCAT(u.first_name, ' ', u.last_name) AS student_name, u.email FROM user u LEFT JOIN assessment_submission a ON u.user_id = a.user_id WHERE a.submission_id IS NULL AND u.role = 'student';
SELECT ct.content_id, ct.title, ct.content_type FROM categories cat JOIN courses c ON cat.category_id = c.category_id JOIN modules m ON c.course_id = m.course_id JOIN content ct ON m.module_id = ct.module_id WHERE cat.category_name = 'Programming';
select module_name, content_id from modules left join content on content.module_id = modules.module_id where content_id is null;
select course_name, count(enrollment_id) from courses left join enrollments on courses.course_id = enrollments.course_id group by course_name;
SELECT c.course_name, AVG(s.score) AS avg_score FROM courses c JOIN modules m ON c.course_id = m.course_id JOIN assessments a ON m.module_id = a.module_id JOIN assessment_submission s ON a.assessment_id = s.assessment_id GROUP BY c.course_name;
SELECT u.user_id, CONCAT(u.first_name, ' ', u.last_name) AS user_name, COUNT(e.course_id) AS total_enrollments FROM user u LEFT JOIN enrollments e ON u.user_id = e.user_id GROUP BY u.user_id, u.first_name, u.last_name;
select avg(score), assessment_id from assessment_submission group by assessment_id order by avg(score) desc limit 1;
SELECT c.course_name, m.module_name, ct.content_title FROM courses c JOIN modules m ON c.course_id = m.course_id JOIN content ct ON m.module_id = ct.module_id ORDER BY c.course_name, m.module_order;
SELECT c.course_name, COUNT(a.assessment_id) AS total_assessments FROM courses c JOIN modules m ON c.course_id = m.course_id JOIN assessments a ON m.module_id = a.module_id GROUP BY c.course_name;
SELECT * FROM enrollments WHERE enrolled_at BETWEEN '2023-05-01' AND '2023-05-31';
SELECT s.submission_id, s.score, s.submitted_at, CONCAT(u.first_name, ' ', u.last_name) AS student_name, a.assessment_name, c.course_name FROM assessment_submission s JOIN user u ON s.user_id = u.user_id JOIN assessments a ON s.assessment_id = a.assessment_id JOIN modules m ON a.module_id = m.module_id JOIN courses c ON m.course_id = c.course_id;
select concat(u.first_name, ' ',u.last_name), score from user u join assessment_submission on u.user_id = assessment_submission.user_id;
SELECT assessment_id, (COUNT(CASE WHEN score >= 60 THEN 1 END) * 100.0 / COUNT(*)) AS passing_percentage FROM assessment_submission GROUP BY assessment_id;






