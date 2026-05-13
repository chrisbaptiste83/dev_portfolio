# Dev Portfolio (dev_portfolio)

Rails 8.0.4 developer portfolio. Ruby 3.4.2. SQLite3.

## Stack

- **Frontend**: React + Inertia.js (inertia_rails), esbuild (jsbundling-rails + cssbundling-rails), Tailwind v4, Three.js (3D), Sprockets
- **Auth**: Devise
- **Admin**: Rails Admin 3.0
- **Background jobs**: Solid Queue
- **Cache**: Solid Cache
- **Deploy**: Kamal + Thruster
- **Images**: image_processing (ActiveStorage)

## Dev Commands

```bash
bin/dev          # start Rails + esbuild + CSS watchers
bin/rails c
bin/rails test
bin/rails db:migrate
dbreset
rcheck
```

## Architecture — Inertia.js

This app uses **Inertia.js**, not traditional ERB views for the main UI. Understand the pattern:

- Rails controllers render with `render inertia: 'PageName', props: { ... }` instead of ERB
- React components live in `app/javascript/pages/` (Inertia page components)
- Shared layout in `app/javascript/layouts/`
- Data flows server → Inertia → React props — no separate API layer
- ERB is still used for the root layout (`app/views/layouts/application.html.erb`)

**Don't add ERB views for Inertia-managed routes.** Add React components in `app/javascript/pages/` instead.

## Conventions

- Rubocop: `rubocop-rails-omakase` (Ruby side)
- Tests: Minitest + Capybara + Selenium
- JS: esbuild — check `package.json` for build scripts
- Three.js used for 3D/WebGL effects — check `app/javascript/` for scene setup
- Admin at `/admin` via Rails Admin (requires Devise auth)

## Known Issues (from workspace audit)

- Package manager drift: both `yarn.lock` and `package-lock.json` exist — pick one and delete the other
- Sprockets + jsbundling coexist — verify both are intentional
