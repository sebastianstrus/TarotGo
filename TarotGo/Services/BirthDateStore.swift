//
//  BirthDateStore.swift
//  TarotGo
//
//  Stores the user's birth date on the device and calculates the life path number.
//

import Foundation

class BirthDateStore {
    static let shared = BirthDateStore()
    
    private init() {}
    
    // MARK: - Birth Date Storage
    
    private let birthDateKey = "userBirthDate"
    
    var userBirthDate: Date? {
        get {
            UserDefaults.standard.object(forKey: birthDateKey) as? Date
        }
        set {
            UserDefaults.standard.set(newValue, forKey: birthDateKey)
        }
    }
    
    // MARK: - Life Path Number Calculation
    
    /// Calculate life path number (1-9 or master numbers 11, 22)
    func lifePathNumber(from date: Date) -> Int {
        let calendar = Calendar.current
        let components = calendar.dateComponents([.day, .month, .year], from: date)
        
        guard let day = components.day,
              let month = components.month,
              let year = components.year else {
            return 1
        }
        
        // Sum all digits from birth date
        let daySum = reduceToSingleDigit(day, keepMasterNumbers: false)
        let monthSum = reduceToSingleDigit(month, keepMasterNumbers: false)
        let yearSum = reduceToSingleDigit(year, keepMasterNumbers: false)
        
        let total = daySum + monthSum + yearSum
        return reduceToSingleDigit(total, keepMasterNumbers: true)
    }
    
    /// Reduce a number to a single digit (with option to keep master numbers 11, 22)
    private func reduceToSingleDigit(_ number: Int, keepMasterNumbers: Bool) -> Int {
        var result = number
        
        while result > 9 {
            // Keep master numbers 11 and 22
            if keepMasterNumbers && (result == 11 || result == 22) {
                return result
            }
            
            result = sumDigits(result)
        }
        
        return result
    }
    
    /// Sum all digits in a number
    private func sumDigits(_ number: Int) -> Int {
        var num = abs(number)
        var sum = 0
        
        while num > 0 {
            sum += num % 10
            num /= 10
        }
        
        return sum
    }
}
