# frozen_string_literal: true

require "relaton/nema/data_fetcher"

RSpec.describe "crawler.rb" do
  around do |example|
    Dir.mktmpdir do |dir|
      Dir.chdir(dir) { example.run }
    end
  end

  before do
    FileUtils.mkdir_p "data"
    File.write "data/nema-stale.yaml", "stale"
    %w[index-v2.yaml index-v2.zip index-v1.yaml].each { |f| File.write f, "old" }
    # A source file next to the indexes: a bare `index*` glob deletes it
    # (the relaton-data-bipm bug).
    File.write "index_builder.rb", "# source"
    allow(Relaton::Nema::DataFetcher).to receive(:fetch)
  end

  def run_crawler
    load File.join(ROOT, "crawler.rb")
  end

  it "fetches the nema-store dataset in prune mode" do
    run_crawler
    expect(Relaton::Nema::DataFetcher).to have_received(:fetch)
      .with("nema-store", prune: true)
  end

  it "keeps data/ and removes only the indexes before the fetch" do
    expect(Relaton::Nema::DataFetcher).to receive(:fetch) do
      expect(File).to exist("data/nema-stale.yaml")
      expect(Dir.glob("index-v*")).to be_empty
    end
    run_crawler
  end

  it "keeps non-index files that start with 'index'" do
    run_crawler
    expect(File).to exist("index_builder.rb")
  end
end
