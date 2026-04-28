-- In this SQL file, write (and comment!) the schema of your database, including the CREATE TABLE, CREATE INDEX, CREATE VIEW, etc. statements that compose it

-- USERS TABLE
-- =========================
CREATE TABLE users (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    username TEXT NOT NULL UNIQUE,
    email TEXT NOT NULL UNIQUE,
    created_at DATETIME DEFAULT CURRENT_TIMESTAMP
);

-- =========================
-- ARTISTS TABLE
-- =========================
CREATE TABLE artists (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    name TEXT NOT NULL,
    genre TEXT,
    country TEXT
);

-- =========================
-- ALBUMS TABLE
-- =========================
CREATE TABLE albums (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    title TEXT NOT NULL,
    artist_id INTEGER NOT NULL,
    release_year INTEGER,
    FOREIGN KEY (artist_id) REFERENCES artists(id)
);

-- =========================
-- SONGS TABLE
-- =========================
CREATE TABLE songs (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    title TEXT NOT NULL,
    duration INTEGER,
    album_id INTEGER NOT NULL,
    track_number INTEGER,
    language TEXT,
    FOREIGN KEY (album_id) REFERENCES albums(id)
);

-- =========================
-- PLAYLISTS TABLE
-- =========================
CREATE TABLE playlists (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    name TEXT NOT NULL,
    user_id INTEGER NOT NULL,
    created_at DATETIME DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (user_id) REFERENCES users(id)
);

-- =========================
-- PLAYLIST_SONGS TABLE (MANY TO MANY)
-- =========================
CREATE TABLE playlist_songs (
    playlist_id INTEGER NOT NULL,
    song_id INTEGER NOT NULL,
    added_at DATETIME DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (playlist_id, song_id),
    FOREIGN KEY (playlist_id) REFERENCES playlists(id),
    FOREIGN KEY (song_id) REFERENCES songs(id)
);

-- =========================
-- PLAY_HISTORY TABLE
-- =========================
CREATE TABLE play_history (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    user_id INTEGER NOT NULL,
    song_id INTEGER NOT NULL,
    played_at DATETIME DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (user_id) REFERENCES users(id),
    FOREIGN KEY (song_id) REFERENCES songs(id)
);

-- =========================
-- INDEXING
-- =========================
CREATE INDEX idx_songs_album_id ON songs(album_id);
CREATE INDEX idx_albums_artist_id ON albums(artist_id);
CREATE INDEX idx_playlists_user_id ON playlists(user_id);
CREATE INDEX idx_play_history_user_id ON play_history(user_id);
CREATE INDEX idx_play_history_song_id ON play_history(song_id);

-- =========================
-- VIEWING
-- =========================

CREATE VIEW song_full_info AS
SELECT
    s.id AS song_id,
    s.title AS song_title,
    s.duration,
    s.track_number,
    s.language,
    a.title AS album_title,
    ar.name AS artist_name,
    ar.country
FROM songs s
JOIN albums a ON s.album_id = a.id
JOIN artists ar ON a.artist_id = ar.id;

CREATE VIEW playlist_details AS
SELECT
    p.id AS playlist_id,
    p.name AS playlist_name,
    u.username,
    s.title AS song_title,
    ps.added_at
FROM playlist_songs ps
JOIN playlists p ON ps.playlist_id = p.id
JOIN users u ON p.user_id = u.id
JOIN songs s ON ps.song_id = s.id;

CREATE VIEW most_played_songs AS
SELECT
    s.id AS song_id,
    s.title,
    COUNT(ph.song_id) AS play_count
FROM play_history ph
JOIN songs s ON ph.song_id = s.id
GROUP BY ph.song_id;

CREATE VIEW user_listening_summary AS
SELECT
    u.id AS user_id,
    u.username,
    COUNT(ph.song_id) AS total_songs_played
FROM users u
LEFT JOIN play_history ph ON u.id = ph.user_id
GROUP BY u.id;
