-- In this SQL file, write (and comment!) the typical SQL queries users will run on your database

-- BASIC QUERIES
-- =========================

SELECT * FROM users;

SELECT * FROM artists;

SELECT * FROM albums;

SELECT * FROM songs;


-- =========================
-- RELATIONSHIP QUERIES
-- =========================

SELECT a.title, a.release_year
FROM albums a
JOIN artists ar ON a.artist_id = ar.id
WHERE ar.name = 'Artist Name';


SELECT s.title, s.track_number, s.duration
FROM songs s
WHERE s.album_id = 1
ORDER BY s.track_number;


SELECT p.name AS playlist_name, s.title, ps.added_at
FROM playlist_songs ps
JOIN playlists p ON ps.playlist_id = p.id
JOIN songs s ON ps.song_id = s.id
WHERE p.id = 1;


SELECT p.name, p.created_at
FROM playlists p
JOIN users u ON p.user_id = u.id
WHERE u.username = 'username_here';


-- =========================
-- ANALYTICS QUERIES
-- =========================

SELECT s.title, COUNT(ph.song_id) AS play_count
FROM play_history ph
JOIN songs s ON ph.song_id = s.id
GROUP BY ph.song_id
ORDER BY play_count DESC;


SELECT s.title, COUNT(*) AS times_played
FROM play_history ph
JOIN songs s ON ph.song_id = s.id
JOIN users u ON ph.user_id = u.id
WHERE u.username = 'username_here'
GROUP BY ph.song_id
ORDER BY times_played DESC;


SELECT title, language
FROM songs
WHERE language = 'English';


SELECT name, genre
FROM artists
WHERE country = 'USA';


SELECT a.title, COUNT(s.id) AS song_count
FROM albums a
JOIN songs s ON s.album_id = a.id
GROUP BY a.id
ORDER BY song_count DESC;


SELECT s.title, COUNT(ps.song_id) AS playlist_count
FROM playlist_songs ps
JOIN songs s ON ps.song_id = s.id
GROUP BY ps.song_id
ORDER BY playlist_count DESC;


-- =========================
-- VIEW USAGE EXAMPLES
-- =========================

SELECT * FROM song_full_info;

SELECT * FROM playlist_details;

SELECT * FROM most_played_songs;

SELECT * FROM user_listening_summary;
