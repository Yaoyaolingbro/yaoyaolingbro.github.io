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

nginx (Docker container `website-gateway`) serves `/home/admin/website/home`
on the `aliyun` SSH host. That folder also holds `powerline/`, so only the
homepage files (`index.html`, `assets/`, `data/`) are ever synced. The ICP
filing footer lives in `index.html`.

The server cannot `git clone` from GitHub reliably, so:

- **Content changes**: commit, push, then run `scripts/deploy-aliyun.sh` from
  this machine. It backs up the live homepage to
  `/home/admin/website/home-releases/<timestamp>` and rsyncs the files.
- **Citations**: a cron job on the server runs
  `/home/admin/website/home-sync/aliyun-sync-scholar.sh` every 6 hours. It copies
  `data/scholar.yml` from GitHub Pages (updated daily by the workflow above).
