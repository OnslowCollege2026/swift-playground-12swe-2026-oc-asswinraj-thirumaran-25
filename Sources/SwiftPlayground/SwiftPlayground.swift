// The Swift Programming Language
// https://docs.swift.org/swift-book

//Naming Constants needed.

/// Maximum stock of kumara in kg
let maxStock = 50.0

/// Price per kg of kumara
let pricePerKg = 3.0

/// Cost per bag used in sale
let bagCost = 0.20

/// Maximum weight allowed per bag
let maxBagWeight = 5.0

/// Minimum allowed kumara purchase weight
let minWeight = 0.1

/// Menu numbers limits
let menuMin = 1
let menuMax = 6

/// Total amount of bags in stock
let maxBags = 5000.0

// INPUT FUNCTION
/// Reads numeric input safely so calculations only use valid numbers.
func readNumber(prompt: String) -> Double {

    /// Stores the final valid number that will be returned and used in calculations
    var value = 0.0

    /// Controls the loop so the program keeps asking until valid input is entered
    var valid = false

    /// Repeats the input process while the user has not entered a valid number
    while valid == false {

        /// Displays the question/prompt so the user knows what value to enter
        print(prompt)

        /// Checks that the program successfully received keyboard input
        if let input = readLine() {

            /// Attempts to convert the typed text into a Double so it can be used in calculations
            if let number = Double(input) {

                /// Saves the converted number so it can be returned to the part of the program that requested it
                value = number

                /// Stops the loop because valid input was entered.
                valid = true
            } else {

                /// Runs when letters or symbols are entered instead of a number.
                print("Invalid input: please enter a number")
            }

        } else {
            /// Runs if the input could not be read by the program.
            print("Input error, try again")
        }
    }
    /// Sends the valid number back so stock, sales, or menu calculations can use it
    return value
}

// MENU FUNCTION
/// Displays menu and validates selection so the user can control the program correctly
func menuChoice() -> Int {

    /// Stores the valid menu option chosen by the user
    var choice = 0

    /// Controls the menu loop so invalid menu choices are rejected
    var valid = false

    /// Keeps showing the menu until the user enters a valid option from 1 to 6
    while valid == false {

        /// Outputs the menu options so the user can choose what task to perform
        print(
            """
            ==== Kumara Stall ====
            1. Add stock
            2. Record sale
            3. View stock
            4. View sales
            5. Show summary
            6. Exit
            """)

        /// Checks that the program successfully receives the user's menu input
        if let input = readLine() {

            /// Converts the input into an Int because menu choices must be whole numbers
            if let number = Int(input) {

                /// Checks the chosen number is within the valid menu range
                if number >= menuMin && number <= menuMax {

                    /// Saves the valid menu choice so the main program can decide what action to run
                    choice = number

                    /// Stops the menu loop because the chosen option is valid
                    valid = true

                } else {

                    /// Outputs a range warning so the user knows only options 1 to 6 are accepted
                    print("Choose a number between \(menuMin) and \(menuMax)")
                }

            } else {

                /// Outputs an error when the input is not a whole number, preventing the menu from breaking
                print("Invalid input: enter a number according to menu choice 😑")
            }
        }
    }
    /// Returns the valid menu choice to the main program so the correct option can run
    return choice
}

// STOCK MANAGEMENT FUNCTION
/// Adds kumara stock safely while preventing impossible stock amounts
func addStock(currentStock: Double, amount: Double) -> Double {

    /// Rejects amounts below the minimum so meaningless stock values are not added
    if amount < minWeight {

        /// Outputs why the stock was not added
        print("Stock amount is too small")

        /// Returns the original stock so the displayed stock remains accurate
        return currentStock
    }

    /// Checks whether adding the new amount would go over the maximum storage limit
    if currentStock + amount > maxStock {

        /// Outputs a warning so the user knows the stall cannot hold more than the maximum stock
        print("Cannot exceed \(maxStock)kg")

        /// Returns unchanged stock to prevent the program showing an impossible stock level
        return currentStock
    }

    /// Returns the updated stock amount after the valid stock has been added
    return currentStock + amount
}

// SALES FUNCTION
/// Records a customer sale and updates stock and sales history
/// Inout is used so new sales are permanently saved into the original salesRecords array
func recordSale(currentStock: Double, salesRecords: inout [[Double]]) -> Double {

    /// Gets the weight sold so the program can calculate cost and reduce stock
    let weightSold = readNumber(prompt: "Enter weight sold (kg):")

    /// Gets the number of bags used so the program can calculate bag cost and average per bag
    let bagsUsed = readNumber(prompt: "Enter number of bags used:")

    /// Checks the sale is not below the minimum purchase amount
    if weightSold < minWeight {

        /// Outputs the reason the sale is rejected
        print("Minimum purchase is \(minWeight)kg")

        /// Returns unchanged stock because the sale is invalid
        return currentStock
    }

    /// Checks that at least one bag is used so averages and bag calculations are valid
    if bagsUsed <= 0 {

        /// Outputs the reason the sale is rejected
        print("Bag count must be greater than 0")

        /// Returns unchanged stock because zero or negative bags are not realistic
        return currentStock
    }

    /// Checks the sale does not use more bags than the stall has available
    if bagsUsed > maxBags {

        /// Outputs the bag limit so the user knows the maximum allowed
        print("Cannot exceed \(maxBags) bags")

        /// Returns unchanged stock because the sale cannot happen without enough bags
        return currentStock
    }

    /// Checks the customer is not buying more kumara than currently available
    if weightSold > currentStock {

        /// Outputs that the sale cannot be completed due to low stock
        print("Not enough stock available")

        /// Returns unchanged stock to stop the inventory becoming negative
        return currentStock
    }

    /// Calculates weight per bag and checks it does not exceed the maximum safe bag weight
    if weightSold / bagsUsed > maxBagWeight {

        /// Outputs why the sale is rejected so the user knows more bags are needed
        print("Each bag cannot exceed \(maxBagWeight)kg")

        /// Returns unchanged stock because the sale breaks the bag weight rule
        return currentStock
    }

    // Calculates sale total
    /// Calculates the kumara cost using weight sold multiplied by price per kg
    let kumaraCharge = weightSold * pricePerKg

    /// Calculates the bag cost using number of bags multiplied by cost per bag
    let bagCharge = bagsUsed * bagCost

    /// Combines kumara cost and bag cost to get the final customer charge
    let totalCharge = kumaraCharge + bagCharge

    /// Outputs the kumara charge so the customer can see the food cost
    print("Kumara charge: $\(kumaraCharge)")

    /// Outputs the bag charge so the customer can see the extra bag cost
    print("Bag charge: $\(bagCharge)")

    /// Outputs the final total the customer needs to pay
    print("Total charge: $\(totalCharge)")

    /// Saves the sale as one row in the 2D array: weight, bags, and total charge
    salesRecords.append([weightSold, bagsUsed, totalCharge])

    /// Returns the updated stock after subtracting the amount sold
    return currentStock - weightSold
}

// SALES DISPLAY FUNCTION
/// Displays all previously recorded sales from the 2D array.
/// Contributes to the program by allowing the user to review transaction history.
func showSales(salesRecords: [[Double]]) {

    /// Checks whether any sales have been recorded before attempting to display them
    if salesRecords.count == 0 {

        /// Outputs a message informing the user that there is currently no sales history to display
        print("No sales recorded")
    } else {

        /// Loops through every sale stored in the 2D array so all transactions can be displayed
        for sale in salesRecords {

            /// Outputs the weight sold, bags used, and total charge for each sale,
            /// Allowing the user to view a complete history of transactions
            print("Weight: \(sale[0])kg | Bags: \(sale[1]) | Total: $\(sale[2])")
        }
    }
}

// SUMMARY STATS FUNCTION
/// Displays summary statistics from all saved sales records
/// Calculates average weight per bag and average money earned per bag
func showSummary(salesRecords: [[Double]]) {

    /// Stores the total kumara weight sold across all sales so the average weight per bag can be calculated
    var totalWeight = 0.0

    /// Stores the total number of bags used across all sales so averages can be calculated correctly
    var totalBags = 0.0

    /// Stores the total money earned across all sales so average earnings per bag can be calculated
    var totalMoney = 0.0

    /// Loops through every saved sale in the 2D array so all sales are included in the summary
    for sale in salesRecords {

        /// Adds the weight sold from this sale to the running total weight
        totalWeight += sale[0]

        /// Adds the bags used from this sale to the running total bags
        totalBags += sale[1]

        /// Adds the money earned from this sale to the running total money
        totalMoney += sale[2]
    }

    /// Checks if no bags have been sold, which prevents dividing by zero in the average calculations
    if totalBags == 0 {

        /// Outputs a message instead of calculating averages when there are no sales records
        print("No sales recorded yet")

        /// Stops the function early so the program does not attempt invalid maths
        return
    }

    /// Calculates the average kumara weight per bag by dividing total weight sold by total bags used
    let averageWeight = totalWeight / totalBags

    /// Calculates the average money earned per bag by dividing total money earned by total bags used
    let averageMoney = totalMoney / totalBags

    /// Outputs the average kg per bag so the stall owner can understand how full the bags usually are
    print("Average weight per bag: \(averageWeight)kg")

    /// Outputs the average earnings per bag so the stall owner can understand income made per bag
    print("Average money earned per bag: $\(averageMoney)")
}

// Main Program
@main
struct SwiftPlayground {
    static func main() {

        /// Tracks current amount of kumara available so stock can incrase when added and decrease when sold
        var currentStock = 0.0

        /// Stores every sale as a row in a 2D array so sales can be viewed and used in the summary
        var salesRecords: [[Double]] = []

        /// Controls whether the program keeps running - true keeps the menu looping and false exits the program
        var running = true

        /// Keeps the program active by repeatedly showing the menu until the user chooses Exit
        while running {

            /// Gets a valid menu choice from the user so the program knows which action to perform
            let choice = menuChoice()

            /// Runs option 1 when the user chooses to add stock
            if choice == 1 {

                /// Gets the amount of kumara to add so the stock level can be increased safely
                let amount = readNumber(prompt: "Enter stock to add (kg):")

                /// Updates currentStock using the addStock function, while preventing stock from exceeding the limit
                currentStock = addStock(currentStock: currentStock, amount: amount)

                /// Runs option 2 when the user chooses to record a customer sale
            } else if choice == 2 {

                /// Records a sale, permanently saves it in salesRecords, and returns the updated stock amount
                currentStock = recordSale(
                    currentStock: currentStock,

                    /// Passes the real salesRecords array using & so new sales stay permanently saved
                    salesRecords: &salesRecords
                )
                /// Runs option 3 when the user chooses to view current stock
            } else if choice == 3 {

                /// Outputs the current stock level so the user can see how much kumara is available
                print("Current stock: \(currentStock)kg")

                /// Runs option 4 when the user chooses to view all previous sales
            } else if choice == 4 {

                /// Calls the showSales function to output every sale stored in the 2D array
                showSales(salesRecords: salesRecords)

                /// Runs option 5 when the user chooses to view summary statistics
            } else if choice == 5 {

                /// Calls the summary function to calculate and output average weight and earnings per bag
                showSummary(salesRecords: salesRecords)

                /// Runs option 6 when the user chooses to exit the program
            } else if choice == 6 {

                /// Outpts a closing message so the user knows the program has ended
                print("Program ended")

                /// Changes running to false, whch stops the while loop and ends the program
                running = false
            }
        }
    }
}
