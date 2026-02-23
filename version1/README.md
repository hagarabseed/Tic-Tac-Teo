## Tic Tac Toe (XO) in Dart
# Overview
This project is a Tic Tac Toe (XO) game built with Dart, running in the terminal using the dart_console package.
You can play against another player (Player vs Player) or against the computer (Player vs Computer) with two difficulty levels: Easy and Hard.

# Requirements
- Install Dart.
- Add the dart_console package:
   ->dart pub add dart_console

# Game Modes
- Player vs Player: Two players take turns entering numbers (1–9) to fill the board.
- Player vs Computer:
- Easy: The computer makes random moves.
- Hard: The computer uses the Minimax algorithm to play optimally.

# Game Interface
- The board is displayed as a 3×3 grid.
- Empty cells are numbered from 1 to 9.
- Player X is shown in red, Player O in blue.
- End messages:
- ✅ Green when a player wins.
- ❌ Red when the computer wins.
- 🤝 Yellow when the game ends in a tie.

# Algorithms
- Minimax Algorithm: Used in Hard mode to make the computer unbeatable.
- Random Move: Used in Easy mode for casual play.

# Replay
After each game, you will be asked if you want to play again (y/n):
- y → Start a new game.
- n → Exit with a goodbye message.

# Code Structure
- TicTacToe Class: Handles the game logic (board, moves, winner check, player switching).
- main() Function: Manages user interaction (mode selection, input handling, results display).

# Future Improvements
- Add a Graphical User Interface (GUI) for a better experience.
- Implement score tracking across multiple rounds.

