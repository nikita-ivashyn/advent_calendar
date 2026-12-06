import Foundation
import SwiftUI

protocol DaysRepositoryProtocol {
    func setOpenedDay(number: Int)
    func getDaysGrid(columnNumber: Int) -> [[Day]]
    func getDay(number: Int) -> Day?
}

final class DaysRepository: DaysRepositoryProtocol {
    
    private let daysDataSource: DaysDataSourceProtocol
    private let daysStorage: DaysStorable
    
    init(
        daysDataSource: DaysDataSourceProtocol,
        daysStorage: DaysStorable
    ) {
        self.daysDataSource = daysDataSource
        self.daysStorage = daysStorage
    }
    
    func setOpenedDay(number: Int) {
        daysStorage.setUserDidOpenDay(number: number)
    }
    
    func getDaysGrid(columnNumber: Int) -> [[Day]] {
        let daysOptions = daysStorage.getDaysWithOptions()
        let openedDays = Set(daysStorage.getOpenedDays())
        
        let allDays = daysDataSource.getAllDays().map { dto in
            makeDay(from: dto, daysOptions: daysOptions, openedDays: openedDays)
        }
        
        return allDays.chunked(into: max(1, columnNumber))
    }
    
    func getDay(number: Int) -> Day? {
        guard let dto = daysDataSource.getAllDays().first(where: { $0.number == number }) else {
            return nil
        }
        
        let daysOptions = daysStorage.getDaysWithOptions()
        let openedDays = Set(daysStorage.getOpenedDays())
        
        return makeDay(from: dto, daysOptions: daysOptions, openedDays: openedDays)
    }
    
    // MARK: - Private Helpers
    
    private func makeDay(
        from dto: DayDTO,
        daysOptions: [Int: [String]],
        openedDays: Set<Int>
    ) -> Day {
        let rawOptions = daysOptions[dto.number] ?? []
        let options = rawOptions.compactMap(Option.init(storageKey:))
        
        return dto.toDay(
            isOpened: openedDays.contains(dto.number),
            options: options
        )
    }
}

// MARK: - Domain & Collection Extensions

private extension Option {
    init?(storageKey: String) {
        switch storageKey.lowercased() {
        case "bd":
            self.init(color: .pink, kind: .birthDay)
        case "holiday":
            self.init(color: .green, kind: .holiday)
        case "custom":
            self.init(color: .blue, kind: .custom)
        default:
            return nil
        }
    }
}

private extension Array {
    func chunked(into size: Int) -> [[Element]] {
        guard size > 0, !isEmpty else { return [] }
        return stride(from: 0, to: count, by: size).map { startIndex in
            Array(self[startIndex..<Swift.min(startIndex + size, count)])
        }
    }
}
