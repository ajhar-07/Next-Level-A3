# B8A3 · EventHive — Database Design & SQL Queries

**Assignment 3 · PostgreSQL**

## Project Overview

EventHive is a PostgreSQL database project for an event booking platform.

It stores users, events, and bookings, and answers practical questions such as which events have never received a booking, which events are available, and how much revenue popular events have generated.

The project demonstrates relational database design using primary keys, foreign keys, constraints, relationships, and SQL queries.

---

## Design Considerations

- The database has three tables: `users`, `events`, and `bookings`.
- A user can have the role of `attendee` or `organizer`. The default role is `attendee`.
- An organizer can create multiple events, but each event belongs to one organizer.
- Both attendees and organizers can book tickets.
- An organizer can only book events organized by someone else.
- One user can book the same event more than once.
- One event can receive bookings from multiple users.
- The `bookings` table connects users and events and represents their many-to-many relationship.
- Event capacity must be positive, and available seats must stay between zero and total capacity.
- Ticket prices cannot be negative and are stored with two decimal places.
- A confirmed booking reduces available seats by the number of tickets booked.
- Cancelling a booking restores the reserved seats but keeps the booking record in the booking history.
- Cancelled bookings are excluded from ticket sales and revenue reports.
- Each booking stores its total price at the time of booking, so later ticket price changes do not affect previous bookings.
- Passwords are stored as hashes, never as plain text.
- Every table has automatically populated `created_at` and `updated_at` timestamps.
- SQL keywords are written in lowercase, and table aliases are used where appropriate.

---

## Database Tables

### Users Table

Stores the accounts of attendees and organizers.

Attributes:

- `id` (Primary Key, auto-generated)
- `name` (required)
- `email` (Unique, required)
- `password` (required, hashed)
- `role` (attendee or organizer, default attendee)
- `created_at`
- `updated_at`

---

### Events Table

Stores information about events created by organizers.

Attributes:

- `id` (Primary Key, auto-generated)
- `title` (required, not unique because different events can share the same title)
- `description` (required)
- `category` (required)
- `date` (required, date and time)
- `location` (required)
- `total_seats` (greater than zero)
- `available_seats` (between zero and total seats)
- `price` (zero or more, two decimal places)
- `organizer_id` (Foreign Key referencing Users)
- `created_at`
- `updated_at`

---

### Bookings Table

Stores ticket booking information and connects users with events.

Attributes:

- `id` (Primary Key, auto-generated)
- `event_id` (Foreign Key referencing Events)
- `attendee_id` (Foreign Key referencing Users)
- `tickets_booked` (at least one ticket)
- `total_price` (booking total at the time of booking)
- `status` (confirmed or cancelled, default confirmed)
- `created_at`
- `updated_at`

---

## Table Relationships

| Relationship | Forward | Reverse | Meaning |
|---|:---:|:---:|---|
| User → Events | 1:N | N:1 | An organizer can create zero or more events. Each event belongs to one organizer. |
| User → Bookings | 1:N | N:1 | A user can make zero or more bookings. Each booking belongs to one user. |
| Event → Bookings | 1:N | N:1 | An event can receive zero or more bookings. Each booking belongs to one event. |
| Users ↔ Events | M:N | M:N | A user can book many events, and an event can have many users. The bookings table connects them. |

---

## ERD

[EventHive Database ERD](https://drawsql.app/teams/ajhar-fahim/diagrams/eventhive)

---

## queries.sql Explanation

All four required SQL queries are written in the `queries.sql` file in the required order. Each query is labelled with a comment.

---

### Query 1: INNER JOIN

**Requirement:**

Show every booking with the attendee's name and event information, including cancelled bookings, ordered by booking ID.

**Explanation:**

The `bookings` table is joined with the `users` table through `attendee_id` and with the `events` table through `event_id`, using `INNER JOIN`.

The query returns the booking ID, attendee name, event ID, event title, number of tickets booked, total price, and booking status.

Both confirmed and cancelled bookings are included because the query does not filter by status.

The results are ordered by booking ID in ascending order.

---

### Query 2: NOT EXISTS

**Requirement:**

Find events that have never received a booking.

**Explanation:**

For each event, the inner SELECT checks whether any booking exists for that event.

`NOT EXISTS` returns only events for which no matching booking record is found.

An event with only cancelled bookings is not included because it still has booking history.

The results are ordered by event ID in ascending order.

---

### Query 3: WHERE

**Requirement:**

Find available tech events starting on or after 1 February 2027 at 09:00 in Dhaka.

**Explanation:**

The query uses `WHERE` and `AND` to apply three conditions.

- The event category must be `tech`.
- The event must have at least one available seat.
- The event date must be on or after `2027-02-01 09:00:00+06`.

The fixed date is used even when the query is executed on another day.

The results show the event ID, title, available seats, and ticket price.

The events are ordered by start time and then event ID, both in ascending order.

---

### Query 4: GROUP BY and HAVING

**Requirement:**

Find events with more than two confirmed bookings and show their total bookings, tickets sold, and revenue.

**Explanation:**

The `WHERE` clause filters out cancelled bookings before grouping, so only confirmed bookings are included in the report.

`GROUP BY` groups the bookings by event ID and title. Grouping by event ID keeps events with the same title separate.

`COUNT` calculates the number of confirmed bookings, while `SUM` calculates the total tickets sold and total revenue.

`HAVING` filters the grouped results and keeps only events with more than two confirmed bookings.

Finally, the results are ordered by revenue in descending order. If two events have the same revenue, the smaller event ID comes first.

---

## Key Features

- Three-table relational database design.
- Primary keys and foreign keys to maintain relationships.
- Unique, NOT NULL, DEFAULT, and CHECK constraints.
- One-to-many and many-to-many relationships.
- Booking history with confirmed and cancelled statuses.
- Seat availability management.
- Booking price snapshot to preserve historical prices.
- Automatic `created_at` and `updated_at` timestamps.
- Use of `INNER JOIN`, `NOT EXISTS`, `WHERE`, `AND`, `ORDER BY`, `GROUP BY`, `HAVING`, `COUNT`, and `SUM`.
- Four SQL reports tested in PostgreSQL.

---

## Viva Video

**Video submission link:** [https://drive.google.com/file/d/10Yhqnc8C8ZuN_bJBSiRQa9I0CbjQRGl_/view]

The viva video covers all four required questions:

1. Primary Keys
2. Foreign Keys
3. WHERE vs HAVING
4. INNER JOIN vs LEFT JOIN

---

## Conclusion

EventHive demonstrates how a real-world event booking platform can be designed using PostgreSQL.

The project uses relational database concepts, constraints, relationships, and SQL queries to manage users, events, and bookings.

It also demonstrates how booking cancellations, seat availability, and historical ticket prices affect database reports and business operations.