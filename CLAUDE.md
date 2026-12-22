# fractal-fox.github.io

Company website, served by GitHub Pages from `main` at https://fractalfoxlabs.com (custom domain set by the `CNAME` file; DNS at Cloudflare, records "DNS only"). The old https://fractal-fox.github.io address redirects there.

## Build

- Edit pages in `pages/` (front matter: title, description, path). Shared header and footer are `assets/header.html` and `assets/footer.html`; styles are `style.css`.
- `python3 build.py` writes the root `.html` files, `sitemap.xml` and `robots.txt`. Commit them: Pages serves the repo as it is.
- Large logos are inlined at build time: write `{{LOGO}}` inside an `<svg viewBox="0 0 64 64">`. Never use `<use href="/assets/logo.svg#…">`: some browsers fail to render references to another file.
- `./check.sh` rebuilds, then fails on `[[PLACEHOLDER]]` markers or broken internal links. Run it before every commit.
- Preview: `python3 -m http.server 8765 --directory .` (links are site-absolute, so open from the root).

## Rules

- This repo is **public** (free GitHub plan), including every branch. Never put personal details here: no owner's name, address, phone or personal email. The public contact is contact.fractalfox@gmail.com.
- No invented claims: no client lists, user counts, team size, years of experience or testimonials. Everything must be true today.
- No third-party scripts, fonts, analytics or cookies; `privacy.html` promises that.
- One folder per released app with its privacy, terms and account-deletion pages. Once Play Console links to a page, never move or rename it.
- Pandit Vaani: `pages/pandit-vaani/` (overview, privacy, terms, delete-account). Play Console links to these; keep the paths. They must match what the app and server really do: update them, and "Last updated", when data, retention, third parties or payments change.
- The deletion page promises an in-app delete option. It must exist in the app before the first Play submission.
- Future apps' pages can be drafted in the private `org-decisions` repo first, if the app should stay unannounced.

## Describing AI in the apps

- Say what is true today: Pandit Vaani's guide replies are all AI, so the pages say "AI guide", and the privacy policy and terms say so plainly. Do not word it so readers might think a human answers.
- Before any human pandit answers users: update the privacy policy (a person may read chats, birth details and chart) and tell users in the app first; label each reply "AI" or "Human pandit" before the user pays; say so if AI drafts and a person approves; recheck the Play Console Data safety answers and store description.
- Name the AI provider in the Pandit Vaani privacy policy once one is chosen (T-16).
