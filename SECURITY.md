# Security and threat model

Static brochure site. No accounts, no database, no payments. The asset worth protecting is owner trust: inquiries must reach Max, attribution must stay honest, and nothing private may leak into public pages or repo history.

## Trust boundaries
- Public pages and this repo are world readable. Never commit secrets, API keys, Apps Script credentials, owner inquiry data, or Max personal phone or street address.
- Form posts to Google Apps Script web app, which emails hello@jup-ai.com. Email is the record in v0. Do not add a database, analytics, tracker, or third party script without Max approval, because each new collector changes the privacy promise.
- Hidden source field is attribution, not authentication. Anyone can tamper with it. Treat Source as a hint for which page produced an inquiry, never as proof.
- Honeypot field company_website filters simple bots. It is not spam proof. Do not weaken it, and do not add CAPTCHA or account walls without Max approval, because friction kills owner inquiries.

## Threats that matter here
- Spam or junk form submissions flooding hello@. Mitigation: honeypot, Apps Script side filtering by Max, no public phone to scrape.
- Injected content in form fields reaching email or any future display. Treat every field as untrusted text. Never render inquiry content as HTML.
- Invented proof, fake reviews, or scraped owner data published as content. Forbidden by CLAUDE.md hard rules. Owner truth overrides public signals.
- Accidental publish. Merge to main deploys live. Branch plus PR only, Max approves merge and publish separately.
- Endpoint breakage. Apps Script deployment URL is load bearing. Only Max redeploys, editing existing deployment to keep same URL.

## Out of scope
No user accounts, no stored prospect database, no payment handling, no client data in this repo. If any of those arrive, this file gets rewritten before build, with data retention, access control, and deletion rules named.
