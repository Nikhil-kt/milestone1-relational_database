CREATE TABLE City (
    city_id INTEGER PRIMARY KEY,
    city_name TEXT NOT NULL
);

CREATE TABLE User (
    user_id INTEGER PRIMARY KEY,
    user_name TEXT NOT NULL,
    user_email TEXT UNIQUE NOT NULL
);


CREATE TABLE Theatre (
    theatre_id INTEGER PRIMARY KEY,
    theatre_name TEXT NOT NULL,
    city_id INTEGER,
    FOREIGN KEY (city_id) REFERENCES City(city_id)
);


CREATE TABLE Screen (
    screen_id INTEGER PRIMARY KEY,
    theatre_id INTEGER,
    screen_name TEXT,
    FOREIGN KEY (theatre_id) REFERENCES Theatre(theatre_id)
);


CREATE TABLE Movie (
    movie_id INTEGER PRIMARY KEY,
    movie_name TEXT NOT NULL
);


CREATE TABLE Genre (
    genre_id INTEGER PRIMARY KEY,
    genre_name TEXT NOT NULL
);


CREATE TABLE Movie_Genre (
    movie_id INTEGER,
    genre_id INTEGER,
    PRIMARY KEY (movie_id, genre_id),
    FOREIGN KEY (movie_id) REFERENCES Movie(movie_id),
    FOREIGN KEY (genre_id) REFERENCES Genre(genre_id)
);


CREATE TABLE Seat (
    seat_id INTEGER PRIMARY KEY,
    screen_id INTEGER,
    seat_number TEXT,
    seat_type TEXT,
    UNIQUE(screen_id, seat_number),
    FOREIGN KEY (screen_id) REFERENCES Screen(screen_id)
);


CREATE TABLE Show (
    show_id INTEGER PRIMARY KEY,
    movie_id INTEGER,
    screen_id INTEGER,
    show_time DATETIME,
    UNIQUE(movie_id, screen_id, show_time),
    FOREIGN KEY (movie_id) REFERENCES Movie(movie_id),
    FOREIGN KEY (screen_id) REFERENCES Screen(screen_id)
);


CREATE TABLE Show_Pricing (
    pricing_id INTEGER PRIMARY KEY,
    show_id INTEGER,
    seat_type TEXT,
    price REAL,
    FOREIGN KEY (show_id) REFERENCES Show(show_id)
);


CREATE TABLE Booking (
    booking_id INTEGER PRIMARY KEY,
    show_id INTEGER NOT NULL,
    booking_time TEXT DEFAULT (datetime('now')),
    payment_status TEXT,
    FOREIGN KEY (show_id) REFERENCES Show(show_id)
);

CREATE TABLE Booking_User_Seats (
    booking_id INTEGER,
    user_id INTEGER,
    seat_id INTEGER,
    PRIMARY KEY (booking_id, user_id, seat_id),
    FOREIGN KEY (booking_id) REFERENCES Booking(booking_id),
    FOREIGN KEY (user_id) REFERENCES User(user_id),
    FOREIGN KEY (seat_id) REFERENCES Seat(seat_id)
);





INSERT INTO City VALUES
(1, 'Bangalore'),
(2, 'Mysore'),
(3, 'Mangalore'),
(4, 'Hyderabad'),
(5, 'Chennai');


INSERT INTO User VALUES
(1, 'Nikhil', 'nikhil@gmail.com'),
(2, 'Rahul', 'rahul@gmail.com'),
(3, 'Ananya', 'ananya@gmail.com'),
(4, 'Priya', 'priya@gmail.com'),
(5, 'Arjun', 'arjun@gmail.com');


INSERT INTO Theatre VALUES
(1, 'PVR Orion', 1),
(2, 'INOX Forum', 1),
(3, 'Cinepolis Mysore', 2),
(4, 'Miraj Mangalore', 3),
(5, 'AMB Cinemas', 4);


INSERT INTO Screen VALUES
(1, 1, 'Screen 1'),
(2, 1, 'Screen 2'),
(3, 2, 'Screen 1'),
(4, 3, 'Screen 1'),
(5, 5, 'Screen 1');


INSERT INTO Movie VALUES
(1, 'Kantara'),
(2, 'KGF'),
(3, 'RRR'),
(4, 'Pushpa'),
(5, 'Leo');


INSERT INTO Genre VALUES
(1, 'Action'),
(2, 'Drama'),
(3, 'Thriller'),
(4, 'Comedy'),
(5, 'Romance');


INSERT INTO Movie_Genre VALUES
(1, 1),
(2, 1),
(3, 2),
(4, 3),
(5, 1);


INSERT INTO Seat VALUES
(1, 1, 'A1', 'Gold'),
(2, 1, 'A2', 'Gold'),
(3, 2, 'B1', 'Silver'),
(4, 3, 'C1', 'Gold'),
(5, 4, 'D1', 'Silver');


INSERT INTO Show VALUES
(1, 1, 1, '2026-05-01 10:00'),
(2, 2, 2, '2026-05-01 14:00'),
(3, 3, 3, '2026-05-02 18:00'),
(4, 4, 4, '2026-05-03 20:00'),
(5, 5, 5, '2026-05-04 22:00');


INSERT INTO Show_Pricing VALUES
(1, 1, 'Gold', 250),
(2, 2, 'Gold', 300),
(3, 3, 'Silver', 200),
(4, 4, 'Gold', 280),
(5, 5, 'Silver', 220);


INSERT INTO Booking VALUES
(1, 1, '2026-05-01 09:30', 'Paid'),
(2, 2, '2026-05-01 13:30', 'Pending'),
(3, 3, '2026-05-02 17:30', 'Paid'),
(4, 4, '2026-05-03 19:30', 'Failed'),
(5, 5, '2026-05-04 21:30', 'Paid');


INSERT INTO Booking_User_Seats VALUES
(1, 1, 1),
(2, 2, 2),
(3, 3, 3),
(4, 4, 4),
(5, 5, 5);