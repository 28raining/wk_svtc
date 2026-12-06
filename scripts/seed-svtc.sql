-- Idempotent seed script for Silicon Valley Triathlon Club (SVTC) on ClubRoster D1

-- 1. Membership Tiers (exact SVTC ClubExpress tiers)
INSERT INTO member_types (id, slug, name, description, price_cents, billing_interval, active, created_at)
VALUES
  ('svtc-tier-early-bird', '2027-early-bird', '2027 Early Bird (Nov 2026 - Dec 2027)', 'Full access to all SVTC coached swim, bike, and run workouts, member Slack channels, club meetings, social events, and sponsor discounts.', 13500, 'year', 1, 1765000000000),
  ('svtc-tier-senior', '2027-early-bird-senior', '2027 Early Bird Senior (60 and Older)', 'Discounted full-access membership for athletes age 60 and older covering Nov 2026 through Dec 2027.', 11500, 'year', 1, 1765000000000),
  ('svtc-tier-trial', 'one-month-trial', 'One Month Trial Membership', 'Try SVTC free for one month with full access to weekly workouts, pace groups, and club community.', 0, 'month', 1, 1765000000000)
ON CONFLICT(slug) DO UPDATE SET
  name = excluded.name,
  description = excluded.description,
  price_cents = excluded.price_cents,
  billing_interval = excluded.billing_interval,
  active = excluded.active;

-- 2. Mailing Lists
INSERT INTO mailing_lists (id, slug, name, description, default_subscribed, created_at)
VALUES
  ('svtc-list-general', 'general', 'SVTC Club Announcements', 'Weekly workout digests, board updates, club meetings, and social events.', 1, 1765000000000),
  ('svtc-list-swim', 'swim', 'Swim & Water Dogs OWS', 'Fremont HS pool swim updates, lane notices, and Santa Cruz open water conditions.', 1, 1765000000000),
  ('svtc-list-bike', 'bike', 'Group Bike Rides & Routes', 'Saturday Lucky''s/Almaden routes, RideWithGPS links, Thursday rides, and Wednesday gravel.', 1, 1765000000000),
  ('svtc-list-run', 'run', 'Tuesday Track & Trail Runs', 'Crittenden track intervals, Rancho San Antonio hill sets, and weekend brick runs.', 1, 1765000000000),
  ('svtc-list-programs', 'programs', 'NTTS & Team Accelerate', 'Beginner clinics, seasonal coaching blocks, and race prep announcements.', 1, 1765000000000)
ON CONFLICT(slug) DO UPDATE SET
  name = excluded.name,
  description = excluded.description;

-- 3. Initial Admin + Beta Test Accounts (Coach, Active Member, Expired Member)
INSERT INTO users (id, email, first_name, last_name, phone, role, directory_opt_in, custom_fields, created_at, updated_at)
VALUES
  ('svtc-user-admin', 'william.kelsey@gmail.com', 'Will', 'Kelsey', '', 'admin', 1, '{"usatNumber":"SVTC-ADMIN","emergencyContact":"Board Contact"}', 1765000000000, 1765000000000),
  ('svtc-user-coach', 'coach@svtc-beta.local', 'Josh', 'Hanley', '408-555-0101', 'coach', 1, '{"usatNumber":"310221","emergencyContact":"SVTC Board (408-555-0100)"}', 1765000000000, 1765000000000),
  ('svtc-user-member', 'athlete@svtc-beta.local', 'Kaitlyn', 'Chan', '408-555-0102', 'member', 1, '{"usatNumber":"310445","emergencyContact":"Alex Chan (408-555-0199)"}', 1765000000000, 1765000000000),
  ('svtc-user-member2', 'bryant@svtc-beta.local', 'Bryant', 'Truong', '408-555-0103', 'member', 1, '{"usatNumber":"310512","emergencyContact":"Sam Truong (408-555-0188)"}', 1765000000000, 1765000000000),
  ('svtc-user-expired', 'expired@svtc-beta.local', 'Owen', 'Kim', '408-555-0104', 'member', 0, '{"usatNumber":"310999","emergencyContact":"Mina Kim (408-555-0177)"}', 1765000000000, 1765000000000)
ON CONFLICT(email) DO UPDATE SET
  first_name = excluded.first_name,
  last_name = excluded.last_name,
  role = excluded.role,
  updated_at = excluded.updated_at;

-- 4. Memberships (Active through Dec 31, 2027 = 1830297599000; Expired = 1760000000000)
INSERT INTO memberships (id, user_id, member_type_id, status, starts_at, expires_at, updated_at)
VALUES
  ('svtc-mem-admin', 'svtc-user-admin', 'svtc-tier-early-bird', 'active', 1765000000000, 1830297599000, 1765000000000),
  ('svtc-mem-coach', 'svtc-user-coach', 'svtc-tier-early-bird', 'active', 1765000000000, 1830297599000, 1765000000000),
  ('svtc-mem-member', 'svtc-user-member', 'svtc-tier-early-bird', 'active', 1765000000000, 1830297599000, 1765000000000),
  ('svtc-mem-member2', 'svtc-user-member2', 'svtc-tier-early-bird', 'active', 1765000000000, 1830297599000, 1765000000000),
  ('svtc-mem-expired', 'svtc-user-expired', 'svtc-tier-early-bird', 'expired', 1730000000000, 1760000000000, 1765000000000)
ON CONFLICT(user_id) DO UPDATE SET
  member_type_id = excluded.member_type_id,
  status = excluded.status,
  expires_at = excluded.expires_at,
  updated_at = excluded.updated_at;

-- 5. Default Mailing List Subscriptions for Admin
INSERT OR IGNORE INTO mailing_list_subscriptions (id, mailing_list_id, user_id, subscribed, unsubscribe_token, updated_at)
VALUES
  ('svtc-sub-1', 'svtc-list-general', 'svtc-user-admin', 1, 'unsub-svtc-admin-general', 1765000000000),
  ('svtc-sub-2', 'svtc-list-swim', 'svtc-user-admin', 1, 'unsub-svtc-admin-swim', 1765000000000),
  ('svtc-sub-3', 'svtc-list-bike', 'svtc-user-admin', 1, 'unsub-svtc-admin-bike', 1765000000000),
  ('svtc-sub-4', 'svtc-list-run', 'svtc-user-admin', 1, 'unsub-svtc-admin-run', 1765000000000),
  ('svtc-sub-5', 'svtc-list-programs', 'svtc-user-admin', 1, 'unsub-svtc-admin-programs', 1765000000000);

-- 6. Real Upcoming SVTC Workouts & Events (Dec 2026 - Jan 2027, Pacific Time UTC-8)
INSERT INTO events (id, title, description, category, location, starts_at, ends_at, capacity, price_cents, membership_required, coach_id, created_at)
VALUES
  (
    'svtc-ev-track-1',
    'Track Workout — Crittenden Middle School',
    'Coached Tuesday evening track workout with 3 pace groups (sub-7, 7-9, 9+ min/mi). Warm-up and drills together, followed by 20-25 minutes of intervals. Check Slack for exact set.',
    'run',
    'Crittenden Middle School Track, 1701 Rock St, Mountain View, CA',
    1796781600000,
    1796785200000,
    40,
    0,
    1,
    'svtc-user-coach',
    1765000000000
  ),
  (
    'svtc-ev-swim-1',
    'Swim Workout — Fremont High School',
    'Weekly coached swim workout with Coach Josh (~2,500 yards adjusted for your level). Meet at the far end of the pool. Required: swimsuit, goggles, cap. Deep end (7+ ft); park in dedicated pool lot.',
    'swim',
    'Fremont High School Pool, 1283 Sunnyvale Saratoga Rd, Sunnyvale, CA 94087',
    1796824800000,
    1796828400000,
    24,
    0,
    1,
    'svtc-user-coach',
    1765000000000
  ),
  (
    'svtc-ev-abs-1',
    'Power Abs Class (Google Meet)',
    '30-minute core and stability workout member-led by Kat over Google Meet. Great mid-week strength boost for swim, bike, and run posture.',
    'clinic',
    'Google Meet (link posted in SVTC Slack #workouts)',
    1796864400000,
    1796866200000,
    50,
    0,
    1,
    'svtc-user-coach',
    1765000000000
  ),
  (
    'svtc-ev-bike-1',
    '9AM Winter Social Club Ride (9:15 Roll)',
    'Weekly Saturday winter club ride from Lucky''s Los Altos. Pace groups from 13-15 mph up to 19+ mph. Helmets required; no aerobars in groups.',
    'bike',
    'Lucky''s Parking Lot, Foothill Expy & Arboretum Dr, Los Altos, CA',
    1797094800000,
    1797105600000,
    45,
    0,
    1,
    'svtc-user-coach',
    1765000000000
  ),
  (
    'svtc-ev-social-1',
    'SVTC December Happy Hour',
    'Unwind off the bike with fellow SVTC athletes, celebrate 2026 race finishes, and meet our newly elected 2026 Board of Directors.',
    'social',
    'Downtown Sunnyvale (exact venue shared with signed-in members)',
    1797116400000,
    1797123600000,
    60,
    0,
    1,
    'svtc-user-admin',
    1765000000000
  ),
  (
    'svtc-ev-ows-1',
    'OWS Cowell''s Beach, Santa Cruz (Water Dogs)',
    'Member-led Sunday ocean swim at Cowell''s Beach. Meet near the showers between O''Neill''s and the Santa Cruz Wharf. Bring a bright swim cap and tow buoy. Check Slack #member-led-swims for surf updates.',
    'swim',
    'Cowell''s Beach Parking Lot Showers, Santa Cruz, CA',
    1797177600000,
    1797183000000,
    30,
    0,
    1,
    'svtc-user-coach',
    1765000000000
  ),
  (
    'svtc-ev-track-2',
    'Track Workout — Crittenden Middle School',
    'Weekly coached Tuesday track intervals across all three pace groups. All abilities welcome.',
    'run',
    'Crittenden Middle School Track, 1701 Rock St, Mountain View, CA',
    1797386400000,
    1797390000000,
    40,
    0,
    1,
    'svtc-user-coach',
    1765000000000
  ),
  (
    'svtc-ev-swim-2',
    'Swim Workout — Fremont High School',
    'Coached Wednesday morning tri-specific swim session at Fremont High School Pool (~2,500 yds, scaled by lane).',
    'swim',
    'Fremont High School Pool, 1283 Sunnyvale Saratoga Rd, Sunnyvale, CA 94087',
    1797429600000,
    1797433200000,
    24,
    0,
    1,
    'svtc-user-coach',
    1765000000000
  ),
  (
    'svtc-ev-bike-2',
    '9AM Winter Social Club Ride (9:15 Roll)',
    'Saturday winter group endurance ride departing from Lucky''s Los Altos. RideWithGPS route posted in Slack.',
    'bike',
    'Lucky''s Parking Lot, Foothill Expy & Arboretum Dr, Los Altos, CA',
    1797699600000,
    1797710400000,
    45,
    0,
    1,
    'svtc-user-coach',
    1765000000000
  ),
  (
    'svtc-ev-clinic-1',
    '2027 Transition, Wetsuit & Open Water Prep Clinic',
    'Hands-on paid preseason clinic led by SVTC coaches covering T1/T2 setup, wetsuit fitting, open water sighting, and 2027 NTTS / Team Accelerate season planning.',
    'clinic',
    'Cupertino / Stevens Creek Reservoir (confirmed upon registration)',
    1799514000000,
    1799524800000,
    20,
    2500,
    1,
    'svtc-user-coach',
    1765000000000
  )
ON CONFLICT(id) DO UPDATE SET
  title = excluded.title,
  description = excluded.description,
  location = excluded.location,
  starts_at = excluded.starts_at,
  ends_at = excluded.ends_at,
  price_cents = excluded.price_cents;

-- 7. Pre-register athletes on Fremont HS Swim so /coach has an active roster immediately
INSERT OR IGNORE INTO event_registrations (id, event_id, user_id, status, payment_status, created_at, updated_at)
VALUES
  ('svtc-reg-1', 'svtc-ev-swim-1', 'svtc-user-admin', 'confirmed', 'free', 1765000000000, 1765000000000),
  ('svtc-reg-2', 'svtc-ev-swim-1', 'svtc-user-member', 'confirmed', 'free', 1765000000000, 1765000000000),
  ('svtc-reg-3', 'svtc-ev-swim-1', 'svtc-user-member2', 'confirmed', 'free', 1765000000000, 1765000000000);

-- 8. SVTC Club Announcements
INSERT INTO announcements (id, subject, body_markdown, body_html, audience_type, mailing_list_id, is_public_archive, sent_by, recipient_count, sent_at, created_at)
VALUES
  (
    'svtc-ann-1',
    '2027 Early Bird Membership Now Open — Plus Free 1-Month Trials!',
    'Hi SVTC Athletes,\n\n**2027 Early Bird Membership** is officially open! Join or renew now to lock in coverage through **December 2027** ($135 standard / $115 Senior 60+).\n\n### Highlights for the New Season\n- **Wednesday Fremont HS Pool Swim** at 6:00 AM with Coach Josh\n- **Tuesday Track at Crittenden** (3 pace groups)\n- **Saturday 9:00 AM Winter Rides** from Lucky''s Los Altos\n- **NTTS & Team Accelerate** kickoff coming in February\n\nSee you out there,\n**SVTC Board of Directors**',
    '<p>Hi SVTC Athletes,</p><p><strong>2027 Early Bird Membership</strong> is officially open! Join or renew now to lock in coverage through <strong>December 2027</strong> ($135 standard / $115 Senior 60+).</p><h3>Highlights for the New Season</h3><ul><li><strong>Wednesday Fremont HS Pool Swim</strong> at 6:00 AM with Coach Josh</li><li><strong>Tuesday Track at Crittenden</strong> (3 pace groups)</li><li><strong>Saturday 9:00 AM Winter Rides</strong> from Lucky''s Los Altos</li><li><strong>NTTS &amp; Team Accelerate</strong> kickoff coming in February</li></ul><p>See you out there,<br /><strong>SVTC Board of Directors</strong></p>',
    'all_active',
    'svtc-list-general',
    1,
    'svtc-user-admin',
    4,
    1796576400000,
    1796576400000
  ),
  (
    'svtc-ann-2',
    'December Schedule: Fremont HS Swim, Winter Rides & Saturday Happy Hour',
    'Happy December team!\n\nA few quick notes for this week''s workouts:\n- **Monday Zoom Yoga** is paused for the holidays and resumes **January 4**.\n- **Wednesday 6:00 AM Swim at Fremont HS**: Please remember to park only in the dedicated pool parking lot (1283 Sunnyvale Saratoga Rd).\n- **Saturday Happy Hour** kicks off at 3:00 PM after the 9:00 AM Winter Ride!\n\nCheck the Calendar page to RSVP in one click.',
    '<p>Happy December team!</p><p>A few quick notes for this week''s workouts:</p><ul><li><strong>Monday Zoom Yoga</strong> is paused for the holidays and resumes <strong>January 4</strong>.</li><li><strong>Wednesday 6:00 AM Swim at Fremont HS</strong>: Please remember to park only in the dedicated pool parking lot (1283 Sunnyvale Saratoga Rd).</li><li><strong>Saturday Happy Hour</strong> kicks off at 3:00 PM after the 9:00 AM Winter Ride!</li></ul><p>Check the Calendar page to RSVP in one click.</p>',
    'all_active',
    'svtc-list-general',
    1,
    'svtc-user-admin',
    4,
    1796598000000,
    1796598000000
  )
ON CONFLICT(id) DO UPDATE SET
  subject = excluded.subject,
  body_markdown = excluded.body_markdown,
  body_html = excluded.body_html;
