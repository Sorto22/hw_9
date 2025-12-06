-- Создание таблицы жанров
CREATE TABLE IF NOT EXISTS Genre (
    genre_id SERIAL PRIMARY KEY,
    name VARCHAR(100) NOT NULL UNIQUE
);

-- Создание таблицы исполнителей
CREATE TABLE IF NOT EXISTS Artist (
    artist_id SERIAL PRIMARY KEY,
    name VARCHAR(100) NOT NULL
);

-- Связь между исполнителями и жанрами
CREATE TABLE IF NOT EXISTS ArtistGenre (
    artist_id INTEGER REFERENCES Artist(artist_id),
    genre_id INTEGER REFERENCES Genre(genre_id),
    PRIMARY KEY (artist_id, genre_id)
);

-- Создание таблицы альбомов
CREATE TABLE IF NOT EXISTS Album (
    album_id SERIAL PRIMARY KEY,
    title VARCHAR(200) NOT NULL,
    release_year INTEGER
);

-- Связь между исполнителями и альбомами
CREATE TABLE IF NOT EXISTS ArtistAlbum (
    artist_id INTEGER REFERENCES Artist(artist_id),
    album_id INTEGER REFERENCES Album(album_id),
    PRIMARY KEY (artist_id, album_id)
);

-- Создание таблицы треков
CREATE TABLE IF NOT EXISTS Track (
    track_id SERIAL PRIMARY KEY,
    title VARCHAR(200) NOT NULL,
    album_id INTEGER REFERENCES Album(album_id)
);

-- Создание таблицы сборников
CREATE TABLE IF NOT EXISTS Compilation (
    compilation_id SERIAL PRIMARY KEY,
    title VARCHAR(200) NOT NULL,
    release_year INTEGER
);

-- Связь между треками и сборниками
CREATE TABLE IF NOT EXISTS TrackCompilation (
    track_id INTEGER REFERENCES Track(track_id),
    compilation_id INTEGER REFERENCES Compilation(compilation_id)
);
