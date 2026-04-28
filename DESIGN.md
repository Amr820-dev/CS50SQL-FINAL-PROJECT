# Design Document

By Amr Mourad

Video overview: <(https://youtu.be/-AuJVhELdlE)>

## Scope
-The purpose of this database is to simulate a simplified music streaming platform similar to Spotify. The system is designed to manage and organize music-related data such as users, artists, albums, songs, playlists, and user listening activity. It allows tracking how users interact with songs, including playlist creation and play history, while also enabling analytical queries such as most played songs, user listening behavior, and song popularity.

-The database includes the following entities within its scope:

Users who interact with the system by creating playlists and listening to songs.
Artists who produce music.
Albums that group songs under a specific artist.
Songs which represent individual music tracks.
Playlists created by users to organize songs.
Playlist-song relationships to manage many-to-many associations between playlists and songs.
Play history records to track when users listen to songs.

-The database is designed for analytical and educational purposes rather than full production use. It focuses on relational structure and querying capabilities rather than full streaming functionality.

-Outside the scope of this database are:

Actual music streaming or audio playback functionality.
Payment systems, subscriptions, or monetization features.
User authentication security mechanisms such as encrypted passwords or OAuth login.
Real-time recommendation engines or machine learning-based personalization.
Storage or handling of actual audio files.

The system is strictly focused on relational data modeling, SQL querying, and analytics rather than implementing a full-featured music streaming application.




## Functional Requirements
Users should be able to interact with the database to manage and explore music data. This includes viewing artists, albums, and songs, creating playlists, adding songs to playlists, and tracking listening activity through play history. The database also supports queries for analytics such as most played songs and user listening patterns.

The database is designed for data storage and querying only, not for running a full music application

## Representation
THE REPRESENTATION WILL BE THROUGH THE SCHEMA OF THE DATABASE

### Entities

The database includes the following entities:

Users: id, username, email, created_at
Artists: id, name, genre, country
Albums: id, title, artist_id, release_year
Songs: id, title, duration, album_id, track_number, language
Playlists: id, name, user_id, created_at
Playlist_Songs: playlist_id, song_id, added_at
Play_History: id, user_id, song_id, played_at

Data Types:
INTEGER is used for IDs and numeric values because it is efficient and suitable for primary/foreign keys.
TEXT is used for names, titles, and descriptive fields because they vary in length and do not require arithmetic operations.
DATETIME is used for timestamps such as created_at and played_at to track time-based events accurately.

Constraints:
PRIMARY KEY is used to uniquely identify each record in a table.
FOREIGN KEY is used to maintain relationships between tables and ensure referential integrity.
UNIQUE is applied to fields like username and email to prevent duplicate user accounts.
NOT NULL is used for essential fields to ensure data completeness.
Composite PRIMARY KEY is used in Playlist_Songs to prevent duplicate song entries in the same playlist.

These design choices ensure data consistency, integrity, and efficient querying across the database
### Relationships

The database follows a relational structure that models a simplified music streaming system.

A User can create multiple Playlists, but each playlist belongs to one user (one-to-many).
A Playlist can contain many Songs, and a Song can belong to many playlists. This is represented using the Playlist_Songs junction table (many-to-many).
An Artist can release multiple Albums, but each album belongs to one artist (one-to-many).
An Album contains multiple Songs, but each song belongs to one album (one-to-many).
A User can have many Play History records, where each record represents a song played by the user (one-to-many).

This structure ensures proper normalization and clear relationships between entities while supporting efficient querying and analytics.
## Optimizations

To improve query performance and simplify data retrieval, several indexes and views were added.

Indexes were created on frequently queried foreign keys such as album_id, artist_id, user_id, and song_id. These improve the performance of JOIN operations and filtering queries, especially when retrieving songs by album, playlists by user, or play history data.

Views were also created to simplify complex queries and provide pre-joined datasets. For example, a view combining songs with their album and artist information was added to avoid repeating JOIN operations. Additional views were created for playlist details, most played songs, and user listening summaries to support analytics and reporting efficiently.

These optimizations improve both performance and usability of the database.

## Limitations

The database does not support actual music streaming, user authentication, or payments. It only stores and manages music-related metadata.
It also does not handle advanced features like recommendation systems or social interactions between users.
Some real-world complexities, such as multiple artists per song or album, are simplified in the current design.
