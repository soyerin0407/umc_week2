use umc_week2;
CREATE TABLE Region (
    region_id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(50) NOT NULL,
    description VARCHAR(255)
);

CREATE TABLE `User` (
    user_id INT AUTO_INCREMENT PRIMARY KEY,
    email VARCHAR(100) NOT NULL UNIQUE,
    password VARCHAR(100) NOT NULL,
    nickname VARCHAR(50) NOT NULL,
    created_at DATETIME DEFAULT CURRENT_TIMESTAMP,
    status VARCHAR(20) DEFAULT 'ACTIVE'
);

CREATE TABLE Store (
    store_id INT AUTO_INCREMENT PRIMARY KEY,
    user_id INT NOT NULL,
    region_id INT NOT NULL,
    name VARCHAR(100) NOT NULL,
    address VARCHAR(255),
    description VARCHAR(255),
    FOREIGN KEY (user_id) REFERENCES `User`(user_id),
    FOREIGN KEY (region_id) REFERENCES Region(region_id)
);

CREATE TABLE Mission (
    mission_id INT AUTO_INCREMENT PRIMARY KEY,
    store_id INT NOT NULL,
    title VARCHAR(100) NOT NULL,
    content VARCHAR(255),
    point INT NOT NULL,
    mission_type VARCHAR(30),
    is_active BOOLEAN DEFAULT TRUE,
    created_at DATETIME DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (store_id) REFERENCES Store(store_id)
);

CREATE TABLE UserMission (
    user_mission_id INT AUTO_INCREMENT PRIMARY KEY,
    user_id INT NOT NULL,
    mission_id INT NOT NULL,
    status VARCHAR(20) DEFAULT 'in_progress',
    completed_at DATETIME NULL,
    FOREIGN KEY (user_id) REFERENCES `User`(user_id),
    FOREIGN KEY (mission_id) REFERENCES Mission(mission_id)
);
show tables;
select*from mission;
SELECT COUNT(*) AS completed_count
FROM UserMission
WHERE mission_id = 1
  AND status = 'completed';
SELECT m.mission_id, m.title, COUNT(um.user_mission_id) AS completed_count
FROM Mission m
LEFT JOIN UserMission um
  ON m.mission_id = um.mission_id
 AND um.status = 'completed'
GROUP BY m.mission_id, m.title
ORDER BY completed_count DESC;
SELECT 
    m.title,
    s.name AS store_name,
    r.name AS region_name,
    m.point
FROM Mission m
JOIN Store s
  ON m.store_id = s.store_id
JOIN Region r
  ON s.region_id = r.region_id;
SELECT title, point
FROM Mission
WHERE point > (
    SELECT AVG(point)
    FROM Mission
);
USE umc_week2;

INSERT INTO Region (name, description) VALUES
('강남', '서울 강남 지역'),
('홍대', '서울 홍대 지역');

INSERT INTO `User` (email, password, nickname, status) VALUES
('a@test.com', '1234', '유저A', 'ACTIVE'),
('b@test.com', '1234', '유저B', 'ACTIVE'),
('c@test.com', '1234', '유저C', 'ACTIVE');

INSERT INTO Store (user_id, region_id, name, address, description) VALUES
(1, 1, '강남분식', '강남역 1번 출구', '분식 맛집'),
(2, 2, '홍대카페', '홍대입구역 2번 출구', '감성 카페');

INSERT INTO Mission (store_id, title, content, point, mission_type, is_active) VALUES
(1, '떡볶이 먹기', '떡볶이를 주문하고 인증하기', 100, '방문', TRUE),
(1, '순대 먹기', '순대를 주문하고 인증하기', 150, '방문', TRUE),
(2, '아메리카노 마시기', '음료 주문 후 인증하기', 200, '방문', TRUE);

INSERT INTO UserMission (user_id, mission_id, status, completed_at) VALUES
(1, 1, 'completed', NOW()),
(2, 1, 'completed', NOW()),
(3, 1, 'in_progress', NULL),
(1, 2, 'completed', NOW()),
(2, 3, 'completed', NOW());

SELECT *
FROM Mission
ORDER BY created_at DESC
LIMIT 2 OFFSET 2;

SELECT m.mission_id, m.title, COUNT(um.user_mission_id) AS completed_count
FROM Mission m
LEFT JOIN UserMission um
  ON m.mission_id = um.mission_id
 AND um.status = 'completed'
GROUP BY m.mission_id, m.title
ORDER BY completed_count DESC
LIMIT 2 OFFSET 0;

SELECT *
FROM Mission
WHERE created_at < (
    SELECT created_at
    FROM Mission
    WHERE mission_id = 2
)
ORDER BY created_at DESC
LIMIT 2;