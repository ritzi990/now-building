# Now Building agent workflow guide

## Repo
GitHub ritzi990/now-building, public.
Main branch = production https://now-building.pages.dev
Staging branch = preview https://staging.now-building.pages.dev

## Stack
Astro static site, Cloudflare Pages, build npm run build, output dist.
Beehiiv for subscribe https://nowbuilding.beehiiv.com/subscribe, contact nowbuilding@mail.beehiiv.com. Personal Gmail must never appear.
Cloudflare D1 schema in db/schema.sql, subscribers seed Ritika and Sahil.

## Pages
src/pages/index.astro homepage Latest, archive.astro Archive list, about.astro About author, staging/sample.astro staging only sample.
Top bar identical all pages: LATEST ARCHIVE ABOUT SUBSCRIBE black button. Highlight current: Latest on main, Archive on archive, About on about.

## Design rules
Black and white, NOWBUILDING light uppercase wide spacing Option 01, nb logo original location, do not change logo location.
In This Issue: company and country only, no funding/Series.
Startup pattern: number name, subheading what it does, country funding employees, editor opinion full text, highlighted question/opinion light grey box black left border italic, reference plainly, company link at end. No Signal, Company, What it does labels.
Sections: Global Discoveries, Money Behind the Built World, On the Drawing Board, What We Heard, Bigger Picture every 2-3 weeks.
Author name only in newsletter, linked to About. Positioning real estate, technology, healthcare, science and technology, do not highlight architect.

## Editorial rules
Weekly Monday, 5-6 startups, equal country weight, concrete event past 7 days, named companies using tool or none disclosed, short editorial full sentences, no dashes in paragraphs, highlighted ending question.
Clearance: preview in chat first, send only after Ritika explicit approval. Weekly recipient Ritika Gmail only unless she says otherwise. Sahil seed subscriber for test workflow.

## Staging workflow
Draft on staging branch, preview staging.now-building.pages.dev, send preview to Ritika, markups, update staging, approval, merge/push main, Cloudflare deploys production, then email to D1 confirmed subscribers, record send, update startup database Excel and PDF to Drive NOW BUILDING folder.

## Email
Same format as website article for now, header/footer later. Self contained images inline. Test sent to Ritika and Sahil 2026-12-29.

## Database
Startup database CSV JSON Excel in goal files, update every edition, companies_using_tool always filled.
Drive NOW BUILDING folder 1C5q9guzr5LslAMRnK5aRxA9V3B-GMb7r for database and PDFs.

## Deploy check
After push, wait Cloudflare deploy, verify via browser main archive about top bar, links, images, article counts. Main 2 articles, staging 3 including sample.
