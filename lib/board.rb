class Board
  attr_accessor :cases, :turn_count

  def initialize
    @cases = {}
    %w[A B C].each do |row|
      %w[1 2 3].each do |col|
        pos = "#{row}#{col}"
        @cases[pos] = BoardCase.new(pos)
      end
    end
    @turn_count = 0
  end

  def play_move(position, symbol)
    #verifier que la case existe
    return false unless @cases.keys.include?(position)
    #verifier que la case est vide
    return false unless @cases[position].content == " "

    #jouer le coup
    @cases[position].content = symbol
    @turn_count += 1
    
    true
  end

  def winner?
    winning_combinations = [
      ["A1", "A2", "A3"], # ligne 1
      ["B1", "B2", "B3"], # ligne 2
      ["C1", "C2", "C3"], # ligne 3
      ["A1", "B1", "C1"], # colonne 1
      ["A2", "B2", "C2"], # colonne 2
      ["A3", "B3", "C3"], # colonne 3
      ["A1", "B2", "C3"], # diagonale \
      ["A3", "B2", "C1"]  # diagonale /
    ]

    winning_combinations.each do |combo|
      values = combo.map { |pos| @cases[pos].content }

      #si les 3 cases sont identiques et pas vides, on a un gagnant
      if values.uniq.length == 1 && values.first != " "
        return true
      end
    end
    false
  end

  def full?
    @turn_count >= 9
  end
end