# frozen_string_literal: true
class Human # rubocop:disable Layout/EmptyLineAfterMagicComment,Style/Documentation
  def initialize(clength)
    @clength = clength
  end

  def make_code(colors)
    choose_code(colors)
  end

  def break_code(colors:, feedback: nil, guesses: nil)
    choose_code(colors, feedback, guesses)
  end

  private

  def display_code(colors)
    puts '---Colors---'
    colors.each.with_index(1) do |color, idx|
      puts "#{idx}: #{color} "
    end
  end

  def choose_code(colors, feedback, guesses)
    display_code(colors)
    display_feedback(feedback) if feedback
    puts "No. of guesses left: #{guesses}" if guesses
    puts 'Choose Colors By their Index:'

    Array.new(@clength) { |position| prompt_color(colors, position) }
  end

  def prompt_color(colors, position)
    loop do
      print "Position #{position + 1}: "
      index = gets.chomp.to_i
      return colors[index - 1] if index.between?(1, colors.size)

      puts "Enter a number between 1 and #{colors.size}."
    end
  end

  def display_feedback(feedback)
    puts '---FeedBack---'
    feedback.each { |key, val| print "#{key} : #{val}\t" }
    puts
  end
end
