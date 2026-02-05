class Game
  attr_accessor :players, :board, :current_player

  def initialize(game_number, scores)
    @game_number = game_number
    @scores = scores
    @players = []
    create_players
    @board = Board.new
    @current_player = @players.first
  end

  def create_players
    system("clear") rescue system("cls")
    puts "=== Creation des joueurs ==="

    puts "Entrez le nom du joueur 1 (X) : "
    name1 = gets.chomp
    player1 = Player.new(name1, "X")

    puts "Entrez le nom du joueur 2 (O) : "
    name2 = gets.chomp
    player2 = Player.new(name2, "O")

    @players << player1
    @players << player2

    puts "\nBienvenue #{player1.name} et #{player2.name} !"
    sleep 1
  end

  def turn
    Show.display_board(@board, @game_number)
    puts "\nC'est à #{@current_player.name} de jouer (#{@current_player.symbol})"

    print "Choisis une case (ex: A1, B3) : "
    choice = gets.chomp.upcase

    # On laisse Board gérer la validité du coup
    if @board.play_move(choice, @current_player.symbol)
      # Coup valide → on change de joueur
      @current_player = (@current_player == @players.first ? @players.last : @players.first)
    else
      # Coup invalide → message + on rejoue le même tour
      puts "Coup invalide. Réessaie."
      sleep 1
    end
  end

  def game_loop
    loop do
      turn

      # Vérifier victoire
      if @board.winner?
        Show.display_board(@board, @game_number, @scores)
        winner = (@current_player == @players.first ? @players.last : @players.first)
        @scores[winner.symbol.to_sym] += 1
        puts "\n#{winner.name} a gagné !"
        break
      end

      # Vérifier match nul
      if @board.full?
        Show.display_board(@board, @game_number)
        puts "\nMatch nul !"
        break
      end
    end
  end
end
