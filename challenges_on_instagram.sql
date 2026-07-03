-- 1. Find the 5 oldest users of instagram

SELECT *FROM users
ORDER BY created_at
LIMIT 5;

-- 2. What day of the week do most user register on

SELECT username,  YEAR(created_at) FROM users;

SELECT username,  MONTH(created_at) FROM users;

SELECT username,  MONTHNAME(created_at) FROM users;

SELECT username,DAYNAME(created_at) AS day FROM users;


SELECT 
    DAYNAME(created_at) AS day,
    COUNT(*) AS total
FROM users
GROUP BY day
ORDER BY total DESC
LIMIT 2;

-- 3. Inactive users(users with no photos)
SELECT *
FROM users t1
LEFT JOIN photos t2
    ON t1.id = t2.user_id
WHERE t2.id IS NULL;

 -- 4 Identify most popular photo(and user who created it)

SELECT *
FROM photos t1
INNER JOIN likes t2
    ON t2.photo_id = t1.id
INNER JOIN users
    ON t1.user_id = users.id;


SELECT 
    username,
    t1.id,
    t1.image_url,
    COUNT(*) AS 'total'
FROM photos t1
INNER JOIN likes t2
    ON t2.photo_id = t1.id
INNER JOIN users
    ON t1.user_id = users.id
GROUP BY t1.id
ORDER BY total DESC
LIMIT 1;

-- 5. Average 
-- Total no.of photos /total no. of users
USE ig_clone;
SELECT count(*) FROM PHOTOS;
SELECT count(*) FROM users AS avg;

SELECT (SELECT count(*) FROM PHOTOS)/(SELECT count(*) FROM users ) AS avg;

-- 6 A brand want to know which hastag should be used in a post
-- what are the top 5 most commonly used hashtags?

SELECT *FROM photo_tags;
SELECT *FROM tags;

-- Will join the 2 tables on tags_id
SELECT *
FROM photo_tags
JOIN tags
		ON photo_tags.tag_id = tags.id;

-- Fetch the 2 columns 
SELECT tags.tag_name,
		count(*) AS total
FROM photo_tags
JOIN tags
		ON photo_tags.tag_id = tags.id
GROUP BY tags.tag_name
ORDER BY total DESC
LIMIT 5;

-- 7 . Instagram --> BOTS
-- WE want to find out all the users who we think could be bots
-- users who have liked every single photo
-- 800 photos --> liked all of them 
-- Find users who have liked every single photo on the site

SELECT username,
		count(*) AS num_likes
FROM users
INNER JOIN likes
			ON users.id =likes.user_id
GROUP BY 	likes.user_id;

SELECT count(*) FROM photos;

SELECT username,
		count(*) AS num_likes
FROM users
INNER JOIN likes
			ON users.id =likes.user_id
GROUP BY 	likes.user_id
HAVING num_likes =(SELECT count(*) FROM photos);

-- CLASSWORK
 -- Top Engaged Users
--  Top users by received likes on their photos
-- Popular Photos & Tags
-- -- Top 5 most liked photos
-- Most followed users
-- Time-Based Analysis
-- -- Daily new users
-- Daily photo uploads
-- -- Likes per day
-- Engagement Rate
-- -- Let’s say engagement is defined as:
-- -- Engagement = (Likes + Comments) / Number of Photos



