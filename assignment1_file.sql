WITH us_gb_users AS (
    SELECT user_id, username, country
    FROM assignment.users_csv
    WHERE country = 'US'
    UNION ALL
    SELECT user_id, username, country
    FROM assignment.users_csv
    WHERE country = 'GB'
)

SELECT
    ar.artist_name,
    ar.country AS artist_country,
    COUNT(p.play_id) AS total_plays,
    COUNT(DISTINCT u.user_id) AS unique_listeners,
    SUM(p.ms_played) / 60000 AS total_minutes_played
FROM us_gb_users u
JOIN assignment.plays_csv p ON u.user_id = p.user_id
JOIN assignment.tracks_csv t ON p.track_id = t.track_id
JOIN assignment.albums_csv a ON t.album_id = a.album_id
JOIN assignment.artists_csv ar ON a.artist_id = ar.artist_id

WHERE a.genre = 'Rock'
GROUP BY ar.artist_name, ar.country
ORDER BY total_plays DESC;


