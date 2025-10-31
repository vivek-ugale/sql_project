SELECT * FROM users LIMIT 20;
SELECT * FROM courses LIMIT 20;
-- View all data (for exploration)
SELECT * FROM users LIMIT 20;
SELECT * FROM courses LIMIT 20;
SELECT school, COUNT(*) AS num_learners
FROM users
WHERE school LIKE '%.edu'
GROUP BY school
ORDER BY num_learners DESC
LIMIT 25;
SELECT COUNT(*) AS ny_edu_learners
FROM users
WHERE school LIKE '%.edu' AND location = 'New York';
SELECT COUNT(*) AS mobile_users
FROM users
WHERE mobile_app = 'mobile-user';
SELECT strftime('%H', sign_up_at) AS hour, COUNT(*) AS num_signups
FROM users
GROUP BY hour
ORDER BY hour
-- Join users and courses
SELECT u.school, c.course_name, COUNT(*) AS learners
FROM users u
JOIN courses c
ON u.user_id = c.user_id
WHERE u.school LIKE '%.edu'
GROUP BY u.school, c.course_name
ORDER BY learners DESC;
SELECT c.course_name, COUNT(*) AS learners
FROM users u
JOIN courses c
ON u.user_id = c.user_id
WHERE u.location = 'New York'
GROUP BY c.course_name
ORDER BY learners DESC;
SELECT c.course_name, COUNT(*) AS learners
FROM users u
JOIN courses c
ON u.user_id = c.user_id
WHERE u.location = 'Chicago'
GROUP BY c.course_name
ORDER BY learners DESC;


