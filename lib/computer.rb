# computer class
class Computer
  def initialize(clength = 4)
    @clength = clength
  end

  def make_code(colors:)
    puts 'Computer: secret code generated!'
    Array.new(@clength) { colors.sample }
  end
end
