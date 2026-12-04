# frozen_string_literal: true

require "json"
require "turbo_tests"

setup do
  @raw_results = Array.new(50) do |i|
    {
      example_skipped?: false,
      pending_message: nil,
      status: (i % 10 == 0) ? "failed" : "passed",
      pending_fixed?: false,
      exception: (i % 10 == 0) ? {
        class_name: "RSpec::Expectations::ExpectationNotMetError",
        message: "expected #{i} to equal #{i + 1}",
        backtrace: Array.new(8) { |frame| "spec/models/example_#{i}_spec.rb:#{10 + frame}:in `block'" },
        cause: nil
      } : nil,
      run_time: 0.0042
    }
  end
  @json_lines = @raw_results.map { |row| JSON.generate(row) }.freeze
end

duel "turbo_tests: deserialize 50 JSON worker execution results" do
  @json_lines.map do |line|
    TurboTests::FakeExecutionResult.from_obj(JSON.parse(line, symbolize_names: true))
  end
end
