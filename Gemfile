source "https://rubygems.org"
gemspec
# RuboCop uses parallel; the 2.x series requires Ruby 3.3.
gem "parallel", "~> 1.28.0"
gem "rake", "~> 13.0"
gem "rbs", "~> 4.1.3"
gem "rexml", "~> 3.4"
gem "rspec", "~> 3.13"
gem "rubocop", "~> 1.93"
gem "simplecov", "~> 1.4", install_if: RUBY_VERSION >= "3.4"

# Integration-test the separate adapter without adding MCP to the core runtime.
group :test do
  gemspec path: "mcp"
end

group :development, :test do
  gem "bundler-audit", require: false
end
