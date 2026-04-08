class TicTakToe
    def initialize
        @board = Array.new(3) { Array.new(3, " ") }
        @current_player = ["X", "O"][rand(2)]
    end
    
    def display_board
        @board.each do |row|
            puts row.join(" | ")
            puts "---------"
        end
    end

    def make_move(row, col)
        if @board[row][col] == " "
            @board[row][col] = @current_player
            switch_player
        else
            puts "Cell is already occupied. Try again."
        end
    end
    
    def switch_player
        @current_player = @current_player == "X" ? "O" : "X"
    end

    def check_winner
        (0...3).each do |i|
            return @board[i][0] if @board[i][0] == @board[i][1] && @board[i][1] == @board[i][2] && @board[i][0] != " "
            return @board[0][i] if @board[0][i] == @board[1][i] && @board[1][i] == @board[2][i] && @board[0][i] != " "
        end

        return @board[0][0] if @board[0][0] == @board[1][1] && @board[1][1] == @board[2][2] && @board[0][0] != " "
        return @board[0][2] if @board[0][2] == @board[1][1] && @board[1][1] == @board[2][0] && @board[0][2] != " "
        
        nil
    end

    def play
        for i in 0...9
            display_board
            puts "Player #{@current_player}, enter your move (row and column): "
            row, col = gets.chomp.split.map(&:to_i)
            make_move(row, col)
            winner = check_winner
            if winner
                display_board
                puts "Player #{winner} wins!"
                break
            end
        end
        puts "It's a draw!" if check_winner.nil?
    end
end
game = TicTakToe.new
game.play   