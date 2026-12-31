class Human # rubocop:disable Style/Documentation
  attr_reader :name

  def initialize(name = 'Player')
    @name = name
    @clength = 4
  end

  def make_code(colors:)
    puts 'Make your secret code!'
    secret_code = choose_code(colors)
    puts "\nSecret code created!"
    secret_code
  end

  def break_code(colors:, guesses: nil, **)
    puts "\nBreak the code!"
    guess_code = choose_code(colors, guesses)
    puts "Your chosen code: #{guess_code.join(', ')}"
    guess_code
  end

  private

  def display_code(colors)
    puts "\n---Colors---"
    colors.each.with_index(1) do |color, idx|
      puts "#{idx}: #{color} "
    end
  end

  def choose_code(colors, guesses = nil)
    display_code(colors)
    puts "\nNo. of guesses left: #{guesses}" if guesses
    puts "\nChoose Colors By their Index:"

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
end
