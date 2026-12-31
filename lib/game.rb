require_relative 'human'
require_relative 'computer'
require_relative 'feedback_calculator'

class Game # rubocop:disable Style/Documentation
  include FeedbackCalculator

  DEFAULT_COLORS = %w[red blue green yellow orange purple].freeze
  attr_reader :colors, :max_turns

  def initialize(codemaker:, codebreaker:, colors: DEFAULT_COLORS, max_turns: 12)
    @codemaker = codemaker
    @codebreaker = codebreaker
    @colors = colors
    @max_turns = max_turns
  end

  def play # rubocop:disable Metrics/MethodLength
    secret_code = @codemaker.make_code(colors: colors)
    current_feedback = nil
    guesses = max_turns
    loop do
      guess_code = @codebreaker.break_code(colors: colors, guesses: guesses, feedback: current_feedback)
      current_feedback = get_feedback(secret_code, guess_code)
      display_feedback(current_feedback)
      guesses -= 1
      break if win?(current_feedback) || lose?(guesses)
    end
    declare_winner(current_feedback)
  end

  private

  def win?(feedback)
    true if feedback[:black] == 4
  end

  def lose?(guesses)
    true if guesses.zero?
  end

  def declare_winner(feedback)
    print "\nResult: "
    if win?(feedback)
      puts "#{@codebreaker.name} Won!"
    else
      puts "#{@codemaker.name} Won!"
    end
  end

  def display_feedback(feedback)
    puts "\n---FeedBack---"
    feedback.each { |key, val| print "#{key} : #{val}\t" }
    puts
  end
end