import SwiftUI

struct ContentView: View {
    var body: some View {
        VStack(
            alignment: .center,
            spacing: 44.0
        ) {
            ImagesView(systemName: "house.fill", count: 5)
            ImagesView(systemName: "person.3", count: 3)
            TextsView()
        }
        .padding()
    }
}

struct TextsView: View {
    var body: some View {
        VStack(
            alignment: .leading,
            spacing: 44.0
        ) {
            Text(
                """
                    Hello, world!
                    This is Nikita's sufferung!!
                """
            )
            
            Text(
                """
                    Hello, world!
                    This is Nikita's sufferung!!
                """
            )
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
