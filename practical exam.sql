--create database
create database smart_event_management_sysyem;

use smart_event_management_sysyem

-- create tables
create table venues
(venue_id int primary key,
venue_name varchar(50) not null,
location varchar(100) not null,
capacity int not null);

create table organizers
(organizer_id int primary key,
organizer_name varchar(20) not null,
contact_email varchar(50) not null,
phone_number int(10) not null);

create table events
(event_id int primary key,
event_name varchar(50) not null,
event_date date not null,
venue_id int not null,
foreign key (venue_id) references Venues(venue_id),
organizer_id int not null,
foreign key (organizer_id) references Organizers(organizer_id),
ticket_price
int not null,
total_seats int not null,
available_seats int not null);

create table attendees
(attendee_id int primary key,
name varchar(20) not null,
email varchar(50) not null,
phone_number int(10) not null);

create table tickets
(ticket_id int primary key,
event_id int not null,
foreign key (event_id) references events(event_id),
attendee_id int not null,
foreign key (attendee_id) references attendees(attendee_id),
booking_date date not null,
status varchar(20) not null);

create table payments
(payment_id int primary key,
ticket_id int not null,
foreign key (ticket_id) references tickets(ticket_id),
amount_paid int not null,
payment_status varchar(20) not null,
payment_date date not null);

--insert into tables
-- 1. Venues
INSERT INTO venues VALUES
(1, 'Grand Hall', 'New Delhi', 500),
(2, 'City Convention Center', 'Mumbai', 1000),
(3, 'Open Air Theatre', 'Bangalore', 800);

-- 2. Organizers
INSERT INTO organizers VALUES
(1, 'EventPro', 'eventpro@gmail.com', 9876543210),
(2, 'Star Events', 'starevents@gmail.com', 9876543211),
(3, 'NextGen Org', 'nextgen@gmail.com', 9876543212);

-- 3. Attendees
INSERT INTO attendees VALUES
(1, 'Amit Sharma', 'amit@gmail.com', 9876500001),
(2, 'Riya Mehta', 'riya@gmail.com', 9876500002),
(3, 'Karan Singh', 'karan@gmail.com', 9876500003),
(4, 'Neha Kapoor', 'neha@gmail.com', 9876500004);

-- 4. Events (uses venue_id + organizer_id)
INSERT INTO events VALUES
(1, 'Tech Conference 2025', '2025-09-15', 1, 1, 2000, 500, 480),
(2, 'Music Fest', '2025-10-10', 2, 2, 1500, 1000, 950),
(3, 'Startup Meetup', '2025-09-20', 3, 3, 1000, 800, 790);

-- 5. Tickets (uses event_id + attendee_id)
INSERT INTO tickets VALUES
(1, 1, 1, '2025-08-01', 'Booked'),
(2, 1, 2, '2025-08-02', 'Booked'),
(3, 2, 3, '2025-08-05', 'Booked'),
(4, 3, 4, '2025-08-10', 'Cancelled');

-- 6. Payments (uses ticket_id)
INSERT INTO payments VALUES
(1, 1, 2000, 'Paid', '2025-08-01'),
(2, 2, 2000, 'Paid', '2025-08-02'),
(3, 3, 1500, 'Paid', '2025-08-05'),
(4, 4, 1000, 'Refunded', '2025-08-12');

--query 1 (crud operation)
--venues
INSERT INTO venues VALUES (4, 'Expo Center', 'Chennai', 1200);
SELECT * FROM venues;
UPDATE venues SET capacity = 1300 WHERE venue_id = 4;
DELETE FROM venues WHERE venue_id = 4;
--organizers
INSERT INTO organizers VALUES (4, 'Mega Events', 'megaevents@gmail.com', 9876543213);
SELECT * FROM organizers;
UPDATE organizers SET contact_email = 'mega.events@gmail.com' WHERE organizer_id = 4;
DELETE FROM organizers WHERE organizer_id = 4;
--attendees
INSERT INTO attendees VALUES (5, 'Rahul Verma', 'rahul@gmail.com', 9876500005);
SELECT * FROM attendees;
UPDATE attendees SET phone_number = 9876501111 WHERE attendee_id = 5;
DELETE FROM attendees WHERE attendee_id = 5;
--events
INSERT INTO events VALUES (4, 'Art Exhibition', '2025-11-05', 1, 2, 1200, 300, 295);
SELECT * FROM events;
UPDATE events SET available_seats = 290 WHERE event_id = 4;
DELETE FROM events WHERE event_id = 4;
--tickets
INSERT INTO tickets VALUES (5, 2, 2, '2025-08-15', 'Booked');
SELECT * FROM tickets;
UPDATE tickets SET status = 'Cancelled' WHERE ticket_id = 5;
DELETE FROM tickets WHERE ticket_id = 5;
--payments
INSERT INTO payments VALUES (5, 2, 1500, 'Paid', '2025-08-15');
SELECT * FROM payments;
UPDATE payments SET payment_status = 'Refunded' WHERE payment_id = 5;
DELETE FROM payments WHERE payment_id = 5;

--query 2
--get upcoming events in a specific city
select * from events where venue_id =(select venue_id from venues where location ='Mumbai');
-- find attendees who booked ticket in last 7 days
select * from attendees 
where attendee_id in (select attendee_id from tickets 
where booking_date>='2025-08-10');

--query 3
--events scheduled in october and have more than 50% seats available
select * from events where event_date>='2025-10-01' and available_seats>500;
--list attendees who have booked a ticket or have pending payment
select * from attendees
join tickets t on attendees.attendee_id = t.attendee_id
join payments p on t.ticket_id=p.ticket_id
where t.status='booked' or p.payment_status='paid';

--Query 4
--sort events in ascending order by date
select * from events order by event_date ;
--number of attendee per event
select event_id,count(attendee_id) from tickets group by event_id;
--toatl revenue genrated per event
select e.event_id , sum(amount_paid) as total_revenue from payments
join tickets t on payments.ticket_id=t.ticket_id
join events e on t.event_id=e.event_id
group by event_id;

--Query 5
--total revenue generated from all events
select sum(amount_paid) as total_revenue from payments;
-- find the event with the toatl attendee
select event_name ,count(t.attendee_id) from events e
join tickets t on e.event_id=t.event_id
group by t.event_id;
--avg ticket price across all events
select avg(ticket_price) from events;

--Query 6
--Query 7
--inner join
select * from events
join venues v on events.venue_id=v.venue_id;
--left join
select * from attendees a
left join tickets t on a.attendee_id=t.attendee_id
left join payments p on t.ticket_id=p.ticket_id
where t.status='booked' and p.payment_status='unpaid';
--right join
select * from events
right join tickets t on events.event_id = t.event_id
where t.attendee_id='null';
--full outer join
select * from attendees a
left join tickets t on a.attendee_id=t.attendee_id
where t.status='Cancelled'
union
select * from attendees a
right join tickets t on a.attendee_id=t.attendee_id
where t.status='Cancelled';

--Query 8
--Query 9
--extract month from event_date
select month(event_date) from events;
--number of days remaining in upcoming event
select datediff(event_date,current_date()) from events;
--format payment date as yyyy-mm--dd hh:mm:ss
select date_format(payment_date , '%Y-%m-%d') from payments;

--Query 10
--convert all organizer name to upper case
select ucase(organizer_name) from organizers;
--remove exata spaces from attendee name using trim()
select trim(name) from attendees;

--Query 11
--rank based on total revenue genrated
select event_name , sum(p.amount_paid),dense_rank()
over(order by sum(p.amount_paid) desc) as rank_
from events e
join tickets t on e.event_id = t.event_id
join payments p on t.ticket_id = p.ticket_id
group by e.event_id;

--Query 12
--payment status
select * , case
when payment_status='^Paid' then 'success'
when payment_status='failed' then 'failed'
when payment_status='Refunded' then 'cancelled'
else 'pending'
end as satuts
from payments;