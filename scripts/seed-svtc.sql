-- Idempotent seed script for Silicon Valley Triathlon Club (SVTC) on ClubRoster v0.3.1 D1

-- 1. Membership Tiers (with Early Bird sale window + fixed Dec 31, 2027 expiration!)
INSERT INTO member_types (id, slug, name, description, price_cents, billing_interval, fixed_expires_at, available_from, available_until, active, created_at)
VALUES
  ('svtc-tier-early-bird', '2027-early-bird', '2027 Early Bird (Nov 2026 - Dec 2027)', 'Full access to all SVTC coached swim, bike, and run workouts, member Slack channels, club meetings, social events, and sponsor discounts.', 13500, 'year', 1830297599000, 1793520000000, 1801468799000, 1, 1765000000000),
  ('svtc-tier-senior', '2027-early-bird-senior', '2027 Early Bird Senior (60 and Older)', 'Discounted full-access membership for athletes age 60 and older covering Nov 2026 through Dec 2027.', 11500, 'year', 1830297599000, 1793520000000, 1801468799000, 1, 1765000000000),
  ('svtc-tier-trial', 'one-month-trial', 'One Month Trial Membership', 'Try SVTC free for one month with full access to weekly workouts, pace groups, and club community.', 0, 'month', NULL, NULL, NULL, 1, 1765000000000)
ON CONFLICT(slug) DO UPDATE SET
  name = excluded.name,
  description = excluded.description,
  price_cents = excluded.price_cents,
  billing_interval = excluded.billing_interval,
  fixed_expires_at = excluded.fixed_expires_at,
  available_from = excluded.available_from,
  available_until = excluded.available_until,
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

-- 3. Admin, Board Members, Coaches & Beta Test Accounts
INSERT INTO users (id, email, first_name, last_name, phone, role, directory_opt_in, custom_fields, created_at, updated_at)
VALUES
  ('svtc-user-admin', 'william.kelsey@gmail.com', 'Will', 'Kelsey', '', 'admin', 1, '{"usatNumber":"SVTC-ADMIN","emergencyContact":"Board Contact","shirtSize":"M"}', 1765000000000, 1765000000000),
  ('svtc-user-coach', 'coach@svtc-beta.local', 'Josh', 'Hanley', '408-555-0101', 'coach', 1, '{"usatNumber":"310221","emergencyContact":"SVTC Board (408-555-0100)","shirtSize":"L"}', 1765000000000, 1765000000000),
  ('svtc-user-member', 'athlete@svtc-beta.local', 'Kaitlyn', 'Chan', '408-555-0102', 'admin', 1, '{"usatNumber":"310445","emergencyContact":"Alex Chan (408-555-0199)","shirtSize":"S"}', 1765000000000, 1765000000000),
  ('svtc-user-member2', 'bryant@svtc-beta.local', 'Bryant', 'Truong', '408-555-0103', 'member', 1, '{"usatNumber":"310512","emergencyContact":"Sam Truong (408-555-0188)","shirtSize":"M"}', 1765000000000, 1765000000000),
  ('svtc-user-rick', 'president@svtc-beta.local', 'Rick', 'Schwartz', '', 'admin', 1, '{"usatNumber":"201201","emergencyContact":"SVTC Board"}', 1765000000000, 1765000000000),
  ('svtc-user-suzanne', 'vp@svtc-beta.local', 'Suzanne', 'Loftus', '', 'admin', 1, '{"usatNumber":"201102","emergencyContact":"SVTC Board"}', 1765000000000, 1765000000000),
  ('svtc-user-dan', 'treasurer@svtc-beta.local', 'Dan', 'Tuchler', '', 'admin', 1, '{"usatNumber":"202003","emergencyContact":"SVTC Board"}', 1765000000000, 1765000000000),
  ('svtc-user-tatiana', 'sponsorship@svtc-beta.local', 'Tatiana', 'Zander', '', 'member', 1, '{"usatNumber":"202204","emergencyContact":"SVTC Board"}', 1765000000000, 1765000000000),
  ('svtc-user-yumi', 'social@svtc-beta.local', 'Yumi', 'Scotzniovsky', '', 'member', 1, '{"usatNumber":"202305","emergencyContact":"SVTC Board"}', 1765000000000, 1765000000000),
  ('svtc-user-elena', 'volunteer@svtc-beta.local', 'Elena', 'Zennaro', '', 'member', 1, '{"usatNumber":"202506","emergencyContact":"SVTC Board"}', 1765000000000, 1765000000000),
  ('svtc-user-dean', 'comms@svtc-beta.local', 'Dean', 'Liu', '', 'member', 1, '{"usatNumber":"202307","emergencyContact":"SVTC Board"}', 1765000000000, 1765000000000),
  ('svtc-user-jamii', 'accelerate@svtc-beta.local', 'Jamii', 'North', '', 'coach', 1, '{"usatNumber":"COACH-JN","emergencyContact":"SVTC Board"}', 1765000000000, 1765000000000),
  ('svtc-user-veronika', 'ntts@svtc-beta.local', 'Veronika', 'Spalekova', '', 'coach', 1, '{"usatNumber":"COACH-VS","emergencyContact":"SVTC Board"}', 1765000000000, 1765000000000),
  ('svtc-user-expired', 'expired@svtc-beta.local', 'Owen', 'Kim', '408-555-0104', 'member', 0, '{"usatNumber":"310999","emergencyContact":"Mina Kim (408-555-0177)"}', 1765000000000, 1765000000000)
ON CONFLICT(email) DO UPDATE SET
  first_name = excluded.first_name,
  last_name = excluded.last_name,
  role = excluded.role,
  updated_at = excluded.updated_at;

-- 4. Memberships
INSERT INTO memberships (id, user_id, member_type_id, status, starts_at, expires_at, updated_at)
VALUES
  ('svtc-mem-admin', 'svtc-user-admin', 'svtc-tier-early-bird', 'active', 1765000000000, 1830297599000, 1765000000000),
  ('svtc-mem-coach', 'svtc-user-coach', 'svtc-tier-early-bird', 'active', 1765000000000, 1830297599000, 1765000000000),
  ('svtc-mem-member', 'svtc-user-member', 'svtc-tier-early-bird', 'active', 1765000000000, 1830297599000, 1765000000000),
  ('svtc-mem-member2', 'svtc-user-member2', 'svtc-tier-early-bird', 'active', 1765000000000, 1830297599000, 1765000000000),
  ('svtc-mem-rick', 'svtc-user-rick', 'svtc-tier-early-bird', 'active', 1765000000000, 1830297599000, 1765000000000),
  ('svtc-mem-suzanne', 'svtc-user-suzanne', 'svtc-tier-early-bird', 'active', 1765000000000, 1830297599000, 1765000000000),
  ('svtc-mem-dan', 'svtc-user-dan', 'svtc-tier-senior', 'active', 1765000000000, 1830297599000, 1765000000000),
  ('svtc-mem-tatiana', 'svtc-user-tatiana', 'svtc-tier-early-bird', 'active', 1765000000000, 1830297599000, 1765000000000),
  ('svtc-mem-yumi', 'svtc-user-yumi', 'svtc-tier-early-bird', 'active', 1765000000000, 1830297599000, 1765000000000),
  ('svtc-mem-elena', 'svtc-user-elena', 'svtc-tier-early-bird', 'active', 1765000000000, 1830297599000, 1765000000000),
  ('svtc-mem-dean', 'svtc-user-dean', 'svtc-tier-early-bird', 'active', 1765000000000, 1830297599000, 1765000000000),
  ('svtc-mem-jamii', 'svtc-user-jamii', 'svtc-tier-early-bird', 'active', 1765000000000, 1830297599000, 1765000000000),
  ('svtc-mem-veronika', 'svtc-user-veronika', 'svtc-tier-early-bird', 'active', 1765000000000, 1830297599000, 1765000000000),
  ('svtc-mem-expired', 'svtc-user-expired', 'svtc-tier-early-bird', 'expired', 1730000000000, 1760000000000, 1765000000000)
ON CONFLICT(user_id) DO UPDATE SET
  member_type_id = excluded.member_type_id,
  status = excluded.status,
  expires_at = excluded.expires_at,
  updated_at = excluded.updated_at;

-- 5. Waiver Acceptances (so active members show green Waiver Signed on /coach)
INSERT OR IGNORE INTO waiver_acceptances (id, user_id, waiver_version, accepted_at, ip_address)
VALUES
  ('svtc-wav-admin', 'svtc-user-admin', 'svtc-2026-v1', 1765000000000, 'seed'),
  ('svtc-wav-coach', 'svtc-user-coach', 'svtc-2026-v1', 1765000000000, 'seed'),
  ('svtc-wav-member', 'svtc-user-member', 'svtc-2026-v1', 1765000000000, 'seed'),
  ('svtc-wav-member2', 'svtc-user-member2', 'svtc-2026-v1', 1765000000000, 'seed'),
  ('svtc-wav-rick', 'svtc-user-rick', 'svtc-2026-v1', 1765000000000, 'seed'),
  ('svtc-wav-suzanne', 'svtc-user-suzanne', 'svtc-2026-v1', 1765000000000, 'seed'),
  ('svtc-wav-dan', 'svtc-user-dan', 'svtc-2026-v1', 1765000000000, 'seed'),
  ('svtc-wav-tatiana', 'svtc-user-tatiana', 'svtc-2026-v1', 1765000000000, 'seed'),
  ('svtc-wav-yumi', 'svtc-user-yumi', 'svtc-2026-v1', 1765000000000, 'seed'),
  ('svtc-wav-elena', 'svtc-user-elena', 'svtc-2026-v1', 1765000000000, 'seed'),
  ('svtc-wav-dean', 'svtc-user-dean', 'svtc-2026-v1', 1765000000000, 'seed');

-- 6. Custom Club Roles / 2026 Board of Directors & Program Coaches (0005_club_roles)
INSERT INTO club_roles (id, slug, title, description, sort_order, is_public, show_in_contact, created_at)
VALUES
  ('svtc-role-president', 'president', 'President', 'Leads SVTC board strategy, club governance, and community partnerships.', 10, 1, 1, 1765000000000),
  ('svtc-role-vp', 'vice-president', 'Vice President', 'Supports board operations, club initiatives, and code of conduct oversight.', 20, 1, 1, 1765000000000),
  ('svtc-role-secretary', 'secretary', 'Secretary', 'Coordinates monthly board meetings, agendas, and club records.', 30, 1, 1, 1765000000000),
  ('svtc-role-treasurer', 'treasurer', 'Treasurer', 'Manages 501(c)(3) finances, budgets, reimbursements, and nonprofit compliance.', 40, 1, 1, 1765000000000),
  ('svtc-role-coaching', 'coaching-director', 'Coaching Director', 'Coordinates weekly swim, bike, and run workouts and club coaches.', 50, 1, 1, 1765000000000),
  ('svtc-role-membership', 'membership-director', 'Membership Director', 'Welcomes new athletes, manages renewals, and oversees member onboarding.', 60, 1, 1, 1765000000000),
  ('svtc-role-sponsorship', 'sponsorship-director', 'Sponsorship Director', 'Builds partner relationships and manages member gear & race discounts.', 70, 1, 1, 1765000000000),
  ('svtc-role-social', 'social-director', 'Social Director', 'Organizes happy hours, race-weekend gatherings, picnics, and club socials.', 80, 1, 1, 1765000000000),
  ('svtc-role-volunteer', 'volunteer-director', 'Volunteer Director', 'Coordinates race aid stations, club events, and member volunteer recognition.', 90, 1, 1, 1765000000000),
  ('svtc-role-comms', 'communications-director', 'Communications Director', 'Manages club newsletters, website updates, Slack, and social channels.', 100, 1, 1, 1765000000000),
  ('svtc-role-ta-coach', 'team-accelerate-coach', 'Team Accelerate Coach', 'Leads the 12-16 week coached Team Accelerate program and TrainingPeaks plans.', 110, 1, 1, 1765000000000),
  ('svtc-role-ntts-coach', 'ntts-coach', 'New to the Sport (NTTS) Coach', 'Guides first-time triathletes through beginner clinics and their first finish line.', 120, 1, 1, 1765000000000)
ON CONFLICT(slug) DO UPDATE SET
  title = excluded.title,
  description = excluded.description,
  sort_order = excluded.sort_order,
  is_public = excluded.is_public,
  show_in_contact = excluded.show_in_contact;

INSERT OR IGNORE INTO club_role_assignments (id, role_id, user_id, created_at)
VALUES
  ('svtc-ra-pres', 'svtc-role-president', 'svtc-user-rick', 1765000000000),
  ('svtc-ra-vp', 'svtc-role-vp', 'svtc-user-suzanne', 1765000000000),
  ('svtc-ra-sec', 'svtc-role-secretary', 'svtc-user-member2', 1765000000000),
  ('svtc-ra-tres', 'svtc-role-treasurer', 'svtc-user-dan', 1765000000000),
  ('svtc-ra-coach', 'svtc-role-coaching', 'svtc-user-coach', 1765000000000),
  ('svtc-ra-coach2', 'svtc-role-coaching', 'svtc-user-admin', 1765000000000),
  ('svtc-ra-mem', 'svtc-role-membership', 'svtc-user-member', 1765000000000),
  ('svtc-ra-spon', 'svtc-role-sponsorship', 'svtc-user-tatiana', 1765000000000),
  ('svtc-ra-soc', 'svtc-role-social', 'svtc-user-yumi', 1765000000000),
  ('svtc-ra-vol', 'svtc-role-volunteer', 'svtc-user-elena', 1765000000000),
  ('svtc-ra-com', 'svtc-role-comms', 'svtc-user-dean', 1765000000000),
  ('svtc-ra-ta', 'svtc-role-ta-coach', 'svtc-user-jamii', 1765000000000),
  ('svtc-ra-ntts', 'svtc-role-ntts-coach', 'svtc-user-veronika', 1765000000000);

-- 7. Club Site Settings (v0.3.1: dynamic categories, SVTC waiver, custom fields, contact routing, donations)
INSERT INTO club_settings (key, value, updated_at)
VALUES (
  'site',
  '{
    "enableCoachCheckin": true,
    "eventCategories": [
      { "slug": "swim", "label": "Swim", "color": "#0284c7" },
      { "slug": "bike", "label": "Bike", "color": "#d97706" },
      { "slug": "run", "label": "Run", "color": "#059669" },
      { "slug": "clinic", "label": "Clinic", "color": "#7c3aed" },
      { "slug": "program", "label": "NTTS / Accelerate", "color": "#4f46e5" },
      { "slug": "social", "label": "Social", "color": "#db2777" },
      { "slug": "race", "label": "Race", "color": "#dc2626" },
      { "slug": "volunteer", "label": "Volunteer", "color": "#0d9488" },
      { "slug": "board", "label": "Board", "color": "#475569" }
    ],
    "waiverVersion": "svtc-2026-v1",
    "waiverText": "I accept the Silicon Valley Triathlon Club (SVTC) Member Joining Agreement, Code of Conduct, and Liability Waiver (svtc-2026-v1) covering pool swims, open-water swims, group bike rides, track/trail runs, and club events.",
    "customProfileFields": [
      { "key": "usatNumber", "label": "USAT #", "placeholder": "Optional USAT membership number", "required": false },
      { "key": "emergencyContact", "label": "Emergency Contact", "placeholder": "Full name & phone number", "required": true },
      { "key": "shirtSize", "label": "Club Shirt / Kit Size", "placeholder": "XS, S, M, L, XL, 2XL", "required": false },
      { "key": "stravaUrl", "label": "Strava Profile URL", "placeholder": "https://www.strava.com/athletes/...", "required": false }
    ],
    "contactRecipients": [
      { "id": "general", "label": "General Information", "email": "info@svtriclub.org" },
      { "id": "membership", "label": "Membership & Renewals", "email": "membership@svtriclub.org" },
      { "id": "coaching", "label": "Coaching & Workouts", "email": "coaching@svtriclub.org" }
    ],
    "slackWebhooks": [],
    "memberCommunityLinks": {
      "slackEnabled": true,
      "slackInviteUrl": "https://svtriclub.slack.com",
      "stravaEnabled": true,
      "stravaClubUrl": "https://www.strava.com/clubs/svtriclub"
    },
    "emailTheme": {
      "logoUrl": "https://svtc-clubroster.28raining.workers.dev/assets/brand/svtc-logo.png",
      "logoHeightPx": 52,
      "headerBgColor": "#ffffff",
      "headerTextColor": "#0f2942",
      "accentColor": "#0077cc",
      "footerNote": "Silicon Valley Triathlon Club · 501(c)(3) Nonprofit · svtriclub.org"
    },
    "donationsEnabled": true,
    "donationSuggestedAmountsCents": [2500, 5000, 10000, 25000],
    "donationNote": "Silicon Valley Triathlon Club is a 501(c)(3) nonprofit. Your tax-deductible donation helps keep membership affordable, funds beginner clinics, and maintains club race-day canopies and gear.",
    "privacy": {
      "publicShowEventsList": true,
      "publicShowEventTime": false,
      "publicShowEventLocation": false,
      "publicShowEventDescription": true,
      "publicShowEventRoster": false,
      "publicShowAnnouncementTitles": true,
      "publicShowAnnouncementBodies": false
    },
    "pageVisibilityRules": [
      { "path": "/kit.html", "access": "public" }
    ]
  }',
  1765000000000
)
ON CONFLICT(key) DO UPDATE SET
  value = excluded.value,
  updated_at = excluded.updated_at;

-- 8. Default Mailing List Subscriptions for Admin
INSERT OR IGNORE INTO mailing_list_subscriptions (id, mailing_list_id, user_id, subscribed, unsubscribe_token, updated_at)
VALUES
  ('svtc-sub-1', 'svtc-list-general', 'svtc-user-admin', 1, 'unsub-svtc-admin-general', 1765000000000),
  ('svtc-sub-2', 'svtc-list-swim', 'svtc-user-admin', 1, 'unsub-svtc-admin-swim', 1765000000000),
  ('svtc-sub-3', 'svtc-list-bike', 'svtc-user-admin', 1, 'unsub-svtc-admin-bike', 1765000000000),
  ('svtc-sub-4', 'svtc-list-run', 'svtc-user-admin', 1, 'unsub-svtc-admin-run', 1765000000000),
  ('svtc-sub-5', 'svtc-list-programs', 'svtc-user-admin', 1, 'unsub-svtc-admin-programs', 1765000000000);

-- 9. Real Upcoming SVTC Workouts & Events (with series_id and coach workout_notes!)
INSERT INTO events (id, title, description, workout_notes, category, location, starts_at, ends_at, capacity, price_cents, membership_required, coach_id, series_id, created_at)
VALUES
  (
    'svtc-ev-track-1',
    'Track Workout — Crittenden Middle School',
    'Coached Tuesday evening track workout with 3 pace groups (sub-7, 7-9, 9+ min/mi). Warm-up and drills together, followed by 20-25 minutes of intervals.',
    'Warm-up: 10 min easy jog + A-skips, B-skips, high knees, 4x100m strides.
Main Set (3 pace groups):
- Group 1 (<7:00/mi): 6 x 800m @ 5K pace, 200m jog recovery
- Group 2 (7-9/mi): 5 x 600m @ 5K pace, 200m jog recovery
- Group 3 (9+/mi): 6 x 400m @ strong tempo, 200m walk/jog
Cool-down: 8 min easy + stretch.',
    'run',
    'Crittenden Middle School Track, 1701 Rock St, Mountain View, CA',
    1796781600000,
    1796785200000,
    40,
    0,
    1,
    'svtc-user-coach',
    'svtc-series-track',
    1765000000000
  ),
  (
    'svtc-ev-swim-1',
    'Swim Workout — Fremont High School',
    'Weekly coached swim workout with Coach Josh (~2,500 yards adjusted for your level). Meet at the far end of the pool. Required: swimsuit, goggles, cap. Deep end (7+ ft); park in dedicated pool lot.',
    'Warm-up (500 yds): 200 easy free, 4x50 catch-up/fingertip drag, 2x50 kick.
Pre-set (400 yds): 4x100 pull w/ buoy focusing on high-elbow catch (:15 rest).
Main Set (1,400 yds): 2 rounds of (1x300 cruise, 2x150 race pace, 2x50 fast sighting) — scale rounds by lane.
Cool-down: 200 easy choice.',
    'swim',
    'Fremont High School Pool, 1283 Sunnyvale Saratoga Rd, Sunnyvale, CA 94087',
    1796824800000,
    1796828400000,
    24,
    0,
    1,
    'svtc-user-coach',
    'svtc-series-swim',
    1765000000000
  ),
  (
    'svtc-ev-abs-1',
    'Power Abs Class (Google Meet)',
    '30-minute core and stability workout member-led by Kat over Google Meet. Great mid-week strength boost for swim, bike, and run posture.',
    'Bring a mat and water. 3 rounds of 45s work / 15s rest: plank shoulder taps, dead bugs, side planks, glute bridges, hollow holds.',
    'clinic',
    'Google Meet (link posted in SVTC Slack #workouts)',
    1796864400000,
    1796866200000,
    50,
    0,
    1,
    'svtc-user-coach',
    'svtc-series-abs',
    1765000000000
  ),
  (
    'svtc-ev-bike-1',
    '9AM Winter Social Club Ride (9:15 Roll)',
    'Weekly Saturday winter club ride from Lucky''s Los Altos. Pace groups from 13-15 mph up to 19+ mph. Helmets required; no aerobars in groups.',
    'Route: Foothill Expy -> Woodside -> Canada Rd -> Pulgas Water Temple regroup (~34 miles, 1,600 ft).
Roll out gently; coffee stop in Woodside on return. Bring 2 bottles, spare tube, and front/rear lights.',
    'bike',
    'Lucky''s Parking Lot, Foothill Expy & Arboretum Dr, Los Altos, CA',
    1797094800000,
    1797105600000,
    45,
    0,
    1,
    'svtc-user-coach',
    'svtc-series-sat-ride',
    1765000000000
  ),
  (
    'svtc-ev-social-1',
    'SVTC December Happy Hour',
    'Unwind off the bike with fellow SVTC athletes, celebrate 2026 race finishes, and meet our newly elected 2026 Board of Directors.',
    'Drop in anytime after 3:00 PM! First round of appetizers covered by SVTC.',
    'social',
    'Downtown Sunnyvale (exact venue shared with signed-in members)',
    1797116400000,
    1797123600000,
    60,
    0,
    1,
    'svtc-user-admin',
    NULL,
    1765000000000
  ),
  (
    'svtc-ev-ows-1',
    'OWS Cowell''s Beach, Santa Cruz (Water Dogs)',
    'Member-led Sunday ocean swim at Cowell''s Beach. Meet near the showers between O''Neill''s and the Santa Cruz Wharf. Bring a bright swim cap and tow buoy.',
    'Winter water ~50-54F: bring wetsuit, neoprene cap, and tow buoy. Options: Cowell''s buoys (400-750 yds) or Wharf loop (~1,450 yds). Check #member-led-swims on Slack by 6:30 AM for surf updates.',
    'swim',
    'Cowell''s Beach Parking Lot Showers, Santa Cruz, CA',
    1797177600000,
    1797183000000,
    30,
    0,
    1,
    'svtc-user-coach',
    'svtc-series-ows',
    1765000000000
  ),
  (
    'svtc-ev-track-2',
    'Track Workout — Crittenden Middle School',
    'Weekly coached Tuesday track intervals across all three pace groups. All abilities welcome.',
    'Pyramid set: 200m - 400m - 600m - 800m - 600m - 400m - 200m with equal-distance easy jog recoveries.',
    'run',
    'Crittenden Middle School Track, 1701 Rock St, Mountain View, CA',
    1797386400000,
    1797390000000,
    40,
    0,
    1,
    'svtc-user-coach',
    'svtc-series-track',
    1765000000000
  ),
  (
    'svtc-ev-swim-2',
    'Swim Workout — Fremont High School',
    'Coached Wednesday morning tri-specific swim session at Fremont High School Pool (~2,500 yds, scaled by lane).',
    'Aerobic threshold set: 10 x 150m free on steady send-off, descending #1-5 and #6-10.',
    'swim',
    'Fremont High School Pool, 1283 Sunnyvale Saratoga Rd, Sunnyvale, CA 94087',
    1797429600000,
    1797433200000,
    24,
    0,
    1,
    'svtc-user-coach',
    'svtc-series-swim',
    1765000000000
  ),
  (
    'svtc-ev-bike-2',
    '9AM Winter Social Club Ride (9:15 Roll)',
    'Saturday winter group endurance ride departing from Lucky''s Los Altos. RideWithGPS route posted in Slack.',
    'Route: Foothill -> Portola Loop -> Arastradero (~32 miles). No-drop C group led by volunteers.',
    'bike',
    'Lucky''s Parking Lot, Foothill Expy & Arboretum Dr, Los Altos, CA',
    1797699600000,
    1797710400000,
    45,
    0,
    1,
    'svtc-user-coach',
    'svtc-series-sat-ride',
    1765000000000
  ),
  (
    'svtc-ev-board-1',
    'December SVTC Board of Directors Meeting',
    'Monthly SVTC Board meeting (3rd Monday). Open to all SVTC members interested in listening in on 2027 season planning.',
    'Agenda: 2027 Early Bird membership update, NTTS & Team Accelerate kickoff dates, Pactimo Jan store window, and race volunteer calendar.',
    'board',
    'Zoom (meeting link posted in SVTC Slack #general)',
    1797904800000,
    1797908400000,
    40,
    0,
    1,
    'svtc-user-rick',
    'svtc-series-board',
    1765000000000
  ),
  (
    'svtc-ev-clinic-1',
    '2027 NTTS & Team Accelerate Kickoff Clinic',
    'Hands-on preseason clinic led by SVTC coaches covering T1/T2 setup, wetsuit fitting, open water sighting, and 2027 NTTS / Team Accelerate season planning.',
    'Bring your bike, helmet, running shoes, and wetsuit (if you have one). Coaches Jamii, Veronika, and Josh will run rotating transition & sighting stations.',
    'program',
    'Cupertino / Stevens Creek Reservoir (confirmed upon registration)',
    1799514000000,
    1799524800000,
    20,
    2500,
    1,
    'svtc-user-jamii',
    NULL,
    1765000000000
  )
ON CONFLICT(id) DO UPDATE SET
  title = excluded.title,
  description = excluded.description,
  workout_notes = excluded.workout_notes,
  category = excluded.category,
  location = excluded.location,
  starts_at = excluded.starts_at,
  ends_at = excluded.ends_at,
  price_cents = excluded.price_cents,
  series_id = excluded.series_id;

-- 10. Pre-register athletes on Fremont HS Swim so /coach has an active roster immediately
INSERT OR IGNORE INTO event_registrations (id, event_id, user_id, status, payment_status, created_at, updated_at)
VALUES
  ('svtc-reg-1', 'svtc-ev-swim-1', 'svtc-user-admin', 'confirmed', 'free', 1765000000000, 1765000000000),
  ('svtc-reg-2', 'svtc-ev-swim-1', 'svtc-user-member', 'confirmed', 'free', 1765000000000, 1765000000000),
  ('svtc-reg-3', 'svtc-ev-swim-1', 'svtc-user-member2', 'confirmed', 'free', 1765000000000, 1765000000000);

-- 11. SVTC Club Announcements
INSERT INTO announcements (id, subject, body_markdown, body_html, audience_type, mailing_list_id, is_public_archive, sent_by, recipient_count, sent_at, created_at)
VALUES
  (
    'svtc-ann-1',
    '2027 Early Bird Membership Now Open — Plus Free 1-Month Trials!',
    'Hi SVTC Athletes,

**2027 Early Bird Membership** is officially open! Join or renew now to lock in coverage through **December 31, 2027** ($135 standard / $115 Senior 60+).

### Highlights for the New Season
- **Wednesday Fremont HS Pool Swim** at 6:00 AM with Coach Josh
- **Tuesday Track at Crittenden** (3 pace groups)
- **Saturday 9:00 AM Winter Rides** from Lucky''s Los Altos
- **NTTS & Team Accelerate** kickoff coming in January/February

See you out there,
**SVTC Board of Directors**',
    '<p>Hi SVTC Athletes,</p><p><strong>2027 Early Bird Membership</strong> is officially open! Join or renew now to lock in coverage through <strong>December 31, 2027</strong> ($135 standard / $115 Senior 60+).</p><h3>Highlights for the New Season</h3><ul><li><strong>Wednesday Fremont HS Pool Swim</strong> at 6:00 AM with Coach Josh</li><li><strong>Tuesday Track at Crittenden</strong> (3 pace groups)</li><li><strong>Saturday 9:00 AM Winter Rides</strong> from Lucky''s Los Altos</li><li><strong>NTTS &amp; Team Accelerate</strong> kickoff coming in January/February</li></ul><p>See you out there,<br /><strong>SVTC Board of Directors</strong></p>',
    'all_active',
    'svtc-list-general',
    1,
    'svtc-user-admin',
    13,
    1796576400000,
    1796576400000
  ),
  (
    'svtc-ann-2',
    'December Schedule: Fremont HS Swim, Winter Rides & Saturday Happy Hour',
    'Happy December team!

A few quick notes for this week''s workouts:
- **Monday Zoom Yoga** is paused for the holidays and resumes **January 4**.
- **Wednesday 6:00 AM Swim at Fremont HS**: Please remember to park only in the dedicated pool parking lot (1283 Sunnyvale Saratoga Rd).
- **Saturday Happy Hour** kicks off at 3:00 PM after the 9:00 AM Winter Ride!

Check the Calendar page to RSVP in one click.',
    '<p>Happy December team!</p><p>A few quick notes for this week''s workouts:</p><ul><li><strong>Monday Zoom Yoga</strong> is paused for the holidays and resumes <strong>January 4</strong>.</li><li><strong>Wednesday 6:00 AM Swim at Fremont HS</strong>: Please remember to park only in the dedicated pool parking lot (1283 Sunnyvale Saratoga Rd).</li><li><strong>Saturday Happy Hour</strong> kicks off at 3:00 PM after the 9:00 AM Winter Ride!</li></ul><p>Check the Calendar page to RSVP in one click.</p>',
    'all_active',
    'svtc-list-general',
    1,
    'svtc-user-admin',
    13,
    1796598000000,
    1796598000000
  )
ON CONFLICT(id) DO UPDATE SET
  subject = excluded.subject,
  body_markdown = excluded.body_markdown,
  body_html = excluded.body_html;
