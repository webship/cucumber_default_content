# Cucumber Default Content tests

[webship-js](https://www.npmjs.com/package/webship-js) (Playwright + Cucumber-js) suite, run against plain Drupal core 11.

```bash
ddev drush site:install standard --account-name=webmaster --account-pass=dD.123123ddd -y
ddev drush en cucumber_default_content -y
yarn install
yarn playwright install chromium
LAUNCH_URL=https://<project>.ddev.site yarn test
```

Layout:

- `features/` — Gherkin scenarios.
- `step-definitions/` — project steps on top of the webship-js library.
- `selectors/` — named selector presets (Drupal core Claro).
- `reports/`, `screenshots/`, `videos/` — generated artefacts (gitignored).
