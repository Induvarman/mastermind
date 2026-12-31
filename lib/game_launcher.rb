require_relative 'computer'
require_relative 'human'
require_relative 'game'

module GameLauncher
  MODES = {
    '1' => ['Player(CodeMaker) v/s Player(CodeBreaker)', :player_vs_player],
    '2' => ['Computer(CodeMaker) v/s Player(CodeBreaker)', :computer_vs_player],
    '3' => ['Player(CodeMaker) v/s Computer(CodeBreaker)', :player_vs_computer]
  }

  def start_game
    mode = choose_mode
    codemaker, codebreaker = build_players(mode)
    Game.new(codemaker: codemaker, codebreaker: codebreaker).play
  end

  private

  def choose_mode
    puts 'choose a mode'
    MODES.each { |mode, val| puts "#{mode}: #{val.first}" }

    loop do
      print '> '
      choice = gets.chomp.strip
      return MODES[choice][1] if MODES.key?(choice)

      puts 'invalid choice! Pick 1, 2, or 3.'
    end
  end

  def build_players(mode)
    case mode
    when :player_vs_player then [Human.new('Player 1'), Human.new('Player 2')]
    when :computer_vs_player then [Computer.new, Human.new]
    when :player_vs_computer then [Human.new, Computer.new]
    end
  end
end
