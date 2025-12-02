import SwiftUI

struct IdentifiableListView: View {
    @State private var viewModel = IdentifiableListViewModel()
    
    var body: some View {
        NavigationStack {
            VStack(spacing: 0) {
                // Stats Header
                VStack(spacing: 8) {
                    HStack {
                        Image(systemName: "circle")
                            .foregroundColor(.orange)
                        Text("Identifiable Only")
                            .font(.headline)
                    }
                    
                    Text("Last Action: \(viewModel.lastAction)")
                        .font(.caption)
                        .foregroundColor(.secondary)
                    
                    HStack {
                        Text("Row Renders: \(viewModel.displayedRenderCount)")
                            .font(.title2)
                            .fontWeight(.bold)
                            .foregroundColor(.orange)
                        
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
                .background(Color.orange.opacity(0.1))
                
                // Control Buttons
                HStack(spacing: 16) {
                    Button {
                        viewModel.changeOneRandom()
                    } label: {
                        Label("Change 1", systemImage: "1.circle")
                            .font(.subheadline)
                    }
                    .buttonStyle(.borderedProminent)
                    .tint(.orange)
                    
                    Button {
                        viewModel.changeTwentyRandom()
                    } label: {
                        Label("Change 20", systemImage: "20.circle")
                            .font(.subheadline)
                    }
                    .buttonStyle(.borderedProminent)
                    .tint(.orange)
                    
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
                    IdentifiableRowView(item: item) {
                        viewModel.renderCounter.increment()
                    }
                }
                .listStyle(.plain)
            }
            .navigationTitle("Identifiable Demo")
            .navigationBarTitleDisplayMode(.inline)
        }
    }
}

#Preview {
    IdentifiableListView()
}
