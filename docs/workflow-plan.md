# Now Building workflow plan

## Goal
Publish once, appear on website, send by email, with staging and approval before anything goes out.

## Stack
Astro on Cloudflare Pages, GitHub ritzi990/now-building, Cloudflare D1 for subscribers, email provider API for sending, Beehiiv subscribe as fallback until D1 form is live.

## Content
Editions in src/content/editions/YYYY-MM-DD.mdx
Frontmatter: title, date, lede, status draft|staged|published, startups list.
Only published builds to public site.

## Staging
Draft on branch, Cloudflare preview deployment, private preview link sent to Ritika in chat.
Clearance rule: no email send before explicit approval.

## Publish
Merge to main, Pages deploys, homepage and archive update, RSS updates.

## Email
Worker reads D1 confirmed subscribers, sends same HTML design, records send to prevent duplicates, unsubscribe link updates D1.
Provider options free tier: Resend, Brevo, Beehiiv interim.

## D1
See db/schema.sql
Tables subscribers, sends, events.
