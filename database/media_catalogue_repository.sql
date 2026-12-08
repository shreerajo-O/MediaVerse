-- ==========================================
-- 1. CREATE DATABASE
-- ==========================================

CREATE DATABASE IF NOT EXISTS MEDIA_CATALOGUE;

USE MEDIA_CATALOGUE;


-- ==========================================
-- 2. CREATE LANGUAGES TABLE
-- ==========================================

CREATE TABLE LANGUAGES (
    language_code VARCHAR(10) PRIMARY KEY,
    name VARCHAR(100) NOT NULL
);


-- ==========================================
-- 3. CREATE GENRES TABLE
-- ==========================================

CREATE TABLE GENRES (
    genre_ID INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(100) NOT NULL UNIQUE
);


-- ==========================================
-- 4. CREATE CREATOR TABLE
-- ==========================================

CREATE TABLE CREATOR (
    creator_ID INT AUTO_INCREMENT PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    gender VARCHAR(20),
    birth_date DATE
);


-- ==========================================
-- 5. CREATE CREATOR_ROLES TABLE
-- ==========================================

CREATE TABLE CREATOR_ROLES (
    role_ID INT AUTO_INCREMENT PRIMARY KEY,
    role_name VARCHAR(100) NOT NULL UNIQUE
);


-- ==========================================
-- 6. CREATE CLASSIFICATIONS TABLE
-- ==========================================

CREATE TABLE CLASSIFICATIONS (
    classification_ID INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(50) NOT NULL,
    country VARCHAR(100) NOT NULL
);


-- ==========================================
-- 7. CREATE MEDIA TABLE
-- ==========================================

CREATE TABLE MEDIA (
    media_ID INT AUTO_INCREMENT PRIMARY KEY,
    original_title VARCHAR(255) NOT NULL,
    release_date DATE,
    popularity DECIMAL(10,2),
    synopsis TEXT,
    language_code VARCHAR(10),

    FOREIGN KEY (language_code)
        REFERENCES LANGUAGES(language_code)
        ON DELETE SET NULL
);


-- ==========================================
-- 8. CREATE SUBTYPE TABLES (ANIME, MOVIES, SHOWS, BOOKS)
-- ==========================================

CREATE TABLE ANIME (
    media_ID INT PRIMARY KEY,
    runtime INT,
    box_office BIGINT,

    FOREIGN KEY (media_ID)
        REFERENCES MEDIA(media_ID)
        ON DELETE CASCADE
);

CREATE TABLE MOVIES (
    media_ID INT PRIMARY KEY,
    runtime INT,
    budget BIGINT,
    box_office BIGINT,

    FOREIGN KEY (media_ID)
        REFERENCES MEDIA(media_ID)
        ON DELETE CASCADE
);

CREATE TABLE SHOWS (
    media_ID INT PRIMARY KEY,
    status VARCHAR(50),
    start_date DATE,
    end_date DATE,

    FOREIGN KEY (media_ID)
        REFERENCES MEDIA(media_ID)
        ON DELETE CASCADE
);

CREATE TABLE BOOKS (
    media_ID INT PRIMARY KEY,
    ISBN VARCHAR(20) UNIQUE,
    author_name VARCHAR(255),
    publication_date DATE,
    pages INT,

    FOREIGN KEY (media_ID)
        REFERENCES MEDIA(media_ID)
        ON DELETE CASCADE
);


-- ==========================================
-- 9. CREATE EXTERNAL_LINKS TABLE
-- ==========================================

CREATE TABLE EXTERNAL_LINKS (
    link_ID INT AUTO_INCREMENT PRIMARY KEY,
    media_ID INT NOT NULL,
    type VARCHAR(50),
    url VARCHAR(500) NOT NULL,
    description TEXT,

    FOREIGN KEY (media_ID)
        REFERENCES MEDIA(media_ID)
        ON DELETE CASCADE
);


-- ==========================================
-- 10. CREATE EXTERNAL_RATINGS TABLE
-- ==========================================

CREATE TABLE EXTERNAL_RATINGS (
    rating_ID INT AUTO_INCREMENT PRIMARY KEY,
    media_ID INT NOT NULL,
    score DECIMAL(4,2),
    votes INT,
    source_platform VARCHAR(100),

    FOREIGN KEY (media_ID)
        REFERENCES MEDIA(media_ID)
        ON DELETE CASCADE
);


-- ==========================================
-- 11. CREATE CREDITS TABLE
-- ==========================================

CREATE TABLE CREDITS (
    credit_ID INT AUTO_INCREMENT PRIMARY KEY,
    media_ID INT NOT NULL,
    job_title VARCHAR(100),
    billing_order INT,

    FOREIGN KEY (media_ID)
        REFERENCES MEDIA(media_ID)
        ON DELETE CASCADE
);


-- ==========================================
-- 12. CREATE MEDIA_CREATORS TABLE
-- ==========================================

CREATE TABLE MEDIA_CREATORS (
    credit_ID INT,
    creator_ID INT,
    role_ID INT,

    PRIMARY KEY (credit_ID, creator_ID, role_ID),

    FOREIGN KEY (credit_ID)
        REFERENCES CREDITS(credit_ID)
        ON DELETE CASCADE,

    FOREIGN KEY (creator_ID)
        REFERENCES CREATOR(creator_ID)
        ON DELETE CASCADE,

    FOREIGN KEY (role_ID)
        REFERENCES CREATOR_ROLES(role_ID)
        ON DELETE RESTRICT
);


-- ==========================================
-- 13. CREATE MEDIA_GENRES TABLE
-- ==========================================

CREATE TABLE MEDIA_GENRES (
    media_ID INT,
    genre_ID INT,

    PRIMARY KEY (media_ID, genre_ID),

    FOREIGN KEY (media_ID)
        REFERENCES MEDIA(media_ID)
        ON DELETE CASCADE,

    FOREIGN KEY (genre_ID)
        REFERENCES GENRES(genre_ID)
        ON DELETE CASCADE
);


-- ==========================================
-- 14. CREATE MEDIA_CLASSIFICATION TABLE
-- ==========================================

CREATE TABLE MEDIA_CLASSIFICATION (
    media_ID INT,
    classification_ID INT,

    PRIMARY KEY (media_ID, classification_ID),

    FOREIGN KEY (media_ID)
        REFERENCES MEDIA(media_ID)
        ON DELETE CASCADE,

    FOREIGN KEY (classification_ID)
        REFERENCES CLASSIFICATIONS(classification_ID)
        ON DELETE CASCADE
);


-- ==========================================
-- 15. VERIFY CREATED TABLES
-- ==========================================

SHOW TABLES;

USE MEDIA_CATALOGUE;

-- ==========================================
-- 1. LANGUAGES
-- ==========================================
INSERT INTO LANGUAGES (language_code, name) VALUES
('en', 'English'),
('ja', 'Japanese'),
('hi', 'Hindi'),
('ko', 'Korean');

-- ==========================================
-- 2. GENRES
-- ==========================================
INSERT INTO GENRES (name) VALUES
('Action'),
('Fantasy'),
('Drama'),
('Sci-Fi'),
('Romance');

-- ==========================================
-- 3. CREATOR
-- ==========================================
INSERT INTO CREATOR (first_name, last_name, gender, birth_date) VALUES
('Christopher', 'Nolan', 'Male', '1970-07-30'),
('Hayao', 'Miyazaki', 'Male', '1941-01-05'),
('Rebecca', 'Yarros', 'Female', '1981-04-14'),
('Rajamouli', 'SS', 'Male', '1973-10-10'),
('Bong', 'Joon-ho', 'Male', '1969-09-14');

-- ==========================================
-- 4. CREATOR_ROLES
-- ==========================================
INSERT INTO CREATOR_ROLES (role_name) VALUES
('Director'),
('Writer'),
('Author'),
('Lead Actor'),
('Producer');

-- ==========================================
-- 5. CLASSIFICATIONS
-- ==========================================
INSERT INTO CLASSIFICATIONS (name, country) VALUES
('U/A 16+', 'India'),
('UA', 'India'),
('PG-13', 'United States'),
('R', 'United States'),
('PG-12', 'Japan');

-- ==========================================
-- 6. MEDIA
-- ==========================================
INSERT INTO MEDIA (original_title, release_date, popularity, synopsis, language_code) VALUES
('Inception', '2010-07-16', 92.50, 'A thief who steals corporate secrets through dream-sharing technology is given the inverse task of planting an idea.', 'en'),
('Spirited Away', '2001-07-20', 95.80, 'During her family''s move to the suburbs, a sullen ten-year-old girl wanders into a world ruled by gods and spirits.', 'ja'),
('Stranger Things', '2016-07-15', 91.20, 'When a young boy disappears, a small town uncovers a mystery involving secret experiments and supernatural forces.', 'en'),
('Fourth Wing', '2023-05-02', 94.10, 'Twenty-year-old Violet Sorrengail enters the brutal and competitive Basgiath War College to become a dragon rider.', 'en'),
('RRR', '2022-03-25', 89.75, 'A fictional story about two legendary revolutionaries and their journey away from home before they started fighting for their country.', 'hi');

-- ==========================================
-- 7. SUBTYPE TABLES (ANIME, MOVIES, SHOWS, BOOKS)
-- ==========================================
INSERT INTO MOVIES (media_ID, runtime, budget, box_office) VALUES
(1, 148, 160000000, 836800000),
(5, 187, 5500000000, 13870000000);

INSERT INTO ANIME (media_ID, runtime, box_office) VALUES
(2, 125, 395800000);

INSERT INTO SHOWS (media_ID, status, start_date, end_date) VALUES
(3, 'Ongoing', '2016-07-15', NULL);

INSERT INTO BOOKS (media_ID, ISBN, author_name, publication_date, pages) VALUES
(4, '9781649374042', 'Rebecca Yarros', '2023-05-02', 528);

-- ==========================================
-- 8. EXTERNAL_LINKS
-- ==========================================
INSERT INTO EXTERNAL_LINKS (media_ID, type, url, description) VALUES
(1, 'Trailer', 'https://example.com/inception-trailer', 'Official theatrical trailer'),
(2, 'Official Site', 'https://example.com/spirited-away', 'Studio Ghibli film overview'),
(3, 'Streaming', 'https://example.com/stranger-things', 'Series page and episode guide'),
(4, 'Publisher', 'https://example.com/fourth-wing', 'Hardcover and special edition details');

-- ==========================================
-- 9. EXTERNAL_RATINGS
-- ==========================================
INSERT INTO EXTERNAL_RATINGS (media_ID, score, votes, source_platform) VALUES
(1, 8.80, 2400000, 'IMDb'),
(1, 8.70, 450000, 'Letterboxd'),
(2, 8.60, 820000, 'IMDb'),
(3, 8.70, 1300000, 'IMDb'),
(4, 9.40, 650000, 'Goodreads'),
(5, 8.50, 310000, 'Letterboxd');

-- ==========================================
-- 10. CREDITS
-- ==========================================
INSERT INTO CREDITS (media_ID, job_title, billing_order) VALUES
(1, 'Director & Writer', 1),
(2, 'Director', 1),
(4, 'Author', 1),
(5, 'Director', 1);

-- ==========================================
-- 11. MEDIA_CREATORS
-- ==========================================
INSERT INTO MEDIA_CREATORS (credit_ID, creator_ID, role_ID) VALUES
(1, 1, 1),
(1, 1, 2),
(2, 2, 1),
(3, 3, 3),
(4, 4, 1);

-- ==========================================
-- 12. MEDIA_GENRES
-- ==========================================
INSERT INTO MEDIA_GENRES (media_ID, genre_ID) VALUES
(1, 1),
(1, 4),
(2, 2),
(2, 5),
(3, 4),
(3, 3),
(4, 2),
(4, 5),
(5, 1),
(5, 3);

-- ==========================================
-- 13. MEDIA_CLASSIFICATION
-- ==========================================
INSERT INTO MEDIA_CLASSIFICATION (media_ID, classification_ID) VALUES
(1, 3),
(1, 2),
(2, 5),
(3, 3),
(4, 3),
(5, 1);

-- Display all media with their release details
SELECT
    media_ID,
    original_title,
    release_date,
    popularity,
    synopsis
FROM MEDIA
ORDER BY release_date DESC;

-- Find all currently ongoing shows
SELECT M.original_title, S.status, S.start_date, S.end_date 
FROM MEDIA M JOIN SHOWS S 
ON M.media_ID = S.media_ID 
WHERE S.status = 'Ongoing';

-- All movies with a box office collection greater than ₹100 crore
SELECT M.media_ID, M.original_title, MV.runtime, MV.budget, MV.box_office 
FROM MEDIA M JOIN MOVIES MV 
ON M.media_ID = MV.media_ID 
WHERE MV.box_office > 1000000000;

-- All media belonging to a particular genre
SELECT M.media_ID, M.original_title, G.name AS genre 
FROM MEDIA M JOIN MEDIA_GENRES MG ON M.media_ID = MG.media_ID 
JOIN GENRES G ON MG.genre_ID = G.genre_ID 
WHERE G.name = 'Action';

-- Calculate the average external rating of every media entry
SELECT M.media_ID, M.original_title, ROUND(AVG(ER.score), 2) AS average_rating, COUNT(ER.rating_ID) AS total_ratings 
FROM MEDIA M LEFT JOIN EXTERNAL_RATINGS ER 
ON M.media_ID = ER.media_ID 
GROUP BY M.media_ID, M.original_title;

-- Find the top 5 most popular media entries
SELECT media_ID, original_title, popularity, release_date 
FROM MEDIA 
ORDER BY popularity DESC LIMIT 5;

-- Retrieve all media available in a particular language
SELECT M.media_ID, M.original_title, L.name AS language 
FROM MEDIA M JOIN LANGUAGES L 
ON M.language_code = L.language_code 
WHERE L.name = 'English';

-- Media entries classified under a particular country's classification system
SELECT M.media_ID, M.original_title, CL.name AS classification, CL.country 
FROM MEDIA M JOIN MEDIA_CLASSIFICATION MC ON M.media_ID = MC.media_ID 
JOIN CLASSIFICATIONS CL ON MC.classification_ID = CL.classification_ID 
WHERE CL.country = 'India';

-- Display the creators and their roles for a particular media entry
SELECT  M.original_title, CONCAT(C.first_name, ' ', C.last_name) AS creator_name, CR.role_name, CD.job_title, CD.billing_order 
FROM MEDIA M JOIN CREDITS CD ON M.media_ID = CD.media_ID 
JOIN MEDIA_CREATORS MC ON CD.credit_ID = MC.credit_ID 
JOIN CREATOR C ON MC.creator_ID = C.creator_ID 
JOIN CREATOR_ROLES CR ON MC.role_ID = CR.role_ID 
WHERE M.media_ID = 101 
ORDER BY CD.billing_order;