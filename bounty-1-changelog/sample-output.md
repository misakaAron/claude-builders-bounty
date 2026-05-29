# Changelog

## [v1.2.0 → HEAD] — 2026-05-29

### ✨ Added

- **auth**: OAuth2 login support with Google and GitHub (`a1b2c3d`)
- **api**: `/users/export` endpoint with CSV and JSON formats (`e4f5g6h`)
- Dark mode toggle with system preference detection (`i7j8k9l`)

### 🐛 Fixed

- Pagination returns empty results when offset exceeds total (`m0n1o2p`)
- Race condition in WebSocket reconnection logic (`q3r4s5t`)
- Incorrect timezone handling in scheduled tasks (`u6v7w8x`)

### ♻️ Changed

- **api**: Migrated rate limiter to token bucket algorithm (`y9z0a1b`)
- **db**: Replaced raw SQL queries with query builder pattern (`c2d3e4f`)
- **ci**: Switched from GitHub Actions to Buildkite for performance (`g5h6i7j`)

### 📝 Documentation

- Updated API reference with new export endpoint (`k8l9m0n`)
- Added OAuth2 setup guide in README (`o1p2q3r`)
