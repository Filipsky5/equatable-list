import SwiftUI
import Combine

@MainActor
class IdentifiableListViewModel: ObservableObject {
    @Published var items: [IdentifiableOnlyItem] = []
    @Published var lastAction: String = "None"
    @Published var changedIndices: Set<Int> = []
    @Published var displayedRenderCount: Int = 0
    
    // Reference type counter - won't trigger re-renders when incremented
    let renderCounter = RenderCounter()
    
    init() {
        generateItems()
    }
    
    func generateItems() {
        items = (0..<Const.itemCount).map { index in
            IdentifiableOnlyItem(
                id: UUID(),
                title: "Item \(index)",
                value: Int.random(in: 0...100)
            )
        }
        lastAction = "Generated \(Const.itemCount) items"
        changedIndices = []
        renderCounter.reset()
        displayedRenderCount = 0
    }
    
    func changeOneRandom() {
        guard !items.isEmpty else { return }
        let index = Int.random(in: 0..<items.count)
        items[index].value = Int.random(in: 0...100)
        changedIndices = [index]
        lastAction = "Changed 1 item (index: \(index))"
        
        refreshRenderCount()
    }
    
    func changeThird() {
        guard items.count > 2 else { return }
        items[2].value = Int.random(in: 0...100)
        changedIndices = [2]
        lastAction = "Changed 3rd item (index: 2)"
        
        refreshRenderCount()
    }
    
    func changeTwentyRandom() {
        guard items.count >= 20 else { return }
        var indices = Set<Int>()
        while indices.count < 20 {
            indices.insert(Int.random(in: 0..<items.count))
        }
        for index in indices {
            items[index].value = Int.random(in: 0...100)
        }
        changedIndices = indices
        lastAction = "Changed 20 items"
        
        refreshRenderCount()
    }
    
    func refreshRenderCount() {
        DispatchQueue.main.async { [weak self] in
            self?.displayedRenderCount = self?.renderCounter.count ?? 0
        }
    }
}
