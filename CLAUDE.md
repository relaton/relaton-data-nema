# relaton-data-nema

Data repo for `Relaton::Nema`. See README.adoc.

- `crawler.rb` deletes `index-v*.{yaml,zip}` (never `data/`), then calls
  `Relaton::Nema::DataFetcher.fetch "nema-store", prune: true` (the NEMA
  Standards Store's commerce API, ~927 products). Prune mode removes stale
  files only after a >= 90% crawl. It writes `index-v2.yaml` only; the shared
  crawler.yml in relaton/support zips and commits.
- `check_data.rb [GLOB]` round-trips YAML through `Relaton::Nema::Item`. Read
  files with `encoding: "UTF-8"`, or the string compare fails on non-ASCII.
- `.github/workflows/*.yml` are byte copies of relaton/support Cimas templates;
  `spec/workflows_spec.rb` pins that (skips when `../support` is absent).
- A designation `Pubid::Nema` cannot read is written to `data/` but left out
  of the index; the crawl reports each one.
- Test: `bundle exec rake` (rspec). The specs never contact the NEMA store.
