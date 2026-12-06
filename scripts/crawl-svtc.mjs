#!/usr/bin/env node
/**
 * Mirror public SVTC image and document assets locally into site/assets/
 * so the ported ClubRoster site has zero hotlinks to ClubExpress.
 */
import fs from "node:fs";
import path from "node:path";
import { fileURLToPath } from "node:url";

const __dirname = path.dirname(fileURLToPath(import.meta.url));
const ASSETS_DIR = path.resolve(__dirname, "../site/assets");
const CE_IMG = "https://images.clubexpress.com/325779/graphics";

const ASSETS = [
  // Brand & homepage
  ["brand/svtc-logo.png", `${CE_IMG}/SVTC-Logo-transparent-background-2022-500-width_1734354162.png`],
  ["photos/hero-run.jpg", `${CE_IMG}/Run_2a_292101512.jpg`],
  ["photos/tile-swim.png", `${CE_IMG}/Swim_16b_244722448.png`],
  ["photos/tile-bike.jpg", `${CE_IMG}/Bike_8b_859569812.jpg`],
  ["photos/tile-run.jpg", `${CE_IMG}/Run_8b_359969662.jpg`],
  ["photos/tile-accelerate.jpg", `${CE_IMG}/Coaching_6_241912248.jpg`],
  ["photos/tile-ntts.jpg", `${CE_IMG}/Coaching_7a_198402888.jpg`],
  ["photos/tile-volunteer.jpg", `${CE_IMG}/Volunteer_3_1055985523.jpg`],
  ["photos/banner-community.jpg", `${CE_IMG}/Branding_5a_1476911102.jpg`],

  // Membership page
  ["photos/membership-race.jpg", `${CE_IMG}/Race_1_1172616592.jpg`],
  ["photos/membership-coaching.jpg", `${CE_IMG}/Coaching_1_413641021.jpg`],
  ["photos/membership-social.jpg", `${CE_IMG}/Social_5_2042189048.jpg`],
  ["photos/membership-social-2.png", `${CE_IMG}/Social_1_1641109593.png`],
  ["photos/membership-sponsor.jpg", `${CE_IMG}/Sponsor_1_1397199003.jpg`],
  ["photos/membership-branding.jpg", `${CE_IMG}/Branding_7_1286853955.jpg`],

  // Swim / Bike / Run
  ["photos/swim-1.jpg", `${CE_IMG}/Swim_7a_1119384771.jpg`],
  ["photos/swim-2.png", `${CE_IMG}/Swim_9_377275411.png`],
  ["photos/swim-3.jpg", `${CE_IMG}/Swim_3_10596797.jpg`],
  ["photos/bike-1.jpg", `${CE_IMG}/Bike_9a_101333894.jpg`],
  ["photos/bike-2.jpg", `${CE_IMG}/Bike_1_1188764165.jpg`],
  ["photos/bike-3.jpg", `${CE_IMG}/Bike_11a_191118527.jpg`],
  ["photos/bike-4.jpg", `${CE_IMG}/Bike_10a_996424693.jpg`],
  ["photos/run-1.jpg", `${CE_IMG}/Run_1a_79918873.jpg`],
  ["photos/run-2.jpg", `${CE_IMG}/Run_7a_1182590907.jpg`],
  ["photos/run-3.jpg", `${CE_IMG}/Run_5_766340596.jpg`],

  // Programs
  ["photos/ntts-1.jpg", `${CE_IMG}/Coaching_3a_176190008.jpg`],
  ["photos/ntts-2.jpg", `${CE_IMG}/Coaching_2_1463070518.jpg`],
  ["photos/ntts-3.jpg", `${CE_IMG}/Coaching_4_1920718774.jpg`],
  ["photos/accelerate-1.jpg", `${CE_IMG}/Coaching_5a_578756248.jpg`],
  ["photos/accelerate-2.jpg", `${CE_IMG}/Run_6_48116204.jpg`],
  ["photos/accelerate-3.jpg", `${CE_IMG}/Swim_5_213784856.jpg`],

  // About / Donate
  ["photos/core-values.jpg", `${CE_IMG}/Branding_6a_89520857.jpg`],
  ["photos/conduct-1.jpg", `${CE_IMG}/Bike_5a_783003377.jpg`],
  ["photos/conduct-2.jpg", `${CE_IMG}/Branding_10a_1703130098.jpg`],
  ["photos/donate.jpg", `${CE_IMG}/BM1_Runner_Rider_Venkat__2115100351.jpg`],

  // Water Dogs OWS
  ["photos/ows-1.jpg", `${CE_IMG}/Swim_OWS_6_1059523930.JPG`],
  ["photos/ows-2.jpg", `${CE_IMG}/Swim_OWS_1_449812855.JPG`],
  ["photos/ows-3.jpg", `${CE_IMG}/Swim_OWS_4_256260738.JPG`],
  ["photos/ows-4.jpg", `${CE_IMG}/Swim_OWS_2_1488963459.JPG`],
  ["photos/cowell-parking-map.png", `${CE_IMG}/Cowell_Beach_Parking_Logistics_1394350124.png`],

  // Board of Directors (2026 — 10 headshots)
  ["people/rick-schwartz.jpg", `${CE_IMG}/Rick_Schwartz_448996168.jpg`],
  ["people/suzanne-loftus.jpg", `${CE_IMG}/Suzanne_Loftus_1406888866.jpg`],
  ["people/bryant-truong.jpg", `${CE_IMG}/Bryant_Truong_1167193830.jpg`],
  ["people/dan-tuchler.jpg", `${CE_IMG}/Dan_Tuchler_822277429.jpg`],
  ["people/josh-hanley.jpg", `${CE_IMG}/Josh_Hanley_190287409.jpg`],
  ["people/tatiana-zander.jpg", `${CE_IMG}/Tatiana_Zander_2116737761.jpg`],
  ["people/yumi-scotzniovsky.jpg", `${CE_IMG}/Yumi_Scotzniovsky_1883353526.jpg`],
  ["people/kaitlyn-chan.jpg", `${CE_IMG}/Kaitlyn_Chan_1394652979.jpg`],
  ["people/elena-zennaro.jpg", `${CE_IMG}/Elena_Zennaro_667344880.jpg`],
  ["people/dean-liu.jpg", `${CE_IMG}/Dean_Liu_1582547909.jpg`],

  // Coaches (4 portraits)
  ["people/jamii-north.jpg", `${CE_IMG}/jamii_north_SQ_1482226899.jpg`],
  ["people/veronika-spalekova.jpg", `${CE_IMG}/Veronika_Spalekova_SQ_579613081.jpg`],
  ["people/alex-kang.jpg", `${CE_IMG}/Alex_Kang_SQ_2042195255.jpg`],
  ["people/ron-moe.jpg", `${CE_IMG}/Ron_Moe_SQ_1223182781.jpg`],

  // Sponsors (11)
  ["sponsors/competitive-edge.png", `${CE_IMG}/Competitive-Edge-Logo-Full_1317480785.png`],
  ["sponsors/rolling-stumps.png", `${CE_IMG}/rse_525706913.png`],
  ["sponsors/sierra-cascades.png", `${CE_IMG}/platinum_Sierra-Cascades_1570166263.png`],
  ["sponsors/ventum.png", `${CE_IMG}/Platinum_Ventum_IconWordmark_Black_860107616.png`],
  ["sponsors/roka.png", `${CE_IMG}/roka-sports-inc-logo-vector_666614149.png`],
  ["sponsors/raw-nutrition.png", `${CE_IMG}/Picture1_107697694.png`],
  ["sponsors/sports-basement.png", `${CE_IMG}/sportsbasement1_757069608.png`],
  ["sponsors/coach-alex-kang.png", `${CE_IMG}/Picture1_1832757404.png`],
  ["sponsors/teddys-handmade.png", `${CE_IMG}/Teddys_Handmade_Logo_126248790.png`],
  ["sponsors/rudy-project.jpg", `${CE_IMG}/Rudy_Project_New_Logo_251584395.jpg`],
  ["sponsors/wildflower.png", `${CE_IMG}/silver_wildflower_601198969.png`],
];

async function downloadAll() {
  let ok = 0;
  let failed = 0;
  await Promise.all(
    ASSETS.map(async ([relPath, url]) => {
      const dest = path.join(ASSETS_DIR, relPath);
      fs.mkdirSync(path.dirname(dest), { recursive: true });
      if (fs.existsSync(dest) && fs.statSync(dest).size > 0) {
        ok += 1;
        return;
      }
      try {
        const res = await fetch(url);
        if (!res.ok) throw new Error(`HTTP ${res.status}`);
        const buf = Buffer.from(await res.arrayBuffer());
        fs.writeFileSync(dest, buf);
        ok += 1;
      } catch (err) {
        console.error(`FAILED ${relPath}: ${err.message} (${url})`);
        failed += 1;
      }
    }),
  );
  console.log(`Mirrored ${ok}/${ASSETS.length} SVTC assets into ${ASSETS_DIR} (${failed} failed).`);
  if (failed > 0) process.exitCode = 1;
}

downloadAll();
