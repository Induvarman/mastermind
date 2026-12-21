class CodeMaker
  def initialize
    @code = []
  end

  def make_code(colors, csize = 4)
    @code = colors.sample(csize)
    print_code
  end

  private

  def print_code
    puts @code
  end
end
