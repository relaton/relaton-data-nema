# frozen_string_literal: true

# Crawler entry point. relaton/support's shared crawler.yml runs
# `bundle exec ruby crawler.rb`, then zips every changed index*.yaml and
# commits data/ with the yaml and zip. Nothing is zipped here.
#
# Walks the NEMA Standards Store's commerce API (927 products at the
# 2026-12 crawl, 10 pages of 100, paced at one a second with the
# storefront's publishable API key) and writes data/*.yaml and index-v2.yaml.

require "fileutils"
require "relaton/nema/data_fetcher"

# Narrower than `index*`, which would also match a Ruby source named index*.rb
# next to this file -- relaton-data-bipm hit that bug. spec/crawler_spec.rb
# guards it.
FileUtils.rm Dir.glob("index-v*.{yaml,zip}")

# data/ is kept, not removed: `prune: true` deletes the files this run did not
# write (withdrawn publications), but only when the run wrote at least 90% of
# the existing corpus. A crawl that stops early therefore leaves data/ as it
# was, where an `rm -rf data` would commit and publish a mass deletion.
Relaton::Nema::DataFetcher.fetch "nema-store", prune: true
