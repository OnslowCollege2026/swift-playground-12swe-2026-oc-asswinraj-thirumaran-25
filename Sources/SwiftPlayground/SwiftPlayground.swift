// // The Swift Programming Language
// // https://docs.swift.org/swift-book

func print(board: [[String]]) {
    board.forEach { line in
        print("\(line[0]) | \(line[1]) | \(line[2])")
        print("--|---|--")
    }
    print()
}

func askForPosition(board: [[String]]) -> [Int] {
    while true {
        print("PLease enter the row number 1-3: ")
        let userInput = readLine()!
        let rowNumber = Int(userInput)!

        print("Please enter column number 1-3: ")
        let userInput2 = readLine()!
        let columnNumber = Int(userInput2)!

        if board[rowNumber][columnNumber] == "." {
            return [rowNumber, columnNumber]
        }
    }
}


@main
struct SwiftPlayground {
    static func main() {
        var board = [
            [".", ".", "."],  // row 0
            [".", ".", "."],  // row 2
            [".", ".", "."],  // row 3

        ]
        print(board: board)

        while true {
            // Ask for user move.
            let position = askForPosition(board:board)
            boardPosition[0][position[1]] = player

            if player == "O"{
                player == "X"

            } else {
                player == "O"
            }

            print(board:board)

        }

        //         // First move : O in middle
        //         board[1][1] = "O"
        //         print(board:board)

        //         print()

        //         // Second move : X in top left
        //         board[0][0] = "X"
        //         print(board:board)

        //         print()

        //         // Third move : "O" top right
        //         board[0][2] = "O"
        //         print(board:board)

        //         print()

        //         // Fouth move : "X" bottom left
        //         board[2][0] = "X"
        //         print(board:board)

        //         print()

        //         // Fiveth move : "O" Mid Left
        //         board[1][0] = "O"
        //         print(board:board)

        //         print()

        //         // Sixth move : "X" middle right.
        //         board[1][2] = "X"
        //         print(board:board)

        //         print()

        //         // Seventh move: "O" bottom middle
        //         board[2][1] = "O"
        //         print(board:board)

        //         print()

        //         // Sixth move: "X" bottom right.
        //         board[2][2] = "X"
        //         print(board:board)

        //         print()

        //         // Seventh move: "O" top middle VICTORY.
        //         board[0][1] = "O"
        //         print(board:board)

        //         print()

        //         print("O wins the game!!!")
    }
}

