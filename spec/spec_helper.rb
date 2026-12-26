if RUBY_VERSION >= "3.4"
  require "simplecov"
  SimpleCov.start do
    skip "/spec/"
    minimum_coverage 90
  end
else
  # Patched SimpleCov requires a newer Ruby. Keep the line gate on older lanes.
  require "coverage"
  Coverage.start
  at_exit do
    roots = %w[lib mcp/lib].map { |dir| File.join(File.expand_path("../#{dir}", __dir__), "") }
    lines = Coverage.result.select { |file, _| file.start_with?(*roots) }.values.flatten.compact
    abort "Line coverage below 90%" if lines.empty? || lines.count(&:positive?) * 100 < lines.size * 90
  end
end
require "five_pm"
