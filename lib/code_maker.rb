class CodeMaker
  def initialize
    @code = []
  end

  def make_code(colors, csize = 4)
    csize.times { @code.push(choose_color(colors)) }
    print_code
  end

  def print_code
    puts @code
  end

  private
  def choose_color(colors)
    colors[rand(colors.length)]
  end
end

plyer = CodeMaker.new
plyer.make_code(['violet', 'red', 'blue', 'green', 'orange', 'purple', 'grey'])