require_relative 'feedback_calculator'

# computer class
class Computer
  include FeedbackCalculator
  attr_reader :name

  def initialize(name = 'Computer')
    @name = name
    @clength = 4
  end

  def make_code(colors:)
    puts 'Computer: secret code generated!'
    Array.new(@clength) { colors.sample }
  end

  def break_code(colors:, guesses:, feedback:) # rubocop:disable Metrics/MethodLength
    candidates(colors)
    puts "\nGuesses left: #{guesses}"
    unless feedback
      @last_guess = [colors[0], colors[0], colors[1], colors[1]]
      puts last_guess
      return @last_guess
    end
    filter_candidates(@last_guess, feedback)
    @last_guess = @candidates.first
    puts last_guess
    @last_guess
  end

  private

  def last_guess
    "#{@name}'s guess: #{@last_guess.join(', ')}"
  end

  def filter_candidates(guess, expected_feedback)
    @candidates.select! do |candidate|
      expected_feedback == get_feedback(guess, candidate)
    end
  end

  def candidates(colors)
    @candidates ||= colors.repeated_permutation(4).to_a
  end
end
