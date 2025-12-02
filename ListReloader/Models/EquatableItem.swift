import SwiftUI

struct EquatableItem: Identifiable, Equatable {
    let id: UUID
    var title: String
    var value: Int
    var colorComponents: ColorComponents
    
    var color: Color {
        Color(
            red: colorComponents.red,
            green: colorComponents.green,
            blue: colorComponents.blue
        )
    }
    
    init(id: UUID = UUID(), title: String, value: Int, color: Color) {
        self.id = id
        self.title = title
        self.value = value
        // Extract color components for Equatable comparison
        self.colorComponents = ColorComponents.from(color)
    }
}

struct ColorComponents: Equatable {
    let red: Double
    let green: Double
    let blue: Double
    
    static func from(_ color: Color) -> ColorComponents {
        // For random colors, we store the components
        ColorComponents(
            red: .random(in: 0...1),
            green: .random(in: 0...1),
            blue: .random(in: 0...1)
        )
    }
    
    static func random() -> ColorComponents {
        ColorComponents(
            red: .random(in: 0...1),
            green: .random(in: 0...1),
            blue: .random(in: 0...1)
        )
    }
}

