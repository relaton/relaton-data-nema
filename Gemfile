# frozen_string_literal: true

source "https://rubygems.org"

# The NEMA flavor lives in the combined `relaton` gem (Relaton::Nema).
# Use git main while the flavor lands; switch to the released gem once a
# release carries it.
gem "relaton",
    git: "https://github.com/relaton/relaton.git",
    branch: "main"

# Pubid::Nema reads the index-v2 rows.
gem "pubid",
    git: "https://github.com/pubid/pubid.git",
    branch: "main"

# Pin psych: 5.3.0 breaks the YAML round-trip that check_data.rb depends on
# (key ordering / quoting). Same pin as relaton-data-niso.
gem "psych", "~> 5.2.6"

# check_data.rb prints a line diff on a round-trip mismatch.
gem "diff-lcs", "~> 1.5"

gem "rake", "~> 13.0"

group :test do
  gem "rspec", "~> 3.13"
end

# Producer-side fetchers. The shared crawler workflow (relaton/support
# crawler.yml) runs `bundle exec relaton-fetch <dataset>` once this line is
# present; revert this line to roll back to crawler.rb.
gem "relaton-fetch", git: "https://github.com/relaton/relaton-fetch.git", branch: "main"
