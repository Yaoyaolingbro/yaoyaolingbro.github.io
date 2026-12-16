# Zongze Du Personal Website

Static one-page personal website for GitHub Pages.

## Edit Content

Most content lives in `data/site.yml`.

- Add papers under `publications`.
- Add project cards under `projects`.
- Put paper images in `assets/img/publications/`.
- Put project images in `assets/img/projects/`.
- CV PDFs live in `assets/files/`.

Each publication supports optional links:

```yaml
links:
  paper: https://example.com/paper.pdf
  code: https://github.com/example/repo
  project: https://example.com
```

Empty link fields are hidden automatically.

## Preview Locally

Run:

```bash
python3 -m http.server 8000
```

Open `http://localhost:8000`.

## Deploy

Push the repository to `git@github.com:Yaoyaolingbro/yaoyaolingbro.github.io.git`.
GitHub Pages will serve the site from the repository root.

### Google Scholar metrics

`.github/workflows/update-scholar.yml` runs `scripts/update-scholar.mjs` every day
and commits `data/scholar.yml` when citations change. The page reads that file at
load time, so no rebuild is needed.

### Aliyun mirror (duzongze.com)

The Aliyun server keeps a clone of this repository in `/opt/personal-page` and
copies only the public site files (`index.html`, `assets/`, `data/`) into the
nginx web root. The ICP filing footer lives in `index.html`, so it is kept on
every sync. A crontab entry on the server keeps it in step with GitHub,
including the daily Scholar commits (replace `SITE_ROOT` with the nginx `root`):

```bash
*/30 * * * * cd /opt/personal-page && git pull --ff-only -q && cp -a index.html assets data SITE_ROOT/
```
