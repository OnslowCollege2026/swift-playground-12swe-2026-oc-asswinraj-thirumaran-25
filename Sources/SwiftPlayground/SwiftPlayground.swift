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


// User input
/// Reading number input from user using function and while loop.
func readNumber(prompt: String) -> Double {
    print(prompt)
    let input = readLine()!
    return Double(input)!
    
}


/// Displays menu
func menuChoice() -> Int {
    
    print("""
    ==== Kumara Stall ====
    1. Add stock
    2. Record sale
    3. View stock
    4. View sales
    5. Show summary
    6. Exit
    """)
    
    let input = readLine()!
    return Int(input)!
    
}


/// Adds stock

func addStock(currentStock: Double, amount: Double) -> Double {
    
    return currentStock + amount
}


/// Records a sale
func recordSale(currentStock: Double, salesRecords: inout [[Double]]) -> Double {
    
    let weightSold = readNumber(prompt: "Enter weight sold:")
    let bagsUsed = readNumber(prompt: "Enter number of bags:")
    
    let total = weightSold * pricePerKg + bagsUsed * bagCost
    
    salesRecords.append([weightSold, bagsUsed, total])
    
    return currentStock - weightSold
}


/// Displays sales
func showSales(salesRecords: [[Double]]) {
    for sale in salesRecords {
        print("Weight: \(sale[0]) Bags: \(sale[1]) Total: $\(sale[2])")
    }
}


/// Shows summary
func showSummary(salesRecords: [[Double]]) {
    
    var totalWeight = 0.0
    var totalBags = 0.0
    
    for sale in salesRecords {
        totalWeight += sale[0]
        totalBags += sale[1]
    }
    
    
    print("Avg weight: \(totalWeight / totalBags)")
}


// MARK: - MAIN

@main
struct SwiftPlayground {
    static func main() {
        
        var currentStock = 0.0
        var salesRecords: [[Double]] = []
        var running = true
        
        while running {
            
            let choice = menuChoice()
            
            if choice == 1 {
                let amount = readNumber(prompt: "Enter stock:")
                currentStock = addStock(currentStock: currentStock, amount: amount)
                
            } else if choice == 2 {
                currentStock = recordSale(currentStock: currentStock, salesRecords: &salesRecords)
                
            } else if choice == 3 {
                print("Stock: \(currentStock)")
                
            } else if choice == 4 {
                showSales(salesRecords: salesRecords)
                
            } else if choice == 5 {
                showSummary(salesRecords: salesRecords)
                
            } else if choice == 6 {
                running = false
            }
        }
    }
}