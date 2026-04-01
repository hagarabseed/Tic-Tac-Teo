import 'dart:io';
import 'dart:math';

List<String> board = [];
bool vsAI = false;
bool hardMode = false;

void main() {
  initializeBoard();
  chooseMode();
  playGame();
}

// Initialize board with numbers 1-9
void initializeBoard() {
  board = List.generate(9, (index) => (index + 1).toString());
}

// Let user choose game mode and difficulty
void chooseMode() {
  print("Choose mode:");
  print("1 - Player vs Player");
  print("2 - Player vs Computer");
  stdout.write("Enter choice: ");
  String? choice = stdin.readLineSync();

  if (choice == "2") {
    vsAI = true;
    print("Choose difficulty:");
    print("1 - Easy");
    print("2 - Hard (Minimax)");
    stdout.write("Enter choice: ");
    String? level = stdin.readLineSync();
    hardMode = level == "2";
  }
}

// Main game loop
void playGame() {
  String currentPlayer = "X";

  while (true) {
    printBoard();

    if (vsAI && currentPlayer == "O") {
      print("Computer is thinking...");
      int move = hardMode ? bestMove() : randomMove();
      board[move] = "O";
    } else {
      playerMove(currentPlayer);
    }

    if (checkWin(currentPlayer)) {
      printBoard();
      print("$currentPlayer wins!");
      break;
    }

    if (isDraw()) {
      printBoard();
      print("It's a draw!");
      break;
    }

    currentPlayer = currentPlayer == "X" ? "O" : "X";
  }
}

// Print board
void printBoard() {
  print("");
  for (int i = 0; i < 9; i += 3) {
    print("${board[i]} | ${board[i + 1]} | ${board[i + 2]}");
  }
  print("");
}

// Handle player input
void playerMove(String player) {
  while (true) {
    stdout.write("Player $player, choose position (1-9): ");
    String? input = stdin.readLineSync();

    if (input != null &&
        int.tryParse(input) != null &&
        board.contains(input)) {
      board[int.parse(input) - 1] = player;
      break;
    } else {
      print("Invalid move. Try again.");
    }
  }
}

// Check win condition
bool checkWin(String player) {
  List<List<int>> winPatterns = [
    [0, 1, 2],
    [3, 4, 5],
    [6, 7, 8],
    [0, 3, 6],
    [1, 4, 7],
    [2, 5, 8],
    [0, 4, 8],
    [2, 4, 6],
  ];

  for (var pattern in winPatterns) {
    if (board[pattern[0]] == player &&
        board[pattern[1]] == player &&
        board[pattern[2]] == player) {
      return true;
    }
  }
  return false;
}

// Check draw
bool isDraw() {
  return board.every((cell) => cell == "X" || cell == "O");
}

// Easy mode (random move)
int randomMove() {
  List<int> available = [];
  for (int i = 0; i < board.length; i++) {
    if (board[i] != "X" && board[i] != "O") {
      available.add(i);
    }
  }
  return available[Random().nextInt(available.length)];
}

// Hard mode (Minimax)
int bestMove() {
  int bestScore = -1000;
  int move = 0;

  for (int i = 0; i < board.length; i++) {
    if (board[i] != "X" && board[i] != "O") {
      String temp = board[i];
      board[i] = "O";
      int score = minimax(false);
      board[i] = temp;

      if (score > bestScore) {
        bestScore = score;
        move = i;
      }
    }
  }
  return move;
}

// Minimax algorithm
int minimax(bool isMaximizing) {
  if (checkWin("O")) return 1;
  if (checkWin("X")) return -1;
  if (isDraw()) return 0;

  if (isMaximizing) {
    int bestScore = -1000;
    for (int i = 0; i < board.length; i++) {
      if (board[i] != "X" && board[i] != "O") {
        String temp = board[i];
        board[i] = "O";
        int score = minimax(false);
        board[i] = temp;
        bestScore = max(score, bestScore);
      }
    }
    return bestScore;
  } else {
    int bestScore = 1000;
    for (int i = 0; i < board.length; i++) {
      if (board[i] != "X" && board[i] != "O") {
        String temp = board[i];
        board[i] = "X";
        int score = minimax(true);
        board[i] = temp;
        bestScore = min(score, bestScore);
      }
    }
    return bestScore;
  }
}