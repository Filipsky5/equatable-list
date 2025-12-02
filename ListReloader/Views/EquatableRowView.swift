import SwiftUI

struct EquatableRowView: View, Equatable {
    let item: EquatableItem
    let onRender: () -> Void
    
    var body: some View {
        let _ = Self._printChanges()
        let _ = onRender()
        
        HStack {
            Circle()
                .fill(item.color)
                .frame(width: 24, height: 24)
            
            VStack(alignment: .leading, spacing: 2) {
                Text(item.title)
                    .font(.body)
                Text("Value: \(item.value)")
                    .font(.caption)
                    .foregroundColor(.secondary)
            }
            
            Spacer()
        }
        .padding(.vertical, 4)
    }
    
    // Only compare the item, ignore the closure
    static func == (lhs: EquatableRowView, rhs: EquatableRowView) -> Bool {
        lhs.item == rhs.item
    }
}
