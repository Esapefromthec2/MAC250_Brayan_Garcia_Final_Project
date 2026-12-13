PRAGMA foreign_keys = ON;


CREATE TABLE `User_account` (
  `account_id` INTEGER PRIMARY KEY,
  `user_name` varchar NOT NULL UNIQUE,
  `email` varchar UNIQUE NOT NULL,
  `password` varchar NOT NULL,
  `account_created` datetime NOT NULL
);

CREATE TABLE `Artist` (
  `artist_id` INTEGER PRIMARY KEY,
  `artist_name` varchar NOT NULL
);

CREATE TABLE `Album` (
  `album_id` INTEGER PRIMARY KEY,
  `album_title` varchar NOT NULL,
  `date_released` datetime NOT NULL,
  `genre` varchar NOT NULL
);

CREATE TABLE `Track` (
  `track_id` INTEGER PRIMARY KEY,
  `track_name` varchar NOT NULL,
  `track_duration` INTEGER NOT NULL,
  `album_id` INTEGER NOT NULL,
  FOREIGN KEY (`album_id`) REFERENCES `Album` (`album_id`)
);

CREATE TABLE `Album_Artist` (
  `artist_id` INTEGER NOT NULL,
  `album_id` INTEGER NOT NULL,
   PRIMARY KEY (`artist_id`, `album_id`),
   FOREIGN KEY (`artist_id`) REFERENCES `Artist` (`artist_id`),
   FOREIGN KEY (`album_id`) REFERENCES `Album` (`album_id`)
);

CREATE TABLE `Track_Artist` (
  `artist_id` INTEGER NOT NULL,
  `track_id` INTEGER NOT NULL,
  PRIMARY KEY (`track_id`, `artist_id`),
  FOREIGN KEY (`artist_id`) REFERENCES `Artist` (`artist_id`),
  FOREIGN KEY (`track_id`) REFERENCES `Track` (`track_id`)
);

CREATE TABLE `Liked_Track` (
  `account_id` INTEGER NOT NULL,
  `track_id` INTEGER NOT NULL,
   PRIMARY KEY (`account_id`, `track_id`),
   FOREIGN KEY (`account_id`) REFERENCES `User_account` (`account_id`),
   FOREIGN KEY (`track_id`) REFERENCES `Track` (`track_id`)
);

CREATE TABLE `Liked_Album` (
  `account_id` INTEGER NOT NULL,
  `album_id` INTEGER NOT NULL,
  PRIMARY KEY (`account_id`, `album_id`),
   FOREIGN KEY (`account_id`) REFERENCES `User_account` (`account_id`),
   FOREIGN KEY (`album_id`) REFERENCES `Album` (`album_id`)
);

CREATE TABLE `Playlist` (
  `playlist_id` INTEGER PRIMARY KEY,
  `playlist_name` varchar NOT NULL,
  `owner_id` INTEGER NOT NULL,
   FOREIGN KEY (`owner_id`) REFERENCES `User_account` (`account_id`)
);

CREATE TABLE `Playlist_Track` (
  `playlist_id` INTEGER NOT NULL,
  `track_id` INTEGER NOT NULL,
   PRIMARY KEY (`playlist_id`, `track_id`),
   FOREIGN KEY (`playlist_id`) REFERENCES `Playlist` (`playlist_id`),
   FOREIGN KEY (`track_id`) REFERENCES `Track` (`track_id`)
);


INSERT INTO User_account
    (account_id, user_name, email, password, account_created)
VALUES
        (1, 'themangoeater', 'brayansreale@.com', '12345', '2026-12-5 10:00:00'),
	(2, 'wyattrulez', 'wyattsroom@mail.com', '66633', '2026-12-4 8:45:00'),
	(3, 'respecteric', 'ericcartman23@mail.com', 'donthack23','2026-12-4 7:23:00');


INSERT INTO Artist
    (artist_id, artist_name)
VALUES
        (100, 'The Garden'),
	(101, 'The strokes'),
	(102, 'Mac Demarco'),
	(103, 'Hers'),
	(104, 'Ruben Blades'),
	(105, 'Willie Colon');


INSERT INTO Album
    (album_id, album_title, date_released, genre)
VALUES
        (1000, 'Bootleg', '2026-07-10', 'Alternative'),
	(1100, 'The New Abnormal', '2020-04-10', 'Alt Rock'),
	(1200, 'Another One', '2015-08-07', 'Indie Alt'),
	(1300, 'Invitation to Hers', '2018-08-24', 'Indie Rock'),
	(1400, 'Siembra', '2021-04-21', 'Tropical salsa');


INSERT INTO Track
    (track_id, track_name, track_duration, album_id)
VALUES
        (1001, 'Ugly', 240, 1000),
	(1002, 'Pin Drop', 230, 1000),
	(1003, '5 Mile Ponytail', 218, 1000),
	(1004, 'White Cadillac', 154, 1000),
	(1005, 'Bootleg', 320, 1000),
	(1006, 'A 50s Guys Eyes', 232, 1000),
	(1007, 'Duck and Cover', 130, 1000),
	(1008, 'Eve of Nothing', 230, 1000),
	(1009, 'The Mess', 139, 1000),
	(1010, 'The Kockroach', 240, 1000),
	(1011, 'Down Doggy', 100, 1000),
	(1012, 'Falling on The Tracks', 230, 1000),
	(1013, 'Banned from Paradise', 248, 1000),
	(1014, 'Hansel and Gretel', 200, 1000),
	
	(1101, 'The Adults Are Talking', 450, 1100),
	(1102, 'Selfless', 340, 1100),
	(1103, 'Brooklyn Bridge To Chorus', 350, 1100),
	(1104, 'Bad Decisions', 450, 1100),
	(1105, 'Eternal Summer', 600, 1100),
	(1106, 'At The Door', 510, 1100),
	(1107, 'Why Are Sundays So Depressing', 340, 1100),
	(1108, 'Not The Same Anymore', 530, 1100),
	(1109, 'Ode To The Mets', 552, 1100),
	
	(1201, 'The Way Youd Love Her', 230, 1200),
	(1202, 'Another One', 240, 1200),
	(1203, 'No Other Heart', 253, 1200),
	(1204, 'Just to Put Me Down', 300, 1200),
	(1205, 'A Heart Like Hers', 400, 1200),
	(1206, 'Ive Been Waiting for Her', 247, 1200),
	(1207, 'Without Me', 257, 1200),
	(1208, 'My House by the Water', 235, 1200),
	
	(1301, 'Harvey', 330, 1300),
	(1302, 'Mannies Smile', 340, 1300),
	(1303, 'If You Know Whats Right', 320, 1300),
	(1304, 'Carry the Doubt', 440, 1300),
	(1305, 'Low Beam', 430, 1300),
	(1306, 'Breathing Easy', 450, 1300),
	(1307, 'Blue Lips', 340, 1300),
	(1308, 'She Needs Him', 510, 1300),
	(1309, 'Love on the Line (Call Now)', 310, 1300),
	(1310, 'Dont Think it Over', 400, 1300),
	(1311, 'Under Wraps', 330, 1300),
	
	(1401, 'Plastico', 642, 1400),
	(1402, 'Buscando Guayaba', 547, 1400),
	(1403, 'Pedro Navaja', 726, 1400),
	(1404, 'Maria Lionza', 533, 1400),
	(1405, 'Ojos', 455, 1400),
	(1406, 'Dime', 704, 1400),
	(1407, 'Siembra', 523, 1400);
	

INSERT INTO Playlist
    (playlist_id, playlist_name, owner_id)
VALUES
        (10, 'Energy', 1),
	(20, 'Rock/Alt', 2),
	(30, 'Dance', 3);



INSERT INTO Album_Artist
    (artist_id, album_id)
VALUES
-- The Garden
        (100, 1000),
-- The Strokes
	(101, 1100),
-- Mac Demarco
	(102, 1200),
-- Hers
	(103, 1300),
-- Ruben Blades & Willie Colon
	(104, 1400),
	(105, 1400);
	


INSERT INTO Track_Artist
    (track_id, artist_id)
VALUES
    (1001, 100),
	(1002, 100),
	(1003, 100),
	(1004, 100),
	(1005, 100),
	(1006, 100),
	(1007, 100),
	(1008, 100),
	(1009, 100),
	(1010, 100),
	(1011, 100),
	(1012, 100),
	(1013, 100),
	(1014, 100),
	
	(1101, 101),
	(1102, 101),
	(1103, 101),
	(1104, 101),
	(1105, 101),
	(1106, 101),
	(1107, 101),
	(1108, 101),
	(1109, 101),
	
	(1201, 102),
	(1202, 102),
	(1203, 102),
	(1204, 102),
	(1205, 102),
	(1206, 102),
	(1207, 102),
	(1208, 102),
	
	(1301, 103),
	(1302, 103),
	(1303, 103),
	(1304, 103),
	(1305, 103),
	(1306, 103),
	(1307, 103),
	(1308, 103),
	(1309, 103),
	(1310, 103),
	(1311, 103),
	
	(1401, 104),
	(1402, 104),
	(1403, 104),
	(1404, 104),
	(1405, 104),
	(1406, 104),
	(1407, 104),
	(1401, 105),
	(1402, 105),
	(1403, 105),
	(1404, 105),
	(1405, 105),
	(1406, 105),
	(1407, 105);
	

INSERT INTO Liked_Track
    (account_id, track_id)
VALUES
        (1, 1001),
	(1, 1005),
	(1, 1301),
	(1, 1403),
	(2, 1203),
	(2, 1201),
        (2, 1005),
	(2, 1301),
        (3, 1005),
	(3, 1001),
	(3, 1109),
        (3, 1301),
	(3, 1310);


INSERT INTO Liked_Album
    (account_id, album_id)
VALUES
        (1, 1300),
	(1, 1200),
        (1, 1400),
        (1, 1000),
	(2, 1000),
        (2, 1200),
	(3, 1000),
	(3, 1400);


INSERT INTO Playlist_Track
    (playlist_id, track_id)
VALUES
        (10, 1005),
	(10, 1001),
	(10, 1101),
	(10, 1301),
	(10, 1305),
	(10, 1309),
	(10, 1104),
	(20, 1006),
	(20, 1004),
	(20, 1106),
	(20, 1301),
	(20, 1007),
	(20, 1009),
	(30, 1101),
	(30, 1403),
	(30, 1406),
	(30, 1305),
	(30, 1201);


SELECT t.track_name,
COUNT(lt.account_id) AS like_count
FROM Liked_Track AS lt
JOIN Track AS t
    ON lt.track_id = t.track_id
GROUP BY t.track_id, t.track_name
ORDER BY like_count DESC, t.track_name;

SELECT a.album_title,
COUNT(la.account_id) AS like_count
FROM Liked_Album AS la
JOIN Album AS a
    ON la.album_id = a.album_id
GROUP BY a.album_id, a.album_title
ORDER BY like_count DESC, a.album_title;

SELECT p.playlist_name, u.user_name,
COUNT(pt.track_id) AS track_count
FROM Playlist AS p
JOIN User_account AS u
    ON p.owner_id = u.account_id
LEFT JOIN Playlist_Track AS pt
    ON p.playlist_id = pt.playlist_id
GROUP BY p.playlist_id, p.playlist_name, u.user_name
ORDER BY track_count DESC

