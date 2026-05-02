import SwiftUI

struct HomeView: View {
    
    @ObservedObject var viewModel: GameCoachViewModel
    
    var body: some View {
        NavigationStack {
            VStack(spacing: 25) {
                
                Text("Welcome to GameCoachAI")
                    .font(.title)
                    .fontWeight(.bold)
                    .multilineTextAlignment(.center)
                
                Text("Upload a gameplay clip and receive coaching feedback based on common mistakes like positioning, timing, awareness, and decision-making.")
                    .multilineTextAlignment(.center)
                    .foregroundColor(.secondary)
                
                NavigationLink("Analyze New Gameplay") {
                    UploadView(viewModel: viewModel)
                }
                .buttonStyle(.borderedProminent)
                
                NavigationLink("View Analysis History") {
                    HistoryView(viewModel: viewModel)
                }
                .buttonStyle(.bordered)
                
                Button("Logout") {
                    viewModel.logout()
                }
                .foregroundColor(.red)
                
                Spacer()
            }
            .padding()
            .navigationTitle("Home")
        }
    }
}

