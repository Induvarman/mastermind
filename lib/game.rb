require_relative 'human'
require_relative 'computer'

class Game
  DEFAULT_COLORS = %w[red blue green yellow orange purple].freeze
  attr_reader :colors, :max_turns

  def initialize(codemaker:, codebreaker:, colors: DEFAULT_COLORS, max_turns: 12)
    @codemaker = codemaker
    @codebreaker = codebreaker
    @colors = colors
    @max_turns = max_turns
  end

  def start_game # rubocop:disable Metrics/MethodLength
    secret_code = @codemaker.make_code(colors: colors)
    current_feedback = nil
    guesses = @max_turns
    loop do
      guess_code = @codebreaker.break_code(colors: colors, guesses: guesses, feedback: current_feedback)
      current_feedback = feedback(secret_code, guess_code)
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
    if win?(feedback)
      puts "#{@codebreaker.class} Won!"
    else
      puts "#{@codemaker.class} Won!"
    end
  end

  def feedback(secret_code, guess_code)
    feedback = { black: 0, white: 0 }
    remaining_secret = []
    remaining_guess = []
    black_pegs(feedback, remaining_secret, remaining_guess, secret_code, guess_code)
    white_pegs(feedback, remaining_secret, remaining_guess)
    feedback
  end

  def black_pegs(feedback, remaining_secret, remaining_guess, secret_code, guess_code)
    secret_code.each_with_index do |color, idx|
      if guess_code[idx] == color
        feedback[:black] += 1
      else
        remaining_guess.push(guess_code[idx])
        remaining_secret.push(color)
      end
    end
  end

  def white_pegs(feedback, remaining_secret, remaining_guess)
    remaining_secret.each do |color|
      if remaining_guess.include?(color)
        feedback[:white] += 1
        remaining_guess.delete_at(remaining_guess.index(color))
      end
    end
  end

  def display_feedback(feedback)
    puts "\n---FeedBack---"
    feedback.each { |key, val| print "#{key} : #{val}\t" }
    puts
  end
end

game = Game.new(
  codemaker: Computer.new,
  codebreaker: Computer.new, 
).start_game