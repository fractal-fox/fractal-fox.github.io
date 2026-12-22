# fractal-fox.github.io

Company website (brand: **Sage**, with a sage-leaf logo and sage-green palette), served by GitHub Pages from `main` at https://fractal-fox.github.io.

## Build

- Edit pages in `pages/` (front matter: title, description, path). Shared header and footer are `assets/header.html` and `assets/footer.html`; styles are `style.css`.
- `python3 build.py` writes the root `.html` files, `sitemap.xml` and `robots.txt`. Commit them: Pages serves the repo as it is.
- `./check.sh` rebuilds, then fails on `[[PLACEHOLDER]]` markers or broken internal links. Run it before every commit.
- Preview: `python3 -m http.server 8765 --directory .` (links are site-absolute, so open from the root).

## Rules

- This repo is **public** (free GitHub plan), including every branch. Never put personal details here: no owner’s name, address, phone or personal email. The public contact is contact.fractalfox@gmail.com.
- No invented claims: no client lists, user counts, team size, years of experience or testimonials. Everything must be true today.
- No third-party scripts, fonts, analytics or cookies; `privacy.html` promises that.
- One folder per released app with its privacy, terms and account-deletion pages. Once Play Console links to a page, never move or rename it.
- Unreleased apps' pages are drafted in the private `org-decisions` repo (`sage/public-pages-draft/`). The home page mentions the first app only as "a Vedic astrology companion" until its name is cleared.
