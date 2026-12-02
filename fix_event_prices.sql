-- Stop telling people a $50 concert is free.
--
-- Seeded community listings leave ticket_price_cents null, because the
-- organiser sells the tickets, not DesiZoom. The Events page read "no
-- ticket sold here" as "Free" and badged every listing that way — so the
-- Imran Khan show at $50 to $2,500 appeared as a free event.
--
-- posts.price is a free-text field that already exists. Setting it makes
-- the badge show the organiser's real range instead. Events.tsx now
-- prefers price over the Free badge.
--
-- Leave price null on events that genuinely are free (temple programs,
-- the film screening) — those should keep the Free badge, because they
-- are free.

update public.posts set price = '$50–$2,500'
where title = 'Imran Khan Live at Rayleigh Underground';

-- Ticket price not published by the organiser. "Tickets" is honest:
-- it says there is a charge without inventing a number.
update public.posts set price = 'Tickets'
where title in (
  'Abby V and Band Live in Dallas',
  'Christmas Carol Service and Celebration 2026',
  'Weekend Retreat for Working Professionals'
);

-- Check: anything still badged Free should actually be free.
--   select title, price, ticket_price_cents
--   from posts where type = 'event' and is_active order by event_date;
