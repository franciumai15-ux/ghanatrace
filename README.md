# GhanaTrace — standalone MVP
Search. Verify. Protect.

## Setup
1. Create a new Supabase project (not Monolith Mall). Run schema.sql once in its SQL editor. Enable email confirmation and configure allowed redirect URLs and production SMTP. Enable CAPTCHA and appropriate auth rate limits before public launch.
2. Install Node.js, run npm install, then npx wrangler login.
3. Run npx wrangler secret put SUPABASE_URL and npx wrangler secret put SUPABASE_ANON_KEY with the new project's values. Optionally set NUMVERIFY_KEY for APILayer Number Verification (confirm plan and Ghana coverage). Never use a service-role key.
4. Run npm run deploy. For local development use npm run dev and a private .dev.vars file with the same variables.
5. After an administrator signs up and confirms email, verify their UUID in Supabase Authentication and run INSERT INTO public.admins(user_id) VALUES ('YOUR-VERIFIED-UUID'); in the SQL editor.
6. Create a separate GitHub repository and upload these files. Configure your independent domain in Cloudflare after deployment.

## Acceptance checks before launch
- Valid Ghana and international numbers; invalid numbers; carrier prefix estimate vs ported numbers; optional provider failure.
- Signup, confirmation, login, logout and expired sessions.
- Two accounts: verify each cannot read the other's reports or update status directly. Verify non-admin cannot access admin endpoint. Verify admin can review pending reports.
- Verify rate limiting, mobile layout, error states and private report handling. Supabase direct API access is subject to RLS but bypasses Worker rate limiting; add database-side quotas before public launch.
- Establish privacy notice, report retention/deletion procedure, abuse handling and applicable Ghana data protection compliance before launch.

## Scope and limitations
This is a starter MVP, not a deployed or production-certified service. Reports are private to the submitter and administrators; allegations are not published. No GPS, Ghana Card access, subscriber identity lookup, IMEI registry, payment integration, business verification or public scam database is implemented. No real provider credentials are included. Dependencies and live integrations must be installed and tested. Phone numbers sent to optional provider are personal data; disclose this and obtain appropriate lawful basis before enabling. Sessions are held in memory and reset on reload. Prefix mapping is approximate. The optional provider may not return Ghana carrier data.
