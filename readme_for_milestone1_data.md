given table

Bookings (

&#x20; booking\_id,

&#x20; user\_name,

&#x20; user\_email,

&#x20; movie\_name,

&#x20; theatre\_name,

&#x20; theatre\_location,

&#x20; show\_time,

&#x20; seat\_numbers,

&#x20; total\_price,

&#x20; payment\_status

)



#### A1 and A2



violation of 1NF by seat\_number -here when a user books a for a movie he can book multiple seats for him and his family. hence 1NF is violated,so it becomes

Bookings(

&#x20; booking\_id, this is primary key

&#x20; user\_name,

&#x20; user\_email,

&#x20; movie\_name,

&#x20; theatre\_name,

&#x20; theatre\_location,

&#x20; show\_time,

&#x20; total\_price,

&#x20; payment\_status

)



Booking\_Seats(

&#x20; booking\_id, this is foreign key

&#x20; seat\_number

)

theatre name and theatre\_location is partial dependent on booking\_id , userid - this violates 2 NF. so it should be separate

user name and user email should be stored in userID. not booking\_id -2Nf violation

make a movie, theatre ,booking ,seat number ,user into separate creates table

User(

&#x20; user\_id,- primary key

&#x20; user\_name,

&#x20; user\_email

)



Movie(

&#x20; movie\_id,-primary key

&#x20; movie\_name

)



Theatre(

&#x20; theatre\_id,-primary key

&#x20; theatre\_name,

&#x20; theatre\_location

)



Bookings(

&#x20; booking\_id,primary key

&#x20; user\_id,-foreign key

&#x20; movie\_id,-foreign key

&#x20; theatre\_id, foreign key

&#x20; show\_time,

&#x20; total\_price,

&#x20; payment\_status

)



Booking\_Seats(

&#x20; booking\_id,

&#x20; seat\_number

)

violation of 3NF happens above as when in bookings as show\_time  is depended on the theater name and movie name .we are making a new show table instead of writing in booking itself.



User(

&#x20; user\_id,primary key

&#x20; user\_name,

&#x20; user\_email

)



Movie(

&#x20; movie\_id,-primary key

&#x20; movie\_name

)



Theatre(

&#x20; theatre\_id, -primary key

&#x20; theatre\_name,

&#x20; theatre\_location

)



Show(

&#x20; show\_id, primary key

&#x20; movie\_id, -foreign key

&#x20; theatre\_id,-foreign key

&#x20; show\_time

)



Bookings(

&#x20; booking\_id,

&#x20; user\_id,--foreign key

&#x20; show\_id, --foreign key

&#x20; total\_price,

&#x20; payment\_status

)



Booking\_Seats(

&#x20; booking\_id,--foreign key

&#x20; seat\_number

)







#### A3



* ###### A user  can book tickets many times.
* ###### A booking is linked to one show\_id.
* ###### No two shows with same movie, theatre, and time.
* ###### A booking can contain multiple seats.
* ###### No repetition across bookings.
* ###### Each booking has a single payment status.
* ###### All seats in a booking assumed to have same price.
* ###### Each booking is uniquely identified.











#### B

###### B1. Requirement Clarification



&#x20;  To confirm whether each theatre can have multiple screens and whether each screen has its own independent seat layout. The pricing model also needs clarification, specifically whether pricing depends only on seat type or also varies by show timing such as morning or evening shows.



Another important question is how seat availability should be managed—whether it is tracked per show or globally per screen. It should also be clarified whether a user account is mandatory for booking tickets or if guest bookings are allowed. Additionally, the system should confirm if payment details such as transaction ID, payment method, and timestamp need to be stored.



It is also necessary to understand whether a booking can be cancelled or modified after creation, and whether refunds need to be handled. Since the system operates across multiple cities, it should be clarified if theatres can share the same name in different locations. Finally, since movies can have multiple attributes like language and genre, it must be confirmed whether a movie can belong to multiple genres simultaneously.





##### 

##### B2. Database Design and B3. Normalization

##### 

The database schema is designed by separating different entities such as users, movies, theatres, screens, shows, bookings, and seats to avoid redundancy and ensure scalability.

###### 

###### CREATE TABLE City (

###### &#x20;   city\_id INTEGER PRIMARY KEY,

###### &#x20;   city\_name TEXT NOT NULL

###### );

###### 

###### CREATE TABLE User (

###### &#x20;   user\_id INTEGER PRIMARY KEY,

###### &#x20;   user\_name TEXT NOT NULL,

###### &#x20;   user\_email TEXT UNIQUE NOT NULL

###### );

###### 

###### 

###### CREATE TABLE Theatre (

###### &#x20;   theatre\_id INTEGER PRIMARY KEY,

###### &#x20;   theatre\_name TEXT NOT NULL,

###### &#x20;   city\_id INTEGER,

###### &#x20;   FOREIGN KEY (city\_id) REFERENCES City(city\_id)

###### );

###### 

###### 

###### CREATE TABLE Screen (

###### &#x20;   screen\_id INTEGER PRIMARY KEY,

###### &#x20;   theatre\_id INTEGER,

###### &#x20;   screen\_name TEXT,

###### &#x20;   FOREIGN KEY (theatre\_id) REFERENCES Theatre(theatre\_id)

###### );

###### 

###### 

###### CREATE TABLE Movie (

###### &#x20;   movie\_id INTEGER PRIMARY KEY,

###### &#x20;   movie\_name TEXT NOT NULL

###### );

###### 

###### 

###### CREATE TABLE Genre (

###### &#x20;   genre\_id INTEGER PRIMARY KEY,

###### &#x20;   genre\_name TEXT NOT NULL

###### );

###### 

###### 

###### CREATE TABLE Movie\_Genre (

###### &#x20;   movie\_id INTEGER,

###### &#x20;   genre\_id INTEGER,

###### &#x20;   PRIMARY KEY (movie\_id, genre\_id),

###### &#x20;   FOREIGN KEY (movie\_id) REFERENCES Movie(movie\_id),

###### &#x20;   FOREIGN KEY (genre\_id) REFERENCES Genre(genre\_id)

###### );

###### 

###### 

###### CREATE TABLE Seat (

###### &#x20;   seat\_id INTEGER PRIMARY KEY,

###### &#x20;   screen\_id INTEGER,

###### &#x20;   seat\_number TEXT,

###### &#x20;   seat\_type TEXT,

###### &#x20;   UNIQUE(screen\_id, seat\_number),

###### &#x20;   FOREIGN KEY (screen\_id) REFERENCES Screen(screen\_id)

###### );

###### 

###### 

###### CREATE TABLE Show (

###### &#x20;   show\_id INTEGER PRIMARY KEY,

###### &#x20;   movie\_id INTEGER,

###### &#x20;   screen\_id INTEGER,

###### &#x20;   show\_time DATETIME,

###### &#x20;   UNIQUE(movie\_id, screen\_id, show\_time),

###### &#x20;   FOREIGN KEY (movie\_id) REFERENCES Movie(movie\_id),

###### &#x20;   FOREIGN KEY (screen\_id) REFERENCES Screen(screen\_id)

###### );

###### 

###### 

###### CREATE TABLE Show\_Pricing (

###### &#x20;   pricing\_id INTEGER PRIMARY KEY,

###### &#x20;   show\_id INTEGER,

###### &#x20;   seat\_type TEXT,

###### &#x20;   price REAL,

###### &#x20;   FOREIGN KEY (show\_id) REFERENCES Show(show\_id)

###### );

###### 

###### 

###### CREATE TABLE Booking (

###### &#x20;   booking\_id INTEGER PRIMARY KEY,

###### &#x20;   show\_id INTEGER,

###### &#x20;   booking\_time DATETIME DEFAULT CURRENT\_TIMESTAMP,

###### &#x20;   payment\_status TEXT,

###### &#x20;   FOREIGN KEY (show\_id) REFERENCES Show(show\_id)

###### );

###### 

###### 

###### CREATE TABLE Booking\_User\_Seats (

###### &#x20;   booking\_id INTEGER,

###### &#x20;   user\_id INTEGER,

###### &#x20;   seat\_id INTEGER,

###### &#x20;   PRIMARY KEY (booking\_id, user\_id, seat\_id),

###### &#x20;   FOREIGN KEY (booking\_id) REFERENCES Booking(booking\_id),

###### &#x20;   FOREIGN KEY (user\_id) REFERENCES User(user\_id),

###### &#x20;   FOREIGN KEY (seat\_id) REFERENCES Seat(seat\_id)

###### );

##### 

##### 



The schema is normalized up to Third Normal Form (3NF). Each table represents a single entity, and all attributes depend only on the primary key. There are no repeating groups, ensuring compliance with First Normal Form (1NF). Partial dependencies are eliminated by separating composite relationships into different tables, satisfying Second Normal Form (2NF). Transitive dependencies are also removed, as non-key attributes do not depend on other non-key attributes, ensuring Third Normal Form (3NF). This structure minimizes redundancy and prevents update, insertion, and deletion anomalies.



The requirement states that a single booking can include multiple users, and each user must be associated with specific seats.



##### 

##### Update During Development

CREATE TABLE Booking\_User\_Seats (

&#x20;   booking\_id INTEGER,

&#x20;   user\_id INTEGER,

&#x20;   seat\_id INTEGER,

&#x20;   PRIMARY KEY (booking\_id, user\_id, seat\_id),

&#x20;   FOREIGN KEY (booking\_id) REFERENCES Booking(booking\_id),

&#x20;   FOREIGN KEY (user\_id) REFERENCES User(user\_id),

&#x20;   FOREIGN KEY (seat\_id) REFERENCES Seat(seat\_id)

);





### c section

###### 

###### 1\. Retrieve all bookings for a given user within a date range

SELECT

&#x20;   b.booking\_id,

&#x20;   m.movie\_name,

&#x20;   t.theatre\_name,

&#x20;   s.show\_time,

&#x20;   GROUP\_CONCAT(se.seat\_number) AS seats\_booked

FROM Booking b

JOIN Booking\_User\_Seats bus ON b.booking\_id = bus.booking\_id

JOIN User u ON bus.user\_id = u.user\_id

JOIN Show s ON b.show\_id = s.show\_id

JOIN Movie m ON s.movie\_id = m.movie\_id

JOIN Screen sc ON s.screen\_id = sc.screen\_id

JOIN Theatre t ON sc.theatre\_id = t.theatre\_id

JOIN Seat se ON bus.seat\_id = se.seat\_id

WHERE u.user\_id = 1

&#x20; AND b.booking\_time BETWEEN '2026-05-01' AND '2026-05-05'

GROUP BY b.booking\_id

ORDER BY b.booking\_time;



###### 2\. Most frequently booked movie with total bookings



SELECT

&#x20;   m.movie\_name,

&#x20;   COUNT(b.booking\_id) AS total\_bookings

FROM Booking b

JOIN Show s ON b.show\_id = s.show\_id

JOIN Movie m ON s.movie\_id = m.movie\_id

GROUP BY m.movie\_id

ORDER BY total\_bookings DESC

LIMIT 1;



###### 3\. Shows with total booked and available seats



SELECT

&#x20;   s.show\_id,

&#x20;   m.movie\_name,

&#x20;   s.show\_time,



&#x20;   COUNT(DISTINCT bus.seat\_id) AS seats\_booked,



&#x20;   (

&#x20;       SELECT COUNT(\*)

&#x20;       FROM Seat se

&#x20;       WHERE se.screen\_id = sc.screen\_id

&#x20;   ) - COUNT(DISTINCT bus.seat\_id) AS seats\_available



FROM Show s

JOIN Movie m ON s.movie\_id = m.movie\_id

JOIN Screen sc ON s.screen\_id = sc.screen\_id

JOIN Theatre t ON sc.theatre\_id = t.theatre\_id



LEFT JOIN Booking b ON b.show\_id = s.show\_id

LEFT JOIN Booking\_User\_Seats bus ON bus.booking\_id = b.booking\_id



WHERE t.theatre\_id = 1

&#x20; AND DATE(s.show\_time) = '2026-05-01'



GROUP BY s.show\_id;





###### 4\. Transaction for Booking Operation



BEGIN TRANSACTION;



\-- Step 1: Check if seats are already booked

SELECT COUNT(\*) AS booked\_count

FROM Booking\_User\_Seats bus

JOIN Booking b ON bus.booking\_id = b.booking\_id

WHERE b.show\_id = 1

&#x20; AND bus.seat\_id IN (1,2,3);



\-- Step 2: Insert booking ONLY if seats are available

INSERT INTO Booking (show\_id, payment\_status)

SELECT 1, 'Pending'

WHERE NOT EXISTS (

&#x20;   SELECT 1

&#x20;   FROM Booking\_User\_Seats bus

&#x20;   JOIN Booking b ON bus.booking\_id = b.booking\_id

&#x20;   WHERE b.show\_id = 1

&#x20;     AND bus.seat\_id IN (1,2,3)

);



\-- Step 3: Insert seat records ONLY if booking was created

INSERT INTO Booking\_User\_Seats (booking\_id, user\_id, seat\_id)

SELECT last\_insert\_rowid(), 1, 1

WHERE changes() > 0

UNION ALL

SELECT last\_insert\_rowid(), 1, 2

WHERE changes() > 0

UNION ALL

SELECT last\_insert\_rowid(), 1, 3

WHERE changes() > 0;



COMMIT;

