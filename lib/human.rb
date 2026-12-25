class Human 
  def make_code(colors, csize = 4)
    # wait
  end 

  def break_code(colors, feedback)
    choose_code

  end

  private

  def display_code(colors)
    puts '---Colors---'
    colors.each.with_index(1) do |color, idx|
      puts "#{idx}: #{color} "
    end
  end

  def choose_code(colors, clength = 4)
    raise ArgumentError, 'colors must not be empty' if colors.empty?

    display_code(colors)
    puts 'Choose Colors By their Index:'

    Array.new(clength) { |position| prompt_color(colors, position) }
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
