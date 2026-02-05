# 🎮 Tic-Tac-Toe Game

A classic Tic-Tac-Toe game implemented in Ruby, allowing two players to compete in successive games with score tracking.

## 📋 Features

- **Complete Game** : Fully functional Tic-Tac-Toe implementation (3x3)
- **Two Players** : Local multiplayer between two human players
- **Score Tracking** : Victories are counted across multiple games
- **Move Validation** : Automatic validation of move legality
- **Clear Interface** : Formatted game board display
- **Multiple Games** : Ability to play multiple games in succession

## 🎯 How to Play

### Launch the Game

```bash
ruby app.rb
```

### Rules

1. The game first asks for the names of both players
2. Player 1 plays with the symbol **X**, Player 2 with the symbol **O**
3. Players alternate their moves
4. To play, enter the position of an empty square in the format `Row + Column` (e.g., `A1`, `B3`, `C2`)
   - Rows: A, B, C (from top to bottom)
   - Columns: 1, 2, 3 (from left to right)
5. **Winner** : Whoever aligns 3 identical symbols (horizontal, vertical, or diagonal) wins the game
6. **Draw** : If the board fills up without a winner, the game is a draw

### Game Board

```
   1   2   3
A | X | O |   |
B | O | X |   |
C |   |   |   |
```

## 📁 Project Structure

```
tic-tac-toe/
├── app.rb                 # Main entry point
├── Gemfile                # Project dependencies
├── README.md              # This file
└── lib/
    ├── application.rb     # Game loop and score management
    ├── game.rb            # Game logic (turns, victory)
    ├── board.rb           # Board management
    ├── board_case.rb      # Game square representation
    ├── player.rb          # Player data (name, symbol)
    └── show.rb            # Board and information display
```

## 🔧 Requirements

- Ruby 2.7+
- Bundler

## 📦 Install Dependencies

```bash
bundle install
```

## 📖 Main Classes

### `Application`
- Manages the main game loop
- Asks players if they want to play again
- Displays final scores

### `Game`
- Represents a single game
- Manages game turns
- Checks for victory and draws
- Updates scores

### `Board`
- Contains the 9 squares of the board
- Validates moves
- Checks victory conditions

### `Player`
- Stores player name and symbol

### `Show`
- Displays the game board
- Displays game information

## 🎓 Ruby Concepts Used

- Object-oriented programming
- Class inheritance
- Iteration and enumeration
- User input handling
- Loops and conditionals
- Data structures (Hash, Array)

## 📝 Game Example

```
=== Player Creation ===
Enter player 1 name (X) : Alice
Enter player 2 name (O) : Bob

Welcome Alice and Bob !

   1   2   3
A |   |   |   |
B |   |   |   |
C |   |   |   |

It's Alice's turn to play (X)
Choose a square (e.g: A1, B3) : B2

[... game continues ...]

Bob wins !

Do you want to play again ? (y/n) n

=== Final Scores ===
X : 0 win(s)
O : 1 win(s)

See you soon !
```

## 🚀 Possible Improvements

- Graphical User Interface (GUI)
- Solo mode against an AI
- Variable difficulty for AI
- Persistent score saving
- Support for different board sizes (4x4, 5x5, etc.)

## 📄 License

Training project - The Hacking Project

## 👨‍💻 Author

Created as a Ruby object-oriented programming exercise
