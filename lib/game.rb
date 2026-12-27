class Game
  DEFAULT_COLORS = %w[red blue green yellow orange purple].freeze
  attr_reader :colors, :max_turns

  def initialize(codemaker:, codebreaker:, colors: DEFAULT_COLORS, max_turns: 12)
    @codemaker = codemaker
    @codebreaker = codebreaker
    @colors = colors
    @max_turns = max_turns
  end

  def start_game
    secret_code = @codemaker.make_code(colors)
    feedback = nil
    loop do
      guess = @codebreaker.break_code(colors, feedback: feedback)
      feedback = feedback(secret_code, guess)
    end
  end

  private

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
end