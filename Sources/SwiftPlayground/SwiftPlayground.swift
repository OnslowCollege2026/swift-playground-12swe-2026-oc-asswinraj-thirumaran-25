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


/// Reads numeric input safely
func readNumber(prompt: String) -> Double {
    
    var value = 0.0
    var valid = false
    
    while valid == false {
        print(prompt)
        
        if let input = readLine() {
            
            if let number = Double(input) {
                value = number
                valid = true
            } else {
                print("Invalid input: please enter a number")
            }
            
        } else {
            print("Input error, try again")
        }
    }
    
    return value
}


/// Displays menu and validates selection
func menuChoice() -> Int {
    
    var choice = 0
    var valid = false
    
    while valid == false {
        
        print("""
        ==== Kumara Stall ====
        1. Add stock
        2. Record sale
        3. View stock
        4. View sales
        5. Show summary
        6. Exit
        """)
        
        if let input = readLine() {
            
            if let number = Int(input) {
                
                if number >= menuMin && number <= menuMax {
                    choice = number
                    valid = true
                } else {
                    print("Choose a number between \(menuMin) and \(menuMax)")
                }
                
            } else {
                print("Invalid input: enter a number according to menu choice 😑")
            }
        }
    }
    
    return choice
}


/// Adds kumara stock safely
func addStock(currentStock: Double, amount: Double) -> Double {
    
    if amount < minWeight {
        print("Stock amount is too small")
        return currentStock
    }
    
    if currentStock + amount > maxStock {
        print("Cannot exceed \(maxStock)kg")
        return currentStock
    }
    
    return currentStock + amount
}


/// Records a customer sale
/// inout to permanantly save the sales records into the array
func recordSale(currentStock: Double, salesRecords: inout [[Double]]) -> Double {
    
    let weightSold = readNumber(prompt: "Enter weight sold (kg):")
    let bagsUsed = readNumber(prompt: "Enter number of bags used:")
    
    /// Prevents purchases smaller than minimum amount
    if weightSold < minWeight {
        print("Minimum purchase is \(minWeight)kg")
        return currentStock
    }
    
    /// Prevents zero or negative bag entries
    if bagsUsed <= 0 {
        print("Bag count must be greater than 0")
        return currentStock
    }
    
    /// Prevents exceeding available bag supply
    if bagsUsed > maxBags {
        print("Cannot exceed \(maxBags) bags")
        return currentStock
    }
    
    /// Prevents selling more stock than available
    if weightSold > currentStock {
        print("Not enough stock available")
        return currentStock
    }
    
    /// Prevents overfilling individual bags
    if weightSold / bagsUsed > maxBagWeight {
        print("Each bag cannot exceed \(maxBagWeight)kg")
        return currentStock
    }
    
    /// Calculates sale total
    let kumaraCharge = weightSold * pricePerKg
    let bagCharge = bagsUsed * bagCost
    let totalCharge = kumaraCharge + bagCharge
    
    print("Kumara charge: $\(kumaraCharge)")
    print("Bag charge: $\(bagCharge)")
    print("Total charge: $\(totalCharge)")
    
    /// Stores sale record in 2D array
    salesRecords.append([weightSold, bagsUsed, totalCharge])
    
    /// Updates stock
    return currentStock - weightSold
}


/// Displays all previous sales
func showSales(salesRecords: [[Double]]) {
    
    if salesRecords.count == 0 {
        print("No sales recorded")
    } else {
        for sale in salesRecords {
            print("Weight: \(sale[0])kg | Bags: \(sale[1]) | Total: $\(sale[2])")
        }
    }
}


/// Displays summary statistics
/// Calculates average weight and average earnings per bag
func showSummary(salesRecords: [[Double]]) {
    
    var totalWeight = 0.0
    var totalBags = 0.0
    var totalMoney = 0.0
    
    for sale in salesRecords {
        totalWeight += sale[0]
        totalBags += sale[1]
        totalMoney += sale[2]
    }
    
    /// Prevents division by zero
    if totalBags == 0 {
        print("No sales recorded yet")
        return
    }
    
    let averageWeight = totalWeight / totalBags
    let averageMoney = totalMoney / totalBags
    
    print("Average weight per bag: \(averageWeight)kg")
    print("Average money earned per bag: $\(averageMoney)")
}

// Main Program 
@main
struct SwiftPlayground {
    static func main() {
        
        /// Tracks current kumara stock
        var currentStock = 0.0
        
        /// Stores all sales records
        var salesRecords: [[Double]] = []
        
        /// Controls program loop
        var running = true
        
        while running {
            
            let choice = menuChoice()
            
            if choice == 1 {
                
                let amount = readNumber(prompt: "Enter stock to add (kg):")
                currentStock = addStock(currentStock: currentStock, amount: amount)
                
            } else if choice == 2 {
                
                currentStock = recordSale(
                    currentStock: currentStock,
                    salesRecords: &salesRecords
                )
                
            } else if choice == 3 {
                
                print("Current stock: \(currentStock)kg")
                
            } else if choice == 4 {
                
                showSales(salesRecords: salesRecords)
                
            } else if choice == 5 {
                
                showSummary(salesRecords: salesRecords)
                
            } else if choice == 6 {
                
                print("Program ended")
                running = false
            }
        }
    }
}

