module FeedbackCalculator # rubocop:disable Style/Documentation
  def get_feedback(secret_code, guess_code)
    feedback = { black: 0, white: 0 }
    remaining_secret = []
    remaining_guess = []
    black_pegs(feedback, remaining_secret, remaining_guess, secret_code, guess_code)
    white_pegs(feedback, remaining_secret, remaining_guess)
    feedback
  end

  private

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
