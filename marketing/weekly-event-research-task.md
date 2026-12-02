# Weekly event research — scheduled task

Create this from the **Scheduled** section in the Claude sidebar.

- **Name:** DesiZoom weekly event research
- **Schedule:** Thursdays at 6:00 PM (weekly). Thursday so the list is in
  hand before the weekend, when most community events run and when
  promoters are pushing them.
- **Prompt:** everything below the line, pasted as-is.

It produces two files in `marketing/` each week. Nothing is written to the
database — review the CSV, delete anything wrong, then run the SQL
yourself.

---

Weekly event research for DesiZoom (desizoom.com), a desi-community marketplace for the Dallas–Fort Worth area, built by Shreyan Jamalpur. Project folder: C:\Users\ushaj\Downloads\DesiZoomClaude\DesiZoom-React4\DesiZoom-React

GOAL
Find desi/Indian community events happening in the DFW metro over roughly the next 6 weeks, and leave behind (a) a review sheet and (b) ready-to-run SQL. Do NOT change the database — you have no credentials and must not try. The human reviews and runs the SQL himself.

WHY THE HUMAN REVIEW MATTERS
On the first research pass, search results showed a Jubin Nautiyal concert at Curtis Culwell Center as live; the organiser had in fact cancelled it and was refunding. Posting that would have sent people to Garland for nothing. Never mark an event ready unless you have opened its own page and seen it is still on.

WHERE TO LOOK (in this order)
1. events.sulekha.com — the single best source. Promoter-run desi events in DFW live here and appear on no API. Load https://events.sulekha.com/indian-events-dallas-fortworth-area in the browser (Claude in Chrome tools, or the built-in browser). Sulekha personalises by location, so prefer the browser over plain fetching. Extract event links, then open the individual pages for date, time, venue, organiser and ticket range.
2. Temple and association sites: Radha Krishna Temple of Dallas (radhakrishnatemple.net, Allen), DFW Hindu Temple (dfwhindutemple.org, Irving), BAPS Shri Swaminarayan Mandir (Irving), Karya Siddhi Hanuman Temple (dallashanuman.org, Frisco), ISKCON Dallas, Chinmaya Mission, DFW Gujarati Samaj (friscodiwali.org), North Texas Tamil Sangam (northtexastamil.org), TANTEX, ATA, India Association of North Texas (iant.org).
3. Eventbrite's Dallas Indian events page.
Ticketmaster is already integrated in the app and returns nothing for desi DFW — skip it.

SEASONAL NOTE
Check what is coming. Sankranti and Pongal in mid-January are the biggest weekend of the year for DFW's Telugu and Tamil communities and get announced in December. Also watch for Karthigai Deepam, New Year's Eve desi parties, Republic Day, Saraswati Puja and Holi.

OUTPUT 1 — review sheet
Overwrite marketing/events-to-seed.csv with columns:
review_status,title,date,start_time,venue,city,organiser,entry,source_url,confidence,notes
- review_status: READY (you opened the organiser's or Sulekha's own page and confirmed it), VERIFY (found but unconfirmed), or SKIP (past, cancelled, or not a public community event).
- Mark anything cancelled or postponed as SKIP and say so in notes.
- Mark invite-only galas VERIFY, not READY — listing a private dinner publicly embarrasses DesiZoom with organisations it wants as partners.

OUTPUT 2 — SQL
Write marketing/seed_events_<YYYY-MM-DD>.sql containing only the READY rows. Follow the exact pattern of the existing seed_events_sulekha_nov2026.sql in the project root. Specifically:
- Wrap in: with author as (select id from auth.users where lower(email) = 'laxqee@gmail.com' limit 1)
- Use a seed(...) VALUES CTE cross joined to author.
- Guard with: where not exists (select 1 from public.posts p where p.title = s.title and p.event_date = s.event_date)
- TIMESTAMPS MUST CARRY AN EXPLICIT ZONE: timestamptz '2026-11-07 16:00:00 America/Chicago'. A bare timestamp is read as UTC and displays six hours early. This bug has already bitten this project once.
- ticket_price_cents is always null::integer — a value there renders a Buy Tickets button, and DesiZoom is not selling these; the organisers are. Put the ticket price in the description text instead. Cast the first row's null explicitly or Postgres infers text for the whole column and the insert fails.
- ALSO set the text column `price`, because a null ticket_price_cents makes the Events page badge the listing "Free". Set price to the organiser's range when published (e.g. '$50–$2,500'), to 'Tickets' when there is a charge but no published price, and leave it null ONLY when the event is genuinely free to attend. A paid concert badged "Free" is the worst error this job can make.
- city must be the venue's real city (e.g. 'Allen, TX'). Post each event ONCE. Events already reach 50–100 miles and the /events page lists the rest of the state by city, so duplicating a listing across cities is unnecessary and looks like spam.
- Every description ends with the organiser credited, a link to their own page, and the line: Community listing · info@desizoom.com to claim or correct.
- Facts only, in your own words. Never copy an organiser's description text, and never reference or embed their flyer image.

FINAL MESSAGE
Report briefly: how many READY, how many VERIFY, anything cancelled you excluded, and the two filenames. Flag anything happening within 7 days as urgent. If /events will be empty soon because nothing new was found, say so plainly.
