import random;

obj Game {
    has attempts: int, won: bool = False;

    def play;
}

obj TicTacToeGame (Game) {
    has board: list = [[" " for _ in range(3)] for _ in range(3)];
    has current_player: str = "X";

    def init;
    override def play;
    def print_board;
    def check_winner(player: str);
    def check_draw;
    def process_move(row: int, col: int);
}


with entry {
    game = TicTacToeGame();
    game.play();
}

impl Game.play {
    raise NotImplementedError("Subclasses must implement this method.");
}

impl TicTacToeGame.init {
    self.board = [[" " for _ in range(3)] for _ in range(3)];
    self.current_player = "X";
}

impl TicTacToeGame.play {
    while True {
        self.print_board();
        print(f"Player {self.current_player}'s turn");

        row_str = input("Enter row (0-2): ");
        col_str = input("Enter column (0-2): ");

        if row_str.isdigit() and col_str.isdigit() {
            row = int(row_str);
            col = int(col_str);
            if 0 <= row <= 2 and 0 <= col <= 2 {
                self.process_move(row, col);
            } else {
                print("Invalid input. Row and column must be between 0 and 2.");
                continue;
            }
        } else {
            print("Invalid input. Please enter numbers only.");
            continue;
        }

        if self.check_winner(self.current_player) {
            self.print_board();
            print(f"Player {self.current_player} wins!");
            break;
        }

        if self.check_draw() {
            self.print_board();
            print("It's a draw!");
            break;
        }

        self.current_player = "O" if self.current_player == "X" else "X";
    }
}

impl TicTacToeGame.print_board {
    for row in self.board {
        print(" | ".join(row));
        print("-" * 5);
    }
}

impl TicTacToeGame.check_winner(player: str) {
    # Check rows
    for row in self.board {
        if all([cell == player for cell in row]) {
            return True;
        }
    }
    
    for col in range(3) {
        if all([self.board[row][col] == player for row in range(3)]) {
            return True;
        }
    }
    
    if self.board[0][0] == player and self.board[1][1] == player and self.board[2][2] == player {
        return True;
    }
    if self.board[0][2] == player and self.board[1][1] == player and self.board[2][0] == player {
        return True;
    }
    return False;
}

impl TicTacToeGame.check_draw {
    return all([cell != " " for row in self.board for cell in row]);
}

impl TicTacToeGame.process_move(row: int, col: int) {
    if self.board[row][col] == " " {
        self.board[row][col] = self.current_player;
    } else {
        print("Cell already taken. Try again.");
        
    }
}