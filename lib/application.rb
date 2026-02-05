class Application
  def initialize
    @game_count = 0
    @scores = { X: 0, O: 0 }
  end
  
  def perform
    loop do
      @game_count += 1
      game = Game.new(@game_count, @scores)
      game.game_loop

      puts "Voulez-vous rejouer ? (o/n)"
      answer = gets.chomp.downcase
      break unless answer == "o"
    end

    puts "Merci d'avoir joué !"
    
    puts "\n=== Scores finaux ==="
    puts "X : #{@scores[:X]} victoire(s)"
    puts "O : #{@scores[:O]} victoire(s)"
    puts "\nÀ bientôt !"
  end
end