import SwiftUI

struct EquatableListView: View {
    @StateObject private var viewModel = EquatableListViewModel()
    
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
                VStack(spacing: 12) {
                    HStack(spacing: 12) {
                        Button {
                            viewModel.changeThird()
                        } label: {
                            Label("Change 3rd", systemImage: "3.circle")
                                .font(.subheadline)
                        }
                        .buttonStyle(.borderedProminent)
                        .tint(.green)
                        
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
                    }
                    
                    Button {
                        viewModel.generateItems()
                    } label: {
                        Label("Reset", systemImage: "arrow.counterclockwise")
                            .font(.subheadline)
                    }
                    .buttonStyle(.bordered)
                }
                .padding()
                
                // LazyVStack
                ScrollView {
                    LazyVStack(spacing: 0) {
                        ForEach(viewModel.items) { item in
                            EquatableRowView(item: item) {
                                viewModel.renderCounter.increment()
                                viewModel.refreshRenderCount()
                            }
                            .equatable()
                            .padding(.horizontal)
                            .padding(.vertical, 8)
                            Divider()
                        }
                    }
                }
            }
            .navigationTitle("Equatable Demo")
            .navigationBarTitleDisplayMode(.inline)
        }
    }
}

#Preview {
    EquatableListView()
}
