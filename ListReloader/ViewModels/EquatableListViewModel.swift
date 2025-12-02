import SwiftUI

@Observable
class EquatableListViewModel {
    var items: [EquatableItem] = []
    var lastAction: String = "None"
    var changedIndices: Set<Int> = []
    var displayedRenderCount: Int = 0
    
    // Reference type counter - won't trigger re-renders when incremented
    let renderCounter = RenderCounter()
    
    init() {
        generateItems()
    }
    
    func generateItems() {
        items = (0..<5000).map { index in
            EquatableItem(
                id: UUID(),
                title: "Item \(index)",
                value: Int.random(in: 0...100),
                color: .clear
            )
        }
        lastAction = "Generated 5000 items"
        changedIndices = []
        renderCounter.reset()
        displayedRenderCount = 0
    }
    
    func changeOneRandom() {
        guard !items.isEmpty else { return }
        renderCounter.reset()
        let index = Int.random(in: 0..<items.count)
        items[index].value = Int.random(in: 0...100)
        changedIndices = [index]
        lastAction = "Changed 1 item (index: \(index))"
        
        // Update displayed count after renders complete
        DispatchQueue.main.asyncAfter(deadline: .now() + 0.2) { [weak self] in
            self?.displayedRenderCount = self?.renderCounter.count ?? 0
        }
    }
    
    func changeTwentyRandom() {
        guard items.count >= 20 else { return }
        renderCounter.reset()
        var indices = Set<Int>()
        while indices.count < 20 {
            indices.insert(Int.random(in: 0..<items.count))
        }
        for index in indices {
            items[index].value = Int.random(in: 0...100)
        }
        changedIndices = indices
        lastAction = "Changed 20 items"
        
        // Update displayed count after renders complete
        DispatchQueue.main.asyncAfter(deadline: .now() + 0.2) { [weak self] in
            self?.displayedRenderCount = self?.renderCounter.count ?? 0
        }
    }
    
    func refreshRenderCount() {
        displayedRenderCount = renderCounter.count
    }
}
