# EventHub: Organizer Module (Member 3)

Web Technologies final term task. EventHub is an event booking system; this repository holds the **Organizer** part.

## Features
- Organizer dashboard (events, pending events, bookings, total sales)
- Create, view, edit and delete events
- Bookings list and sales summary per event
- Form validation in JavaScript and PHP

## Tech stack
PHP, MySQL, HTML, CSS, JavaScript (MVC structure)

## Folder structure
| Folder | Contents |
|---|---|
| `controller/` | `organizerController.php` |
| `model/` | `eventModel.php` |
| `view/` | Dashboard, My Events, Create Event, Bookings pages |
| `css/` | `organizer.css` |
| `js/` | `organizer.js` |
| `database/` | `member3.sql` |

## Note
This module works together with the other members' files, which are not in this repository: `model/db.php`, the login and profile pages, `controller/authController.php`, and the `users` table. Import `database/member3.sql` into `eventhub_db` after the `users` table exists.
