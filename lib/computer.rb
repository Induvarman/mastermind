# computer class
class Computer
  def make_code(colors, csize = 4)
    Array.new(csize) { colors.sample }
  end
end
