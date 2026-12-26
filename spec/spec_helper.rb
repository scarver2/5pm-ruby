# Use stdlib coverage: Bundler resolves install_if dependencies even on older Rubies.
require "coverage"
Coverage.start
at_exit do
  roots = %w[lib mcp/lib].map { |dir| File.join(File.expand_path("../#{dir}", __dir__), "") }
  lines = Coverage.result.select { |file, _| file.start_with?(*roots) }.values.flatten.compact
  covered = lines.count(&:positive?)
  puts "Line coverage: #{covered}/#{lines.size}"
  abort "Line coverage below 90%" if lines.empty? || covered * 100 < lines.size * 90
end
require "five_pm"
