-- DFW desi events, research run 2026-12-01 (READY rows from marketing/events-to-seed.csv).
--
-- Every row was checked on the organiser's own page or its Sulekha/Eventbrite
-- listing on Dec 1. Two are within a week: the Tamil Sangam carol service
-- (Sat Dec 5) and the first Nada Nritya Seva Sunday (Dec 6).
--
-- NOT INCLUDED: Jubin Nautiyal (Garland, cancelled), Kinjal Dave (cancelled),
-- mainstream NYE parties that Sulekha cross-lists, a tutoring open house, an
-- online singles mixer, and Radha Krishna Temple New Year's Eve (no 2027 page yet).
--
-- ticket_price_cents stays null: a value renders a Buy Tickets button and
-- these are sold or run by the organisers, not by us.

with author as (
  select id from auth.users where lower(email) = 'laxqee@gmail.com' limit 1
),
seed(title, description, city, venue, event_date) as (
  values
  (
    'Christmas Carol Service and Celebration 2026',
    'An evening of Christmas carols and celebration hosted by the North Texas Tamil Sangam, starting at 6 PM.' || chr(10) || chr(10) ||
    'Organised by the North Texas Tamil Sangam: https://northtexastamil.org/' || chr(10) ||
    'Community listing · info@desizoom.com to claim or correct.',
    'Dallas, TX',
    'Love of Christ CSI Church, 7700 Spring Valley Rd, Dallas, TX 75254',
    timestamptz '2026-12-05 18:00:00 America/Chicago'
  ),
  (
    'Nada Nritya Seva: Student Music and Dance (Dec 6)',
    'Local music and dance schools perform in the temple Yagashala, 2 to 5 PM. Part of the temple''s fall series; the last session is Sunday Dec 13. No ticket is listed.' || chr(10) || chr(10) ||
    'Hosted by Karya Siddhi Hanuman Temple: https://dallashanuman.org/cultural-programs' || chr(10) ||
    'Community listing · info@desizoom.com to claim or correct.',
    'Frisco, TX',
    'Karya Siddhi Hanuman Temple, 12030 Independence Pkwy, Frisco, TX 75035',
    timestamptz '2026-12-06 14:00:00 America/Chicago'
  ),
  (
    'JĀTI: Free Film Screening and Q&A',
    'A screening of JĀTI, a short film by Texas filmmaker Sarthwik Bollu, followed by a Q&A with the director, cast and crew. Live music and South Indian snacks. Doors 5:30 PM, ends around 8:30 PM. Free with RSVP on Eventbrite, which shows it as almost full. Free parking.' || chr(10) || chr(10) ||
    'Presented by Artstillery: https://www.eventbrite.com/e/jati-free-film-screening-qa-with-the-director-and-cast-tickets-2004827251277' || chr(10) ||
    'Community listing · info@desizoom.com to claim or correct.',
    'Dallas, TX',
    '723 Open Space, 723 Fort Worth Ave, Dallas, TX 75208',
    timestamptz '2026-12-12 17:30:00 America/Chicago'
  ),
  (
    'Abby V and Band Live in Dallas',
    'Singer Abby V, known for the Kantara soundtrack, performs live with his band from 6 PM.' || chr(10) || chr(10) ||
    'Organised by the North Texas Tamil Sangam, which has ticket details: https://northtexastamil.org/' || chr(10) ||
    'Community listing · info@desizoom.com to claim or correct.',
    'Dallas, TX',
    'Unity of Dallas, 6525 Forest Ln, Dallas, TX 75230',
    timestamptz '2026-12-13 18:00:00 America/Chicago'
  ),
  (
    'Nada Nritya Seva: Student Music and Dance (Dec 13)',
    'The final Sunday of the temple''s fall series: local music and dance schools perform in the Yagashala, 2 to 5 PM. No ticket is listed.' || chr(10) || chr(10) ||
    'Hosted by Karya Siddhi Hanuman Temple: https://dallashanuman.org/cultural-programs' || chr(10) ||
    'Community listing · info@desizoom.com to claim or correct.',
    'Frisco, TX',
    'Karya Siddhi Hanuman Temple, 12030 Independence Pkwy, Frisco, TX 75035',
    timestamptz '2026-12-13 14:00:00 America/Chicago'
  ),
  (
    'Bhagavad Gita Jayanti at Radha Krishna Temple',
    'The main day of the temple''s Gita Jayanti week: a special satsang and Maha Prasad from 10:30 AM, then a kids and youth show from 4 PM. Earlier in the week: Gita Amrutham recitation and quiz (Sat Dec 12, 2 PM), a family workshop (Dec 12, 5 PM), bhajan sandhya (Fri Dec 18, 6 PM) and Gita parayanam with diya lighting (Sat Dec 19, 9:30 AM). Free; some programs ask you to sign up.' || chr(10) || chr(10) ||
    'Hosted by Radha Krishna Temple of Dallas: https://www.radhakrishnatemple.net/gita-jayanti' || chr(10) ||
    'Community listing · info@desizoom.com to claim or correct.',
    'Allen, TX',
    'Radha Krishna Temple of Dallas, 1450 N Watters Rd, Allen, TX 75013',
    timestamptz '2026-12-20 10:30:00 America/Chicago'
  ),
  (
    'Weekend Retreat for Working Professionals',
    'A meditation weekend for working professionals at the Tapasya Dham retreat, starting Friday at 5 PM. Cost is not listed; register through the organiser.' || chr(10) || chr(10) ||
    'Organised by the Brahma Kumaris Meditation Center: https://events.sulekha.com/weekend-retreat-for-working-professionals_event-in_pilot-point-tx_402692' || chr(10) ||
    'Community listing · info@desizoom.com to claim or correct.',
    'Pilot Point, TX',
    'Tapasya Dham Retreat Place, 14135 Friendship Rd, Pilot Point, TX 76258',
    timestamptz '2027-01-08 17:00:00 America/Chicago'
  ),
  (
    'Imran Khan Live at Rayleigh Underground',
    'Imran Khan, the voice behind Amplifier, Satisfya and Bewafa, plays Dallas on his first US tour. Show from 9 PM, about five hours with a Bollywood party. 21 and over. Tickets $50 to $2,500 (general admission, fan pit, VIP tables). The listing says no parking at the venue.' || chr(10) || chr(10) ||
    'Presented by Tamasha Nights. Tickets on Sulekha: https://events.sulekha.com/imran-khan-live-in-dallas-at-rayleigh-underground_event-in_irving-tx_403018' || chr(10) ||
    'Community listing · info@desizoom.com to claim or correct.',
    'Irving, TX',
    'Rayleigh Underground, 316 W Las Colinas Blvd, Irving, TX 75039',
    timestamptz '2027-01-23 21:00:00 America/Chicago'
  ),
  (
    'Sri Bhadrachala Ramadasu Jayanthi 2027',
    'The temple''s annual celebration of the saint composer Bhadrachala Ramadasu, 3 to 5 PM in the main hall. Participation is open to all; register on the temple site by Jan 17.' || chr(10) || chr(10) ||
    'Hosted by Karya Siddhi Hanuman Temple: https://dallashanuman.org/cultural-programs' || chr(10) ||
    'Community listing · info@desizoom.com to claim or correct.',
    'Frisco, TX',
    'Karya Siddhi Hanuman Temple, 12030 Independence Pkwy, Frisco, TX 75035',
    timestamptz '2027-01-31 15:00:00 America/Chicago'
  )
)
insert into public.posts
  (user_id, type, title, description, city, venue, event_date, ticket_price_cents, is_active)
select a.id, 'event', s.title, s.description, s.city, s.venue, s.event_date, null::integer, true
from seed s cross join author a
where not exists (
  select 1 from public.posts p
  where p.title = s.title and p.event_date = s.event_date
);

-- select title, city, event_date at time zone 'America/Chicago' as local_time
-- from posts where type='event' and is_active order by event_date;
