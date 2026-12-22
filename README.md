# andrewylin.com

Andrew Lin's personal site. Plain HTML and CSS, hosted on Firebase Hosting.

| Path | What it is |
|---|---|
| `public/` | Everything that gets published (page, styles, images, resume PDF, robots.txt, sitemap.xml, llms.txt) |
| `public/consulting.html` | Consulting page for small business owners, served at `/consulting`. Email clicks show in Google Analytics as `consulting_email_click` |
| `public/privacy.html` | Privacy policy, served at `/privacy`. Update it when the site collects something new |
| `resume/` | Public resume source (no phone number). Build it and copy the PDF to `public/andrew-lin-resume.pdf` |
| `scripts/sync-games.sh` | Pulls the games from andrewylin/group-games into `public/games/` |
| `firebase.json` | Hosting config (runs the games sync before each deploy) |

## Preview locally

```bash
./scripts/sync-games.sh   # first time, or after changing a game
npx serve public
```

Then open the URL that `serve` prints (usually http://localhost:3000).

## Rebuild the resume PDF

```bash
cd resume && pdflatex -interaction=nonstopmode resume.tex && cp resume.pdf ../public/andrew-lin-resume.pdf
```

## Deploy

```bash
npx firebase-tools deploy --only hosting
```

`npx` runs the Firebase CLI without installing it. If you install it globally (`npm install -g firebase-tools`), `firebase deploy --only hosting` does the same thing.

The games at `/games/<name>` come from [andrewylin/group-games](https://github.com/andrewylin/group-games). `scripts/sync-games.sh` downloads every folder with an `index.html` from its `main` branch into `public/games/` (git-ignored). `firebase deploy` runs it first, so to ship a game change: merge it in group-games, then deploy this site.

`styles.css` is served with `Cache-Control: no-cache`, so browsers check for a new version on each visit. The `?v=` on its `<link>` in `index.html` and `404.html` only needs bumping if visitors still have an old copy cached.

When content changes, update `<lastmod>` in `public/sitemap.xml` and keep `public/llms.txt` in sync.
