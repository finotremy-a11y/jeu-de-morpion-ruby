class Show
  def self.display_board(board, game_number = nil, scores = nil)
    system("clear") rescue system("cls")

    if game_number
      puts "=== Partie n°#{game_number} ==="
      puts
    end

    if scores
  puts "Score : X=#{scores[:X]} | O=#{scores[:O]}"
  puts
end

    puts "      1   2   3"
    puts "    ┌───┬───┬───┐"

    %w[A B C].each_with_index do |row, index|
      line = "  #{row} │"
      %w[1 2 3].each do |col|
        cell = board.cases["#{row}#{col}"].content
        cell = cell.colorize(:red) if cell == "X"
        cell = cell.colorize(:blue) if cell == "O"
        line += " #{cell} │"
      end
      puts line

      if index < 2
        puts "    ├───┼───┼───┤"
      else
        puts "    └───┴───┴───┘"
      end
    end
  end
end