# BRmerge

## How to Build

Install Node.js and then run next commands:

```sh
npm ci
npm start
```

To run the site locally:

```bash
npm run build
cd ../www
bundle install
bundle exec jekyll serve
```

These steps are automated via GitHub Actions, so you may check [workflows](.github/workflows) directory for details.
