require 'minitest/autorun'
require 'open3'

class CommandComparisonTest < Minitest::Test
  INPUTS = %w[
    input01
    input02
    input03
    input04
    input05
  ].freeze

  def test_commands_produce_same_output
    _, status = Open3.capture2('make')

    assert_equal status, 0
    INPUTS.each do |input|
      output1, _ = Open3.capture2('./scanner', input)
      output2, _ = Open3.capture2('./scanner.rb', input)

      assert_equal output1, output2,
                   "Output mismatch for argument: #{input}"
    end
  end
end
