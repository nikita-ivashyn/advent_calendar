import Foundation

protocol DaysDataSourceProtocol {
    func getAllDays() -> [DayDTO]
}

class DaysDataSource: DaysDataSourceProtocol {
    func getAllDays() -> [DayDTO] {
        guard let fileURL = Bundle.main.url(forResource: "days_list", withExtension: "json") else {
            print("Could not find days_list.json in Bundle")
            return []
        }

        do {
            let data = try Data(contentsOf: fileURL)
            let decodedObject = try JSONDecoder().decode([DayDTO].self, from: data)
            return decodedObject
        } catch {
            print("Error reading or decoding JSON: \(error.localizedDescription)")
            return []
        }
    }
}

