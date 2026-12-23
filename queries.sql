
-- Query 1

select
  bookings.id as booking_id,
    users.name as attendee_name,
   events.id as event_id,
  events.title as event_title,
    bookings.tickets_booked,
  bookings.total_price,
bookings.status
from bookings
   inner join users on bookings.attendee_id = users.id
  inner join events on bookings.event_id = events.id
order by bookings.id asc;


-- Query 2

select
  events.id as event_id,
events.title,
events.category
  from events
where not exists (
    select 1
from bookings
  where bookings.event_id = events.id
)
  order by events.id asc;


-- Query 3

select
id as event_id,
title,
available_seats,
  price
from events
    where category = 'tech'
and available_seats >= 1
    and date >= '2027-02-01 09:00:00+06'
order by date asc, id asc;


-- Query 4

select
  events.id as event_id,
events.title,
    count(bookings.id) as confirmed_bookings,
sum(bookings.tickets_booked) as tickets_sold,
     sum(bookings.total_price) as revenue
from events
  inner join bookings on events.id = bookings.event_id
where bookings.status = 'confirmed'
group by events.id, events.title
  having count(bookings.id) > 2
order by revenue desc, event_id asc;
