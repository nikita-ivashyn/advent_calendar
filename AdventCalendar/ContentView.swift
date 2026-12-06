import SwiftUI

struct ContentView: View {
    var body: some View {
        VStack(
            alignment: .center,
            spacing: 44.0
        ) {
//            ImagesView(systemName: "house.fill", count: 5)
//            ImagesView(systemName: "person.3", count: 3)
            TextsView()
        }
        .padding()
    }
}

let test = DaysDataSource()
let test2 = DaysStorage()
let test3 = DaysRepository(
    daysDataSource: test,
    daysStorage: test2
)

struct TextsView: View {
    var body: some View {
        VStack(
            alignment: .leading,
            spacing: 44.0
        ) {
            VStack(spacing: 44.0) {
                ForEach(test3.getDaysGrid(columnNumber: 2), id: \.self) { row in
                    HStack {
                        ForEach(row, id: \.self) { item in
                            Text(
                                item.title
                            ).onTapGesture {
                                test3.setOpenedDay(number: item.id)
                                test2.set(option: "bd", to: 3)
                            }
                            .underline(!item.options.isEmpty, color: .black)
                            .foregroundColor(item.isOpened ? .red : .blue)
                        }
                    }
                }
            }
            .padding()
        }
        .padding()
    }
}

struct ImagesView: View {
    
    private let count: Int
    private let systemName: String
    
    init(
        systemName: String,
        count: Int = 1
    ) {
        self.systemName = systemName
        self.count = count
    }
    
    var body: some View {
        HStack(spacing: 44.0) {
            ForEach(0..<count) { _ in
                Image(systemName: systemName)
                    .imageScale(.large)
                    .foregroundStyle(.tint)
            }
        }
        .padding()
    }
}

#Preview {
    ContentView()
}
