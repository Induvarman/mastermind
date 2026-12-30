# computer class
class Computer
  def initialize(clength = 4)
    @clength = clength
  end

  def make_code(colors:)
    puts 'Computer: secret code generated!'
    Array.new(@clength) { colors.sample }
  end

  def break_code(colors:, guesses:, feedback:)
    candidates(colors)
    puts "Guess left: #{guesses}"
    unless feedback
      @last_guess = [colors[0], colors[0], colors[1], colors[1]]
      return @last_guess
    end
    filter_candidates(@last_guess, feedback)
    @last_guess = @candidates.first
  end

  private

  def filter_candidates(guess, expected_feedback)
    @candidates.select! do |candidate|
      expected_feedback == feedback(guess, candidate)
    end
  end

  def candidates(colors)
    @candidates ||= colors.repeated_permutation(4).to_a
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
end
