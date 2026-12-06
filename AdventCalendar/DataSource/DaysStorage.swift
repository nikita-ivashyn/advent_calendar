import Foundation

protocol DaysStorable {
    func setUserDidOpenDay(number: Int)
    func getOpenedDays() -> [Int]
    func set(option: String, to day: Int)
    func getDaysWithOptions() -> [Int: [String]]
}

class DaysStorage: DaysStorable {
    enum StorageKeys: String {
       case daysArray
       case optionsDictionary
    }
    
    private let userDefaults = UserDefaults.standard
    
    func setUserDidOpenDay(number: Int) {
        if var daysArray = userDefaults.array(forKey: StorageKeys.daysArray.rawValue) as? [Int] {
            daysArray.append(number)
            userDefaults.set(daysArray, forKey: StorageKeys.daysArray.rawValue)
        } else {
            userDefaults.set([number], forKey: StorageKeys.daysArray.rawValue)
        }
    }
    
    func getOpenedDays() -> [Int] {
        if let daysArray = userDefaults.array(forKey: StorageKeys.daysArray.rawValue) as? [Int] {
            return daysArray
        } else {
            return []
        }
    }
    
    func set(option: String, to day: Int) {
        let dayKey = String(day)
        var daysDictionary = userDefaults.dictionary(forKey: StorageKeys.optionsDictionary.rawValue) as? [String: [String]] ?? [:]
        
        var optionsArray = daysDictionary[dayKey] ?? []
        optionsArray.append(option)
        daysDictionary[dayKey] = optionsArray
        
        userDefaults.set(daysDictionary, forKey: StorageKeys.optionsDictionary.rawValue)
    }

    func getDaysWithOptions() -> [Int: [String]] {
        guard let rawDictionary = userDefaults.dictionary(forKey: StorageKeys.optionsDictionary.rawValue) as? [String: [String]] else {
            return [:]
        }
        
        return rawDictionary.reduce(into: [Int: [String]]()) { result, pair in
            if let intKey = Int(pair.key) {
                result[intKey] = pair.value
            }
        }
    }
}

