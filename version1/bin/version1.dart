import 'dart:io';
import 'dart:math';
import 'package:dart_console/dart_console.dart';

class TicTacToe {
  List<String> board = ['1','2','3','4','5','6','7','8','9'];
  String currentPlayer = 'X';
  final console = Console();

  void resetBoard() {
    board = ['1','2','3','4','5','6','7','8','9'];
    currentPlayer = 'X';
  }

  void printBoard() {
    console.writeLine("+---+---+---+");
    console.writeLine("| ${formatCell(board[0])} | ${formatCell(board[1])} | ${formatCell(board[2])} |");
    console.writeLine("+---+---+---+");
    console.writeLine("| ${formatCell(board[3])} | ${formatCell(board[4])} | ${formatCell(board[5])} |");
    console.writeLine("+---+---+---+");
    console.writeLine("| ${formatCell(board[6])} | ${formatCell(board[7])} | ${formatCell(board[8])} |");
    console.writeLine("+---+---+---+");
    console.writeLine("");
  }

  String formatCell(String cell) {
    if (cell == 'X') {
      return '\x1B[31mX\x1B[0m'; // Red
    } else if (cell == 'O') {
      return '\x1B[34mO\x1B[0m'; // Blue
    } else {
      return cell;
    }
  }

  String? checkWinner() {
    List<List<int>> winPatterns = [
      [0,1,2], [3,4,5], [6,7,8],
      [0,3,6], [1,4,7], [2,5,8],
      [0,4,8], [2,4,6]
    ];
    for (var pattern in winPatterns) {
      if (board[pattern[0]] == board[pattern[1]] &&
          board[pattern[1]] == board[pattern[2]]) {
        return board[pattern[0]];
      }
    }
    return null;
  }

  bool isTie() => board.every((c) => c == 'X' || c == 'O');

  void switchPlayer() {
    currentPlayer = (currentPlayer == 'X') ? 'O' : 'X';
  }

  bool makeMove(int position) {
    if (position < 1 || position > 9) {
      console.setForegroundColor(ConsoleColor.red);
      console.writeLine("❌ Number must be between 1 and 9");
      console.resetColorAttributes();
      return false;
    }
    if (board[position-1] == 'X' || board[position-1] == 'O') {
      console.setForegroundColor(ConsoleColor.red);
      console.writeLine("❌ Cell is not empty, try another number");
      console.resetColorAttributes();
      return false;
    }
    board[position-1] = currentPlayer;
    return true;
  }

  void randomMove() {
    var emptyCells = board.where((c) => c != 'X' && c != 'O').toList();
    var move = int.parse(emptyCells[Random().nextInt(emptyCells.length)]);
    makeMove(move);
  }

  void bestMove() {
    int bestScore = -1000;
    int move = 0;
    for (int i = 0; i < 9; i++) {
      if (board[i] != 'X' && board[i] != 'O') {
        String backup = board[i];
        board[i] = currentPlayer;
        int score = minimax(0, false);
        board[i] = backup;
        if (score > bestScore) {
          bestScore = score;
          move = i;
        }
      }
    }
    makeMove(move);
  }

  int minimax(int depth, bool isMaximizing) {
    String? winner = checkWinner();
    if (winner == 'X') return -10;
    if (winner == 'O') return 10;
    if (isTie()) return 0;

    if (isMaximizing) {
      int bestScore = -1000;
      for (int i = 0; i < 9; i++) {
        if (board[i] != 'X' && board[i] != 'O') {
          String backup = board[i];
          board[i] = 'O';
          int score = minimax(depth+1, false);
          board[i] = backup;
          bestScore = max(score, bestScore);
        }
      }
      return bestScore;
    } else {
      int bestScore = 1000;
      for (int i = 0; i < 9; i++) {
        if (board[i] != 'X' && board[i] != 'O') {
          String backup = board[i];
          board[i] = 'X';
          int score = minimax(depth+1, true);
          board[i] = backup;
          bestScore = min(score, bestScore);
        }
      }
      return bestScore;
    }
  }
}

void main() {
  final console = Console();
TicTacToe game = TicTacToe();
while (true) {
    game.resetBoard();
  int choice;
  int difficultLevel = 0;

  while (true) {
    console.writeLine("Choose game mode: \n 1) Player vs Player \n 2) Player vs Computer ");
    console.writeLine("Enter your choice: ");
    try {
      choice = int.parse(stdin.readLineSync()!);
      if (choice == 1 || choice == 2) break;
      console.setForegroundColor(ConsoleColor.red);
      console.writeLine("❌ You must choose 1 or 2 only");
      console.resetColorAttributes();
    } catch (e) {
      console.setForegroundColor(ConsoleColor.red);
      console.writeLine("❌ You must enter a valid number");
      console.resetColorAttributes();
    }
  }

  if (choice == 2) {
    while (true) {
      console.writeLine("Choose difficulty mode: \n 1) Easy  2) Hard \n");
      console.writeLine("Enter your choice: ");
      try {
        difficultLevel = int.parse(stdin.readLineSync()!);
        if (difficultLevel == 1 || difficultLevel == 2) break;
        console.setForegroundColor(ConsoleColor.red);
        console.writeLine("❌ You must choose 1 or 2 only");
        console.resetColorAttributes();
      } catch (e) {
        console.setForegroundColor(ConsoleColor.red);
        console.writeLine("❌ You must enter a valid number");
        console.resetColorAttributes();
      }
    }
  }

  while (true) {
    if (choice == 1 || game.currentPlayer == 'X') {
      game.printBoard();
      console.writeLine("Player ${game.currentPlayer}, choose a number from 1 to 9:");
      int? move;
      bool valid = false;
      while (!valid) {
        try {
          move = int.parse(stdin.readLineSync()!);
          valid = game.makeMove(move);
          if (valid){
            game.printBoard();
          }
        } catch (e) {
          console.setForegroundColor(ConsoleColor.red);
          console.writeLine("❌ You must enter a valid number");
          console.resetColorAttributes();
        }
      }
    } else {
      if (difficultLevel == 1) {
        game.randomMove();
      } else {
        game.bestMove(); 
      }
    }
    String? winner = game.checkWinner();
    if (winner != null) {
      if ((choice == 2 || choice == 3) && winner == 'O') {
        console.setForegroundColor(ConsoleColor.red);
        console.writeLine("😔 Unfortunately you lost, Computer wins!");
      } else {
        console.setForegroundColor(ConsoleColor.green);
        console.writeLine("🎉 Player $winner {YOU} wins!");
      }
      console.resetColorAttributes();
      break;
    } else if (game.isTie()) {
      console.setForegroundColor(ConsoleColor.yellow);
      console.writeLine("🤝 TIE!");
      console.resetColorAttributes();
      break;
    }
    game.switchPlayer();
  }

  while (true) {

    console.writeLine("Do you want to play again? (y/n)");
    String? answer = stdin.readLineSync();

    if (answer == null) {
      console.setForegroundColor(ConsoleColor.red);
      console.writeLine("❌ Invalid input, please type y or n");
      console.resetColorAttributes();
      continue;
    }

    answer = answer.toLowerCase();

    if (answer == 'y') {
      break;
    } else if (answer == 'n') {
      console.setForegroundColor(ConsoleColor.brightWhite);
      console.writeLine("Goodbye!");
      return; 
    } else {
      console.setForegroundColor(ConsoleColor.red);
      console.writeLine("❌ Invalid choice, please type y or n");
      console.resetColorAttributes();
    }
  }
  }
}
