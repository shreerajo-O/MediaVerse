-- ============================================================================
-- 1. DATABASE CREATION
-- ============================================================================
CREATE DATABASE IF NOT EXISTS media_catalog_db
  CHARACTER SET utf8mb4
  COLLATE utf8mb4_unicode_ci;

USE media_catalog_db;

-- ============================================================================
-- 2. CORE MEDIA TABLES (CONCRETE TABLES)
-- ============================================================================

CREATE TABLE ANIME (
    anime_ID INT AUTO_INCREMENT PRIMARY KEY,
    original_title VARCHAR(255) NOT NULL,
    release_date DATE,
    language_code VARCHAR(10),
    runtime INT COMMENT 'Runtime in minutes',
    box_office DECIMAL(15, 2),
    -- Derived attributes (populated/updated from EXTERNAL_RATINGS)
    popularity DECIMAL(10, 4) DEFAULT 0.0000,
    avg_rating DECIMAL(4, 2) DEFAULT 0.00,
    rating_count INT DEFAULT 0
);

CREATE TABLE MOVIES (
    movie_ID INT AUTO_INCREMENT PRIMARY KEY,
    original_title VARCHAR(255) NOT NULL,
    release_date DATE,
    language_code VARCHAR(10),
    runtime INT COMMENT 'Runtime in minutes',
    budget DECIMAL(15, 2),
    box_office DECIMAL(15, 2),
    -- Derived attributes
    popularity DECIMAL(10, 4) DEFAULT 0.0000,
    avg_rating DECIMAL(4, 2) DEFAULT 0.00,
    rating_count INT DEFAULT 0
);

CREATE TABLE SHOWS (
    show_ID INT AUTO_INCREMENT PRIMARY KEY,
    original_title VARCHAR(255) NOT NULL,
    release_date DATE,
    language_code VARCHAR(10),
    start_date DATE,
    end_date DATE,
    status VARCHAR(50),
    -- Derived attributes
    popularity DECIMAL(10, 4) DEFAULT 0.0000,
    avg_rating DECIMAL(4, 2) DEFAULT 0.00,
    rating_count INT DEFAULT 0
);

CREATE TABLE BOOKS (
    book_ID INT AUTO_INCREMENT PRIMARY KEY,
    original_title VARCHAR(255) NOT NULL,
    release_date DATE,
    language_code VARCHAR(10),
    publication_date DATE,
    pages INT,
    ISBN VARCHAR(20) UNIQUE,
    author_name VARCHAR(255),
    -- Derived attributes
    popularity DECIMAL(10, 4) DEFAULT 0.0000,
    avg_rating DECIMAL(4, 2) DEFAULT 0.00,
    rating_count INT DEFAULT 0
);

-- ============================================================================
-- 3. MEDIA DETAILS TABLES (1-TO-1 RELATIONSHIPS)
-- ============================================================================

CREATE TABLE ANIME_DETAILS (
    anime_ID INT PRIMARY KEY,
    synopsis TEXT,
    CONSTRAINT fk_anime_details 
        FOREIGN KEY (anime_ID) REFERENCES ANIME(anime_ID) 
        ON DELETE CASCADE
);

CREATE TABLE MOVIES_DETAILS (
    movie_ID INT PRIMARY KEY,
    synopsis TEXT,
    CONSTRAINT fk_movies_details 
        FOREIGN KEY (movie_ID) REFERENCES MOVIES(movie_ID) 
        ON DELETE CASCADE
);

CREATE TABLE SHOWS_DETAILS (
    show_ID INT PRIMARY KEY,
    synopsis TEXT,
    CONSTRAINT fk_shows_details 
        FOREIGN KEY (show_ID) REFERENCES SHOWS(show_ID) 
        ON DELETE CASCADE
);

CREATE TABLE BOOKS_DETAILS (
    book_ID INT PRIMARY KEY,
    synopsis TEXT,
    CONSTRAINT fk_books_details 
        FOREIGN KEY (book_ID) REFERENCES BOOKS(book_ID) 
        ON DELETE CASCADE
);

-- ============================================================================
-- 4. LOOKUP / ENTITY TABLES (GENRES, CLASSIFICATIONS, CREATORS)
-- ============================================================================

CREATE TABLE GENRES (
    genre_ID INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(100) NOT NULL UNIQUE
);

CREATE TABLE CLASSIFICATIONS (
    classification_ID INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(50) NOT NULL,
    country VARCHAR(100) NOT NULL,
    UNIQUE (name, country)
);

CREATE TABLE CREATOR_ROLES (
    role_ID INT AUTO_INCREMENT PRIMARY KEY,
    role_name VARCHAR(100) NOT NULL UNIQUE
);

CREATE TABLE CREATOR (
    creator_ID INT AUTO_INCREMENT PRIMARY KEY,
    gender VARCHAR(50),
    birth_date DATE
);

-- Normalized table for the multivalued 'name' attribute on CREATOR
CREATE TABLE CREATOR_NAMES (
    creator_ID INT NOT NULL,
    name VARCHAR(255) NOT NULL,
    is_primary BOOLEAN DEFAULT TRUE,
    PRIMARY KEY (creator_ID, name),
    CONSTRAINT fk_creator_names 
        FOREIGN KEY (creator_ID) REFERENCES CREATOR(creator_ID) 
        ON DELETE CASCADE
);

-- ============================================================================
-- 5. SHARED POLYMORPHIC & JUNCTION TABLES
-- ============================================================================

CREATE TABLE EXTERNAL_LINKS (
    link_ID INT AUTO_INCREMENT PRIMARY KEY,
    media_type ENUM('ANIME', 'MOVIE', 'SHOW', 'BOOK') NOT NULL,
    entity_ID INT NOT NULL,
    type VARCHAR(50) COMMENT 'e.g., Official Site, Trailer, Wiki',
    URL VARCHAR(512) NOT NULL,
    description VARCHAR(255),
    INDEX idx_ext_links_media (media_type, entity_ID)
);

CREATE TABLE EXTERNAL_RATINGS (
    rating_ID INT AUTO_INCREMENT PRIMARY KEY,
    media_type ENUM('ANIME', 'MOVIE', 'SHOW', 'BOOK') NOT NULL,
    entity_ID INT NOT NULL,
    source_platform VARCHAR(100) NOT NULL,
    score DECIMAL(5, 2) NOT NULL,
    votes INT DEFAULT 0,
    INDEX idx_ext_ratings_media (media_type, entity_ID)
);

CREATE TABLE MEDIA_GENRES (
    media_type ENUM('ANIME', 'MOVIE', 'SHOW', 'BOOK') NOT NULL,
    entity_ID INT NOT NULL,
    genre_ID INT NOT NULL,
    PRIMARY KEY (media_type, entity_ID, genre_ID),
    CONSTRAINT fk_media_genres_genre 
        FOREIGN KEY (genre_ID) REFERENCES GENRES(genre_ID) 
        ON DELETE CASCADE
);

CREATE TABLE MEDIA_CLASSIFICATION (
    media_type ENUM('ANIME', 'MOVIE', 'SHOW', 'BOOK') NOT NULL,
    entity_ID INT NOT NULL,
    classification_ID INT NOT NULL,
    PRIMARY KEY (media_type, entity_ID, classification_ID),
    CONSTRAINT fk_media_class_classification 
        FOREIGN KEY (classification_ID) REFERENCES CLASSIFICATIONS(classification_ID) 
        ON DELETE CASCADE
);

CREATE TABLE MEDIA_CREDITS (
    credit_ID INT AUTO_INCREMENT PRIMARY KEY,
    media_type ENUM('ANIME', 'MOVIE', 'SHOW', 'BOOK') NOT NULL,
    entity_ID INT NOT NULL,
    creator_ID INT NOT NULL,
    role_ID INT NOT NULL,
    job_title VARCHAR(100),
    billing_order INT,
    INDEX idx_media_credits_media (media_type, entity_ID),
    CONSTRAINT fk_media_credits_creator 
        FOREIGN KEY (creator_ID) REFERENCES CREATOR(creator_ID) 
        ON DELETE CASCADE,
    CONSTRAINT fk_media_credits_role 
        FOREIGN KEY (role_ID) REFERENCES CREATOR_ROLES(role_ID) 
        ON DELETE RESTRICT
);

-- ============================================================================
-- 6. ALL_MEDIA VIEW (UNION ALL VIEW)
-- ============================================================================

CREATE OR REPLACE VIEW ALL_MEDIA AS
SELECT 
    'ANIME' AS media_type,
    anime_ID AS entity_ID,
    original_title,
    release_date,
    language_code,
    popularity,
    avg_rating,
    rating_count
FROM ANIME

UNION ALL

SELECT 
    'MOVIE' AS media_type,
    movie_ID AS entity_ID,
    original_title,
    release_date,
    language_code,
    popularity,
    avg_rating,
    rating_count
FROM MOVIES

UNION ALL

SELECT 
    'SHOW' AS media_type,
    show_ID AS entity_ID,
    original_title,
    release_date,
    language_code,
    popularity,
    avg_rating,
    rating_count
FROM SHOWS

UNION ALL

SELECT 
    'BOOK' AS media_type,
    book_ID AS entity_ID,
    original_title,
    release_date,
    language_code,
    popularity,
    avg_rating,
    rating_count
FROM BOOKS;

USE media_catalog_db;

-- ============================================================================
-- 1. CORE MEDIA TABLES (10 TOTAL ITEMS: 3 ANIME, 3 MOVIES, 2 SHOWS, 2 BOOKS)
-- ============================================================================

INSERT INTO ANIME (anime_ID, original_title, release_date, language_code, runtime, box_office, popularity, avg_rating, rating_count) VALUES
(1, 'Spirited Away', '2001-07-20', 'ja', 125, 395580000.00, 98.5000, 8.90, 1500000),
(2, 'Attack on Titan', '2013-04-07', 'ja', 24, NULL, 99.2000, 9.10, 2100000),
(3, 'Your Name', '2016-08-26', 'ja', 106, 382238181.00, 95.8000, 8.85, 1350000);

INSERT INTO MOVIES (movie_ID, original_title, release_date, language_code, runtime, budget, box_office, popularity, avg_rating, rating_count) VALUES
(1, 'Inception', '2010-07-16', 'en', 148, 160000000.00, 836848102.00, 97.4000, 8.80, 2400000),
(2, 'Parasite', '2019-05-30', 'ko', 132, 11400000.00, 263136741.00, 96.1000, 8.50, 950000),
(3, 'The Dark Knight', '2008-07-18', 'en', 152, 185000000.00, 1006234167.00, 98.9000, 9.00, 2800000);

INSERT INTO SHOWS (show_ID, original_title, release_date, language_code, start_date, end_date, status, popularity, avg_rating, rating_count) VALUES
(1, 'Breaking Bad', '2008-01-20', 'en', '2008-01-20', '2013-09-29', 'Ended', 99.5000, 9.50, 2150000),
(2, 'Stranger Things', '2016-07-15', 'en', '2016-07-15', NULL, 'Returning Series', 97.8000, 8.70, 1300000);

INSERT INTO BOOKS (book_ID, original_title, release_date, language_code, publication_date, pages, ISBN, author_name, popularity, avg_rating, rating_count) VALUES
(1, 'Dune', '1965-08-01', 'en', '1965-08-01', 412, '978-0441172719', 'Frank Herbert', 94.3000, 8.60, 1100000),
(2, '1984', '1949-06-08', 'en', '1949-06-08', 328, '978-0451524935', 'George Orwell', 96.7000, 8.95, 4200000);

-- ============================================================================
-- 2. MEDIA DETAILS TABLES
-- ============================================================================

INSERT INTO ANIME_DETAILS (anime_ID, synopsis) VALUES
(1, 'During her family''s move to the suburbs, a sullen 10-year-old girl wanders into a world ruled by gods, witches, and spirits.'),
(2, 'After his hometown is destroyed and his mother is killed, young Eren Jaeger vows to cleanse the earth of the giant humanoid Titans.'),
(3, 'Two strangers find themselves linked in a bizarre way. When a connection forms, will distance be the only thing to keep them apart?');

INSERT INTO MOVIES_DETAILS (movie_ID, synopsis) VALUES
(1, 'A thief who steals corporate secrets through the use of dream-sharing technology is given the inverse task of planting an idea into the mind of a C.E.O.'),
(2, 'Greed and class discrimination threaten the newly formed symbiotic relationship between the wealthy Park family and the destitute Kim clan.'),
(3, 'When the menace known as the Joker wreaks havoc and chaos on the people of Gotham, Batman must accept one of the greatest psychological and physical tests.');

INSERT INTO SHOWS_DETAILS (show_ID, synopsis) VALUES
(1, 'A chemistry teacher diagnosed with inoperable lung cancer turns to manufacturing and selling methamphetamine with a former student.'),
(2, 'When a young boy vanishes, a small town uncovers a mystery involving secret experiments, terrifying supernatural forces, and one strange little girl.');

INSERT INTO BOOKS_DETAILS (book_ID, synopsis) VALUES
(1, 'Set on the desert planet Arrakis, Dune is the story of the boy Paul Atreides, heir to a noble family tasked with ruling an inhospitable world.'),
(2, 'Among the seminal texts of the 20th century, Nineteen Eighty-Four is a rare work that grows more haunting as its futuristic purgatory becomes more real.');

-- ============================================================================
-- 3. LOOKUP TABLES (GENRES, CLASSIFICATIONS, CREATOR ROLES, CREATORS)
-- ============================================================================

INSERT INTO GENRES (genre_ID, name) VALUES
(1, 'Fantasy'),
(2, 'Action'),
(3, 'Sci-Fi'),
(4, 'Thriller'),
(5, 'Drama'),
(6, 'Dystopian');

INSERT INTO CLASSIFICATIONS (classification_ID, name, country) VALUES
(1, 'PG', 'USA'),
(2, 'TV-MA', 'USA'),
(3, 'PG-13', 'USA'),
(4, 'R', 'USA'),
(5, 'G', 'Japan');

INSERT INTO CREATOR_ROLES (role_ID, role_name) VALUES
(1, 'Director'),
(2, 'Writer'),
(3, 'Actor'),
(4, 'Author');

INSERT INTO CREATOR (creator_ID, gender, birth_date) VALUES
(1, 'Male', '1941-01-05'), -- Hayao Miyazaki
(2, 'Male', '1970-07-30'), -- Christopher Nolan
(3, 'Male', '1969-09-14'), -- Bong Joon-ho
(4, 'Male', '1956-03-07'), -- Bryan Cranston
(5, 'Male', '1920-10-08'), -- Frank Herbert
(6, 'Male', '1903-06-25'); -- George Orwell

INSERT INTO CREATOR_NAMES (creator_ID, name, is_primary) VALUES
(1, 'Hayao Miyazaki', TRUE),
(1, '宮崎 駿', FALSE),
(2, 'Christopher Nolan', TRUE),
(3, 'Bong Joon-ho', TRUE),
(3, '봉준호', FALSE),
(4, 'Bryan Cranston', TRUE),
(5, 'Frank Herbert', TRUE),
(6, 'George Orwell', TRUE),
(6, 'Eric Arthur Blair', FALSE);

-- ============================================================================
-- 4. POLYMORPHIC JUNCTION & ATTRIBUTE TABLES
-- ============================================================================

-- Link Genres to Media
INSERT INTO MEDIA_GENRES (media_type, entity_ID, genre_ID) VALUES
('ANIME', 1, 1), -- Spirited Away -> Fantasy
('ANIME', 2, 2), -- Attack on Titan -> Action
('ANIME', 3, 1), -- Your Name -> Fantasy
('MOVIE', 1, 3), -- Inception -> Sci-Fi
('MOVIE', 1, 2), -- Inception -> Action
('MOVIE', 2, 4), -- Parasite -> Thriller
('MOVIE', 3, 2), -- The Dark Knight -> Action
('SHOW', 1, 5),  -- Breaking Bad -> Drama
('SHOW', 2, 3),  -- Stranger Things -> Sci-Fi
('BOOK', 1, 3),  -- Dune -> Sci-Fi
('BOOK', 2, 6);  -- 1984 -> Dystopian

-- Link Classifications to Media
INSERT INTO MEDIA_CLASSIFICATION (media_type, entity_ID, classification_ID) VALUES
('ANIME', 1, 1), -- Spirited Away -> PG
('ANIME', 2, 2), -- Attack on Titan -> TV-MA
('ANIME', 3, 1), -- Your Name -> PG
('MOVIE', 1, 3), -- Inception -> PG-13
('MOVIE', 2, 4), -- Parasite -> R
('MOVIE', 3, 3), -- The Dark Knight -> PG-13
('SHOW', 1, 2),  -- Breaking Bad -> TV-MA
('SHOW', 2, 2);  -- Stranger Things -> TV-MA

-- Link Credits to Media
INSERT INTO MEDIA_CREDITS (media_type, entity_ID, creator_ID, role_ID, job_title, billing_order) VALUES
('ANIME', 1, 1, 1, 'Director', 1),
('ANIME', 1, 1, 2, 'Screenplay', 2),
('MOVIE', 1, 2, 1, 'Director', 1),
('MOVIE', 2, 3, 1, 'Director', 1),
('MOVIE', 3, 2, 1, 'Director', 1),
('SHOW', 1, 4, 3, 'Walter White', 1),
('BOOK', 1, 5, 4, 'Novelist', 1),
('BOOK', 2, 6, 4, 'Novelist', 1);

-- External Ratings
INSERT INTO EXTERNAL_RATINGS (media_type, entity_ID, source_platform, score, votes) VALUES
('ANIME', 1, 'MyAnimeList', 8.78, 1200000),
('ANIME', 2, 'MyAnimeList', 8.54, 1800000),
('ANIME', 3, 'MyAnimeList', 8.84, 1500000),
('MOVIE', 1, 'IMDb', 8.80, 2400000),
('MOVIE', 2, 'IMDb', 8.50, 950000),
('MOVIE', 3, 'IMDb', 9.00, 2800000),
('SHOW', 1, 'IMDb', 9.50, 2150000),
('SHOW', 2, 'IMDb', 8.70, 1300000),
('BOOK', 1, 'Goodreads', 4.27, 1100000),
('BOOK', 2, 'Goodreads', 4.19, 4200000);

-- External Links
INSERT INTO EXTERNAL_LINKS (media_type, entity_ID, type, URL, description) VALUES
('ANIME', 1, 'Official Site', 'https://www.ghibli.jp/works/chihiro/', 'Studio Ghibli Official Page'),
('ANIME', 2, 'Official Site', 'https://shingeki.tv/', 'Official Anime Website'),
('ANIME', 3, 'Trailer', 'https://www.youtube.com/watch?v=xU47nhruN-Q', 'Official English Trailer'),
('MOVIE', 1, 'IMDb', 'https://www.imdb.com/title/tt1375666/', 'IMDb Title Page'),
('MOVIE', 2, 'IMDb', 'https://www.imdb.com/title/tt6751668/', 'IMDb Title Page'),
('MOVIE', 3, 'IMDb', 'https://www.imdb.com/title/tt0468569/', 'IMDb Title Page'),
('SHOW', 1, 'IMDb', 'https://www.imdb.com/title/tt0903747/', 'IMDb Series Page'),
('SHOW', 2, 'Streaming', 'https://www.netflix.com/title/80057281', 'Watch on Netflix'),
('BOOK', 1, 'Goodreads', 'https://www.goodreads.com/book/show/44767458-dune', 'Goodreads Book Page'),
('BOOK', 2, 'Goodreads', 'https://www.goodreads.com/book/show/61439040-1984', 'Goodreads Book Page');

-- Find movies with a high box-office collection
SELECT
movie_ID,
original_title,
runtime,
budget,
box_office,
avg_rating
FROM MOVIES
WHERE box_office > 1000000000
ORDER BY box_office DESC;

-- Retrieve all currently ongoing shows
SELECT
show_ID,
original_title,
status,
start_date,
end_date
FROM SHOWS
WHERE status = 'Ongoing'
ORDER BY start_date DESC;

-- Find books containing more than 300 pages
SELECT
B.book_ID,
B.original_title,
B.ISBN,
B.author_name,
B.publication_date,
B.pages
FROM BOOKS B
WHERE B.pages > 300
ORDER BY B.pages DESC;

-- Find the most popular genres based on the number of associated media entries
SELECT
G.genre_ID,
G.name AS genre_name,
COUNT(*) AS total_media
FROM GENRES G
JOIN MEDIA_GENRES MG
ON G.genre_ID = MG.genre_ID
GROUP BY
G.genre_ID,
G.name
HAVING COUNT(*) > 1
ORDER BY total_media DESC;

-- Calculate average ratings and total votes for each media entry
SELECT
media_type,
entity_ID,
ROUND(AVG(score), 2) AS average_rating,
SUM(votes) AS total_votes,
COUNT(rating_ID) AS rating_sources
FROM EXTERNAL_RATINGS
GROUP BY
media_type,
entity_ID
ORDER BY average_rating DESC;

-- Retrieve external links for a particular type of media
SELECT
link_ID,
entity_ID,
description,
URL,
type
FROM EXTERNAL_LINKS
WHERE media_type = 'MOVIE'
AND type LIKE '%Trailer%';

-- Find all media classified under India'sclassification system
SELECT
MC.media_type,
MC.entity_ID,
C.name AS classification,
C.country
FROM MEDIA_CLASSIFICATION MC
JOIN CLASSIFICATIONS C
ON MC.classification_ID =
C.classification_ID
WHERE C.country = 'India';

-- Retrieve creators, their roles and the media they contributed to
SELECT 
    cn.name AS creator_name,
    cr.role_name,
    mc.job_title,
    am.media_type,
    am.original_title AS media_title,
    am.release_date,
    mc.billing_order
FROM CREATOR c
JOIN CREATOR_NAMES cn 
    ON c.creator_ID = cn.creator_ID AND cn.is_primary = TRUE
JOIN MEDIA_CREDITS mc 
    ON c.creator_ID = mc.creator_ID
JOIN CREATOR_ROLES cr 
    ON mc.role_ID = cr.role_ID
JOIN ALL_MEDIA am 
    ON mc.media_type = am.media_type AND mc.entity_ID = am.entity_ID
ORDER BY cn.name, am.release_date, mc.billing_order;

CREATE OR REPLACE VIEW ALL_MEDIA AS
SELECT 
    'ANIME' AS media_type,
    anime_ID AS entity_ID,
    original_title,
    release_date,
    language_code,
    popularity,
    avg_rating,
    rating_count
FROM ANIME

UNION ALL

SELECT 
    'MOVIE' AS media_type,
    movie_ID AS entity_ID,
    original_title,
    release_date,
    language_code,
    popularity,
    avg_rating,
    rating_count
FROM MOVIES

UNION ALL

SELECT 
    'SHOW' AS media_type,
    show_ID AS entity_ID,
    original_title,
    release_date,
    language_code,
    popularity,
    avg_rating,
    rating_count
FROM SHOWS

UNION ALL

SELECT 
    'BOOK' AS media_type,
    book_ID AS entity_ID,
    original_title,
    release_date,
    language_code,
    popularity,
    avg_rating,
    rating_count
FROM BOOKS;