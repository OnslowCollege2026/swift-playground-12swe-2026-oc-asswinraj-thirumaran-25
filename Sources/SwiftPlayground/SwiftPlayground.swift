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

// Storing Data

/// 2D array storing the sales information - Weight Sold - Bag Used - Total Price.
nonisolated(unsafe) var salesRecords: [[Double]] = []

// User input
/// Reading number input from user using function and while loop.
func readNumber(prompt: String) -> Double {

    var number = 0.0
    var valid = false

    while valid == false {
        print(prompt)

        let input = readLine()!

        number = Double(input)!

        valid = true
    }

    return number
}

// Menu Function
/// Displays menu and returns user choice
func menuChoice() -> Int {

    var choice = 0
    var valid = false

    while valid == false {

        print(
            """
            ---- Kumara Stall ----
            1. Add Stock
            2. Key in Sale
            3. View Stock
            4. View Sales
            5. Show Summary
            6. Exit
            """)

        let input = readLine()!
        choice = Int(input)!

        valid = true
    }

    return choice
}

// Stock Function

/// Add Stock function to system.
func addStock(currentStock: Double, amount: Double) -> Double {

    if currentStock + amount > maxStock {
        return currentStock

    }
    return currentStock + amount
}

// Sale function
/// Processes a sale transaction
func recordSale(currentStock: Double) -> Double {

    let weightSold = readNumber(prompt: "Enter weight sold:")
    let bagUsed = readNumber(prompt: "Enter number of bags:")

    if weightSold <= 0 {
        return currentStock
    }

    if bagUsed <= 0 {
        return currentStock
    }

    if weightSold > currentStock {
        return currentStock
    }

    if weightSold / bagUsed > maxBagWeight {
        return currentStock
    }

    if bagUsed > maxBags {
        bagUsed == maxBags
    }

    let total = weightSold * pricePerKg * bagUsed * bagCost

    let sale = [weightSold, bagUsed, total]
    salesRecords.append(sale)

    return currentStock - weightSold

}

@main
struct SwiftPlayground {
    static func main() {
        // Asswinraj Thirumaran 23/4/2026
        // Kumara Summative Assesment Yr 12

    }
}
