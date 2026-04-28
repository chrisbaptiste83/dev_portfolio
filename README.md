# Christopher Baptiste — Developer Portfolio

Personal portfolio site built with Rails 8, React 19, and Inertia.js. Showcases production projects, technical skills, and a contact form — deployed at [christopherbaptiste.xyz](https://christopherbaptiste.xyz).

[![Ruby](https://img.shields.io/badge/Ruby-3.4-CC342D?logo=ruby&logoColor=white)](https://ruby-lang.org)
[![Rails](https://img.shields.io/badge/Rails-8.0.4-CC0000?logo=rubyonrails&logoColor=white)](https://rubyonrails.org)
[![React](https://img.shields.io/badge/React-19-61DAFB?logo=react&logoColor=black)](https://react.dev)
[![PostgreSQL](https://img.shields.io/badge/PostgreSQL-16-336791?logo=postgresql&logoColor=white)](https://postgresql.org)

## Features

- **React 19 + Inertia.js** — Full SPA experience with zero full-page reloads, served by a Rails backend
- **Copper/teal aurora gradient theme** — Animated CSS blobs with no Three.js dependency
- **Animated hero** — Typing effect and live metrics card
- **Projects section** — Real screenshots from production apps in browser window mockups
- **Tech badge grid** — Categorized by Frontend / Backend / Database / Tools
- **Stats section** — CountUp animation triggered on scroll into view
- **Contact form** — Wired to Rails backend with CSRF protection and server-side validation
- **Responsive and accessible** — Keyboard-navigable layout, semantic HTML

## Tech Stack

| Layer | Technology |
|---|---|
| Framework | Rails 8.0.4 |
| Language | Ruby 3.4 |
| Frontend | React 19, Inertia.js |
| Styling | Tailwind CSS v4, custom CSS (no UI library) |
| Animations | Framer Motion, CSS keyframes |
| Build | esbuild (JS), @tailwindcss/cli (CSS) |
| Database | PostgreSQL 16 |
| Deployment | Kamal 2 (Docker) |
| Domain | [christopherbaptiste.xyz](https://christopherbaptiste.xyz) |

## Projects Showcased

| Project | Description | URL |
|---|---|---|
| Shopzilla | Gloria's Embroidery e-commerce platform | [gloriasembroideryshop.com](https://gloriasembroideryshop.com) |
| Libra Arcana | Digital occult library with Stripe & secure downloads | [libra-arcana.online](https://libra-arcana.online) |
| Tethered | Full-featured social media platform | [tethered.site](https://tethered.site) |
| Cyrus Baptiste Portfolio | Client portfolio for artist Cyrus Baptiste | [cyrusbaptiste.com](https://cyrusbaptiste.com) |

## Getting Started

### Prerequisites

- Ruby 3.4 (use `rbenv` — see `.ruby-version`)
- Node.js 20+ and npm
- PostgreSQL 14+

### Installation

```bash
git clone git@github.com:chrisbaptiste83/dev_portfolio.git
cd dev_portfolio
bundle install
npm install
```

### Environment Variables

| Variable | Required | Description |
|---|---|---|
| `RAILS_MASTER_KEY` | Yes | Decrypts `config/credentials.yml.enc` |
| `KAMAL_REGISTRY_PASSWORD` | Deploy | Docker registry token |
| `PGUSER` | No | PostgreSQL user (default: `chris`) |
| `PGPASSWORD` | No | PostgreSQL password |
| `DATABASE_URL` | Production | Full PostgreSQL connection URL |

### Run Locally

```bash
bin/dev
```

Runs Rails server, esbuild watcher, and CSS watcher via Foreman/Overmind.

### Build Assets Manually

```bash
npm run build       # compile JS with esbuild
npm run build:css   # compile CSS with Tailwind
```

Visit `http://localhost:3000`.

## Deployment

Deployed via [Kamal 2](https://kamal-deploy.org) to a Linode VPS at `christopherbaptiste.xyz`:

```bash
kamal setup    # first deploy
kamal deploy   # subsequent deploys
kamal logs     # tail production logs
```

Requires `RAILS_MASTER_KEY` and `KAMAL_REGISTRY_PASSWORD` in `.kamal/secrets`.
