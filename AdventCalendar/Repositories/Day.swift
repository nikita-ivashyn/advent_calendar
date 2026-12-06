import SwiftUI

struct Day: Identifiable, Hashable, Equatable {
    let id: Int
    let title: String
    let surpriseText: String
    let isOpened: Bool
    let options: [Option]
}

struct Option: Hashable, Equatable {
    enum Kind {
        case birthDay, holiday, custom
    }
    
    let color: Color
    let kind: Kind
}

extension DayDTO {
    func toDay(isOpened: Bool = false, options: [Option] = []) -> Day {
        Day(
            id: number,
            title: activityName,
            surpriseText: activityDescription,
            isOpened: isOpened,
            options: options
        )
    }
}

extension Array where Element: Identifiable {
    
}
