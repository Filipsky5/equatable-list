import SwiftUI

struct EquatableListView: View {
    @State private var viewModel = EquatableListViewModel()
    
    var body: some View {
        NavigationStack {
            VStack(spacing: 0) {
                // Stats Header
                VStack(spacing: 8) {
                    HStack {
                        Image(systemName: "checkmark.seal.fill")
                            .foregroundColor(.green)
                        Text("Equatable + Identifiable")
                            .font(.headline)
                    }
                    
                    Text("Last Action: \(viewModel.lastAction)")
                        .font(.caption)
                        .foregroundColor(.secondary)
                    
                    HStack {
                        Text("Row Renders: \(viewModel.displayedRenderCount)")
                            .font(.title2)
                            .fontWeight(.bold)
                            .foregroundColor(.green)
                        
                        Button {
                            viewModel.refreshRenderCount()
                        } label: {
                            Image(systemName: "arrow.clockwise")
                                .font(.caption)
                        }
                        .buttonStyle(.borderless)
                    }
                }
                .padding()
                .frame(maxWidth: .infinity)
                .background(Color.green.opacity(0.1))
                
                // Control Buttons
                HStack(spacing: 16) {
                    Button {
                        viewModel.changeOneRandom()
                    } label: {
                        Label("Change 1", systemImage: "1.circle")
                            .font(.subheadline)
                    }
                    .buttonStyle(.borderedProminent)
                    .tint(.green)
                    
                    Button {
                        viewModel.changeTwentyRandom()
                    } label: {
                        Label("Change 20", systemImage: "20.circle")
                            .font(.subheadline)
                    }
                    .buttonStyle(.borderedProminent)
                    .tint(.green)
                    
                    Button {
                        viewModel.generateItems()
                    } label: {
                        Label("Reset", systemImage: "arrow.counterclockwise")
                            .font(.subheadline)
                    }
                    .buttonStyle(.bordered)
                }
                .padding()
                
                // List
                List(viewModel.items) { item in
                    EquatableRowView(item: item) {
                        viewModel.renderCounter.increment()
                    }
                    .equatable()
                }
                .listStyle(.plain)
            }
            .navigationTitle("Equatable Demo")
            .navigationBarTitleDisplayMode(.inline)
        }
    }
}

#Preview {
    EquatableListView()
}
