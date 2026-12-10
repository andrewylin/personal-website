# andrewylin.com

Andrew Lin's personal site. Plain HTML and CSS, hosted on Firebase Hosting.

| Path | What it is |
|---|---|
| `public/` | Everything that gets published (page, styles, images, resume PDF, robots.txt, sitemap.xml, llms.txt) |
| `resume/` | Public resume source (no phone number). Build it and copy the PDF to `public/andrew-lin-resume.pdf` |
| `firebase.json` | Hosting config |

## Preview locally

```bash
npx serve public
```

## Rebuild the resume PDF

```bash
cd resume && pdflatex -interaction=nonstopmode resume.tex && cp resume.pdf ../public/andrew-lin-resume.pdf
```

## Deploy

```bash
firebase deploy --only hosting
```

The games in `public/games/` are copies of the `index.html` files in [andrewylin/group-games](https://github.com/andrewylin/group-games). After editing a game there, copy it over again.

When content changes, update `<lastmod>` in `public/sitemap.xml` and keep `public/llms.txt` in sync.
