import SwiftUI

struct IdentifiableOnlyItem: Identifiable {
    let id: UUID
    var title: String
    var value: Int
    var colorComponents: (red: Double, green: Double, blue: Double)
    
    var color: Color {
        Color(
            red: colorComponents.red,
            green: colorComponents.green,
            blue: colorComponents.blue
        )
    }
    
    init(id: UUID = UUID(), title: String, value: Int) {
        self.id = id
        self.title = title
        self.value = value
        self.colorComponents = (
            red: .random(in: 0...1),
            green: .random(in: 0...1),
            blue: .random(in: 0...1)
        )
    }
    
    // No Equatable conformance - this is intentional for the demo
}

